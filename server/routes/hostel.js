const express = require('express');
const Hostel = require("../models/HostelModel");

const router = express.Router();

// ✅ Create a new hostel
router.post("/", async (req, res) => {
  try {
    const hostel = new Hostel(req.body);
    const savedHostel = await hostel.save();
    res.status(201).json({
      status: "success",
      data: { hostel: savedHostel },
    });
  } catch (error) {
    res.status(400).json({ status: "error", message: error.message });
  }
});

// ✅ Get all hostels
router.get("/", async (req, res) => {
  try {
    const hostels = await Hostel.find();
    res.json({
      status: "success",
      count: hostels.length,
      data: { hostels },
    });
  } catch (error) {
    res.status(500).json({ status: "error", message: error.message });
  }
});

// ✅ Get single hostel by ID
router.get("/:id", async (req, res) => {
  try {
    const hostel = await Hostel.findById(req.params.id);
    if (!hostel) {
      return res.status(404).json({ status: "error", message: "Hostel not found" });
    }
    res.json({ status: "success", data: { hostel } });
  } catch (error) {
    res.status(500).json({ status: "error", message: error.message });
  }
});

// ✅ Update hostel
router.put("/:id", async (req, res) => {
  try {
    const updatedHostel = await Hostel.findByIdAndUpdate(req.params.id, req.body, {
      new: true,
    });
    res.json({ status: "success", data: { hostel: updatedHostel } });
  } catch (error) {
    res.status(400).json({ status: "error", message: error.message });
  }
});

// ✅ Delete hostel
router.delete("/:id", async (req, res) => {
  try {
    await Hostel.findByIdAndDelete(req.params.id);
    res.json({ status: "success", message: "Hostel deleted successfully" });
  } catch (error) {
    res.status(500).json({ status: "error", message: error.message });
  }
});


module.exports = router; // ✅ Correct for ES Modules
