import Link from "next/link";

export default function Home() {
  return (
    <div style={{ fontFamily: "sans-serif", background: "#FFF8E7", minHeight: "100vh" }}>
      {/* Header */}
      <div style={{ display: "flex", justifyContent: "space-between", padding: "20px", alignItems: "center" }}>
        <h1 style={{ fontWeight: "800", fontSize: "28px" }}>BRILZO</h1>
        <div style={{ display: "flex", gap: "20px", alignItems: "center" }}>
          <Link href="/courses" style={{ textDecoration: "none", color: "black", fontWeight: "600" }}>Courses</Link>
          <Link href="/courses" style={{ background: "black", color: "white", padding: "10px 18px", borderRadius: "25px", textDecoration: "none", fontWeight: "700" }}>Join Now</Link>
        </div>
      </div>

      {/* Hero */}
      <div style={{ textAlign: "center", padding: "60px 20px" }}>
        <div style={{ background: "white", display: "inline-block", padding: "8px 16px", borderRadius: "20px", fontSize: "14px" }}>⭐ 100% HINDI • LIVE • BEGINNER FRIENDLY</div>
        <h1 style={{ fontSize: "48px", fontWeight: "900", lineHeight: "1.1", marginTop: "20px" }}>
          Seekho. Banao.<br />Kamao.
        </h1>
        <p style={{ fontSize: "18px", color: "#555", maxWidth: "600px", margin: "20px auto" }}>
          Ab mehnat ka sahi daam milega. Practical skills seekho - Hindi me, live, aur apna kaam shuru karo.
        </p>
        <div style={{ display: "flex", gap: "15px", justifyContent: "center", flexWrap: "wrap" }}>
          <Link href="/courses" style={{ background: "#FFC107", color: "black", padding: "15px 30px", borderRadius: "30px", textDecoration: "none", fontWeight: "800", fontSize: "18px" }}>
            Explore programmes →
          </Link>
          <Link href="/courses" style={{ background: "white", color: "black", padding: "15px 30px", borderRadius: "30px", textDecoration: "none", fontWeight: "700", border: "1px solid #ddd" }}>
            View Courses
          </Link>
        </div>
        <p style={{ marginTop: "20px", color: "#666" }}>✓ 2,400+ Students &nbsp; ✓ 4.8 Rating &nbsp; ✓ 100% Hindi</p>
      </div>

      {/* Courses Preview */}
      <div style={{ padding: "20px", maxWidth: "900px", margin: "0 auto" }}>
        <h2 style={{ textAlign: "center", fontSize: "28px", fontWeight: "800" }}>Popular Courses</h2>
        <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: "15px", marginTop: "20px" }}>
          <div style={{ background: "white", padding: "20px", borderRadius: "15px" }}>
            <h3>🎨 Graphic Design</h3>
            <p>Canva + Photoshop - ₹999</p>
            <Link href="/courses" style={{ color: "blue", fontWeight: "700" }}>View Course →</Link>
          </div>
          <div style={{ background: "white", padding: "20px", borderRadius: "15px" }}>
            <h3>💻 Computer Course</h3>
            <p>Basic to Advanced - ₹1,499</p>
            <Link href="/courses" style={{ color: "blue", fontWeight: "700" }}>View Course →</Link>
          </div>
        </div>
        <div style={{ textAlign: "center", marginTop: "30px" }}>
          <Link href="/courses" style={{ background: "black", color: "white", padding: "15px 30px", borderRadius: "30px", textDecoration: "none", fontWeight: "800" }}>
            Sabhi Courses Dekho →
          </Link>
        </div>
      </div>
      <p style={{ textAlign: "center", padding: "30px", color: "#888" }}>© 2026 BRILZO</p>
    </div>
  );
}
