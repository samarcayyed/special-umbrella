import React from "react";

const ContactPage = () => {
  return (
    <div style={{ padding: "3rem", maxWidth: "800px", margin: "0 auto" }}>
      <h1>Contact Samar</h1>
      <div style={{
        background: "white",
        padding: "2rem",
        borderRadius: "10px",
        boxShadow: "0 5px 15px rgba(0,0,0,0.1)"
      }}>
        <h2>Business Information</h2>
        <p><strong>Name:</strong> Samar Hussain Syed</p>
        <p><strong>Address:</strong> L-369 G.T Road, Baghbanpura, Lahore</p>
        <p><strong>Phone:</strong> +92 324 4686365</p>
        <p><strong>WhatsApp:</strong> +92 300 4693015</p>
        <p><strong>Email:</strong> Samarhussainsyed@hotmail.com</p>
        <p><strong>AdSense Publisher:</strong> ca-pub-3069979983539131</p>
      </div>
    </div>
  );
};

export default ContactPage;
