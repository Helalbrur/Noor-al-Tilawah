# স্ক্রিন তালিকা
| স্ক্রিন | কাজ | অবস্থা |
|---|---|---|
| হোম | পাঠ ও আজকের রিভিশন | তৈরি |
| পাঠ | হরফ ও চার আকৃতি | তৈরি |
| কুইজ/ফলাফল | পরীক্ষা | তৈরি |
| উচ্চারণ | শোনা, রেকর্ড, ফলাফল | বাকি |
| কায়দা পাঠ | হরকত, শব্দ, আয়াত | বাকি |
| হোমওয়ার্ক | কাজ জমা ও শিক্ষকের মন্তব্য | বাকি |
| প্রোফাইল | লগইন, অগ্রগতি | বাকি |

# ডেটাবেস (Firestore, লগইন যোগ করার সময়)
- users/{userId}: name, role (student/teacher), createdAt
- users/{userId}/progress/{lessonId}: score, passed, updatedAt
- users/{userId}/reviews/{letter}: stage, dueAt
- users/{userId}/recordings/{id}: letter, audioPath, result, teacherNote
- homework/{id}: studentId, lessonId, status, feedback

পাঠ ও অডিও অ্যাপের ভেতরে থাকবে।

# ফোল্ডার কাঠামো
- lib/data: হরফ ও পাঠ
- lib/services: অগ্রগতি, পরে অডিও ও API
- lib/screens: স্ক্রিনসমূহ
