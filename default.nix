{ lib
, gtsam-src
, stdenv
, cmake
, boost
, tbb
, mkl
, enableBoostFeatures ? true
, enableBoostSerialization ? true
, enableTBB ? false
, enableMKL ? false
}:

stdenv.mkDerivation {
  src = gtsam-src;
  name = "gtsam";
  version = "4.2";

  nativeBuildInputs = [
    cmake
  ];

  buildInputs = [ ]
    ++ lib.optional (enableBoostFeatures || enableBoostSerialization) boost
    ++ lib.optional enableTBB tbb
    ++ lib.optional enableMKL mkl;

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    (lib.cmakeBool "GTSAM_USE_BOOST_FEATURES" enableBoostFeatures)
    (lib.cmakeBool "GTSAM_ENABLE_BOOST_SERIALIZATION" enableBoostSerialization)
  ];

  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";

  doCheck = true;

  meta = with lib; {
    description = " GTSAM is a library of C++ classes that implement smoothing and mapping (SAM) in robotics and vision, using factor graphs and Bayes networks as the underlying computing paradigm rather than sparse matrices.";
    homepage = "https://github.com/borglab/gtsam";
    license = licenses.bsd3;
    maintainers = with maintainers; [ ];
    platforms = platforms.all;
  };
}
