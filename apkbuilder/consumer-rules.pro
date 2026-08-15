# Consumer rules for apps that depend on this library (exported to the app
# module via defaultConfig.consumerProguardFiles). These rules protect the
# apksig signing library from R8 minification.

# The ASN.1 DER encoder (com.android.apksig.internal.asn1.Asn1DerEncoder) reads
# @Asn1Field-annotated fields of the PKCS#7 structure classes (SignerInfo,
# SignedData, ContentInfo, ...) via reflection. R8 cannot see these reflective
# reads and otherwise strips the fields as dead code, which breaks runtime APK
# signing with "Failed to encode signature block" / "Failed to sign using
# signer \"CERT\"".
-keep class com.android.apksig.** { *; }
-keep class com.mcal.apksigner.** { *; }
