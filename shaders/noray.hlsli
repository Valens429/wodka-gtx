// A ray query that never hits, for hosts without DXR 1.1 (`shader-replace/noray/`,
// built by apps/larp/build.rs). A replacement compiled after this file keeps its own
// code and runs its miss path: shadow rays leave the surface lit, gather rays see
// what the pass reads for a ray that found nothing. It binds no acceleration
// structure and needs no ray-tracing feature of the device.
template<uint FLAGS> struct NoRayQuery {
    uint unused;
    template<typename A> void TraceRayInline(A scene, uint flags, uint mask, RayDesc ray) {}
    bool Proceed() { return false; }
    void Abort() {}
    void CommitNonOpaqueTriangleHit() {}
    uint CommittedStatus() { return COMMITTED_NOTHING; }
    uint CandidateType() { return 0; }
    uint CandidateGeometryIndex() { return 0; }
    uint CandidateInstanceID() { return 0; }
    uint CandidateInstanceContributionToHitGroupIndex() { return 0; }
    uint CandidatePrimitiveIndex() { return 0; }
    float2 CandidateTriangleBarycentrics() { return 0; }
    bool CandidateTriangleFrontFace() { return false; }
    float CandidateTriangleRayT() { return 0; }
    uint CommittedGeometryIndex() { return 0; }
    uint CommittedInstanceID() { return 0; }
    uint CommittedInstanceIndex() { return 0; }
    uint CommittedInstanceContributionToHitGroupIndex() { return 0; }
    uint CommittedPrimitiveIndex() { return 0; }
    float2 CommittedTriangleBarycentrics() { return 0; }
    bool CommittedTriangleFrontFace() { return false; }
    float CommittedRayT() { return 0; }
    float3x4 CommittedObjectToWorld3x4() { return (float3x4)0; }
};
#define RayQuery NoRayQuery
