const mongoose = require("mongoose");

const addressSchema = new mongoose.Schema({
  street: String,
  city: String,
  state: String,
  zipCode: String,
  country: String,
});

const locationSchema = new mongoose.Schema({
  latitude: Number,
  longitude: Number,
});

const contactSchema = new mongoose.Schema({
  phone: String,
  email: String,
  whatsapp: String,
});

const imageSchema = new mongoose.Schema({
  url: String,
  key: String,
  originalName: String,
  size: Number,
  uploadedAt: Date,
  alt: String,
});

const roomTypeSchema = new mongoose.Schema({
  type: String,
  price: Number,
  capacity: Number,
});

const reviewSchema = new mongoose.Schema({
  user: String,
  comment: String,
  stars: Number,
  date: Date,
});

const ownerSchema = new mongoose.Schema({
  name: String,
  contact: String,
});

const hostelSchema = new mongoose.Schema(
  {
  
    name: { type: String, required: true },
    tagline: String,
    hostelType: String,
    description: String,
    address: addressSchema,
    location: locationSchema,
    contact: contactSchema,
    logo: imageSchema,
    facilities: [String],
    roomTypes: [roomTypeSchema],
    rules: [String],
    checkIn: String,
    checkOut: String,
    nearby: [String],
    rating: { type: Number, default: 0 },
    reviews: [reviewSchema],
    isActive: { type: Boolean, default: true },
    owner: ownerSchema,
    images: [imageSchema],
    coverImages: [imageSchema],
    ranking: { type: Number, default: 0 },
    isSaved: Boolean
  },
  { timestamps: true }
);

const Hostel = mongoose.model("Hostel", hostelSchema);
// export default Hostel;
module.exports = Hostel