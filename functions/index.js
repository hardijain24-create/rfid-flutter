const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

const twilio = require("twilio");

// 🔥 Twilio Credentials
const twilioSID = process.env.TWILIO_SID;
const twilioAuth = process.env.TWILIO_AUTH;


const client = twilio(accountSid, authToken);

// Your Twilio Number
const twilioNumber = "+15412755748";

exports.sendSMSOnStatusChange = functions.firestore
  .document("students/{studentId}")
  .onUpdate(async (change, context) => {

    const before = change.before.data();
    const after = change.after.data();

    // No change → No SMS
    if (!before || !after) return;
    if (before.status === after.status) return;

    const parentPhone = after.parentPhone;
    const studentName = after.name;
    const newStatus = after.status;

    if (!parentPhone || !studentName) return;

    let msg = "";

    if (newStatus === "inside") {
      msg = `${studentName} has ENTERED the school safely.`;
    } 
    else if (newStatus === "outside") {
      msg = `${studentName} has EXITED the school.`;
    } 
    else {
      msg = `${studentName}'s status updated: ${newStatus}`;
    }

    console.log("Sending SMS:", msg);

    return client.messages.create({
      body: msg,
      from: twilioNumber,
      to: `+91${parentPhone}`
    });
  });
