// // src/pages/AuthPage.jsx
// import React, { useState, useEffect } from "react";
// import {
//   Box,
//   Paper,
//   TextField,
//   Button,
//   Typography,
// } from "@mui/material";
// import api from "../api";

// const API_ROOT = "http://localhost:5000";

// export default function AuthPage({ onLogin }) {
//   const [loginForm, setLoginForm] = useState({ username: "", password: "" });
//   const [errorLogin, setErrorLogin] = useState("");
//   const [loading, setLoading] = useState(false);

//   const [settings, setSettings] = useState(null);

//   // Fetch settings for logo / background / colors
//   const fetchSettings = async () => {
//     try {
//       const res = await api.get("/settings");
//       setSettings(res.data);
//     } catch (err) {
//       console.log("Settings fetch error:", err);
//     }
//   };

//   useEffect(() => {
//     fetchSettings();
//   }, []);

//   const handleLoginChange = (e) => {
//     const { name, value } = e.target;
//     setLoginForm((prev) => ({ ...prev, [name]: value }));
//   };

//   const normalizeError = (err) => {
//     const msg = err?.response?.data?.message;
//     if (msg) return msg;
//     return "Login failed. Please check username/password.";
//   };

//   const handleLoginSubmit = async (e) => {
//     e.preventDefault();
//     setErrorLogin("");

//     try {
//       setLoading(true);
//       const res = await api.post("/auth/login", loginForm);
//       onLogin({ token: res.data.token, user: res.data.user });
//     } catch (err) {
//       setErrorLogin(normalizeError(err));
//     } finally {
//       setLoading(false);
//     }
//   };

//   return (
//     <Box
//       sx={{
//         height: "90vh",
//         width: "100%",
//         backgroundImage: settings?.bg_image
//           ? `url(${API_ROOT}${settings.bg_image})`
//           : "none",
//         backgroundSize: "cover",
//         backgroundPosition: "center",
//         display: "flex",
//         alignItems: "center",
//         justifyContent: "center",
//         p: 2,
//       }}
//     >
//       <Paper
//         elevation={5}
//         sx={{
//           width: "100%",
//           maxWidth: 420,
//           p: 4,
//           borderRadius: 3,
//           backdropFilter: "blur(4px)",
//         }}
//       >
//         {/* LOGO */}
//         {settings?.logo_url && (
//           <Box
//             sx={{
//               display: "flex",
//               justifyContent: "center",
//               mb: 2,
//             }}
//           >
//             <img
//               src={`${API_ROOT}${settings.logo_url}`}
//               alt="Logo"
//               style={{
//                 width: 90,
//                 height: 90,
//                 borderRadius: "50%",
//                 objectFit: "cover",
//                 border: "3px solid black",
//               }}
//             />
//           </Box>
//         )}

//         <Typography variant="h5" textAlign="center" sx={{ mb: 1 }}>
//           {settings?.company_name || "Barangay System"}
//         </Typography>

//         <Typography
//           variant="body2"
//           textAlign="center"
//           sx={{ mb: 3, opacity: 0.8 }}
//         >
//           Please login to continue
//         </Typography>

//         {/* LOGIN FORM */}
//         <Box component="form" onSubmit={handleLoginSubmit}>
//           <TextField
//             margin="normal"
//             label="Username"
//             name="username"
//             value={loginForm.username}
//             onChange={handleLoginChange}
//             fullWidth
//             required
//           />
//           <TextField
//             margin="normal"
//             label="Password"
//             name="password"
//             type="password"
//             value={loginForm.password}
//             onChange={handleLoginChange}
//             fullWidth
//             required
//           />

//           {errorLogin && (
//             <Typography color="error" sx={{ mt: 1 }}>
//               {errorLogin}
//             </Typography>
//           )}

//           <Button
//             type="submit"
//             variant="contained"
//             fullWidth
//             sx={{
//               mt: 3,
//               height: 45,
//               backgroundColor: settings?.main_button_color || "#1976d2",
//               "&:hover": {
//                 backgroundColor: settings?.main_button_color || "#1565c0",
//               },
//             }}
//             disabled={loading}
//           >
//             {loading ? "Logging in..." : "Login"}
//           </Button>
//         </Box>
//       </Paper>
//     </Box>
//   );
// }
