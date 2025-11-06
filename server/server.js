// const express = require("express");
// const dotenv = require("dotenv");
// const cors = require("cors");
// const bodyParser = require("body-parser");
// const connectDB = require("./config/db"); 
// const carRoutes = require("./routes/cars"); 
// const cardata=require("./routes/carRoutes")
// const dataRoutes = require("./routes/dataRoutes"); 
// const enquiryroutes=require("./routes/enquiryroutes")
// const orderRoutes=require("./routes/orderRoutes")
// const empRoute=require("./routes/empRoute")



// dotenv.config(); 

// const app = express();
// const PORT = process.env.PORT || 5000;

// // ✅ Connect to MongoDB
// connectDB();

// // ✅ Middleware
// app.use(cors());
// app.use(bodyParser.json());

// // ✅ Base API Route
// app.post("/", (req, res) => {
//   res.send("🚀 API is running successfully!");
// });
// app.use("/cardata", cardata); 
// app.use("/emp",empRoute)
// // ✅ API Routes
// app.use("/cars", carRoutes);   // Car-related routes
// app.use("/user", dataRoutes);
// app.use("/enquiry",enquiryroutes);
// app.use("/userinfo",orderRoutes)
// // ✅ Start Server
// app.listen(PORT, () => {
//     console.log(`🚀 Server running at http://localhost:${PORT}`);
// });
const express = require("express");
const dotenv = require("dotenv");
const cors = require("cors");
const bodyParser = require("body-parser");
const connectDB = require("./config/db"); 

// Import Routes

const hostelRoutes = require("./routes/hostel");
dotenv.config(); 

const app = express();
const PORT = process.env.PORT || 5000;

// ✅ Connect to MongoDB
connectDB();

// ✅ Middleware (Correct Order)
app.use(cors());
app.use(express.json());
app.use(bodyParser.json()); // 🔥 Make sure this is included BEFORE routes
app.use(bodyParser.urlencoded({ extended: true })); 
app.use(express.urlencoded({ extended: true }));

// ✅ Base API Route
app.get("/", (req, res) => {
  res.send("🚀 API is running successfully!");
});

app.use("/hostel",hostelRoutes)
// ✅ Start Server
app.listen(PORT, () => {
  console.log(`🚀 Server running at http://localhost:${PORT}`);
});