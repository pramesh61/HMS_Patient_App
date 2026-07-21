# Implementation Plan - Massive Patient Portal Expansion

This plan transforms the current app into a feature-complete patient portal with a massive clinical dataset, advanced appointment booking, financial transparency, and profile management.

## User Review Required

> [!IMPORTANT]
> - **Data Volume**: I will be adding ~23 distinct departments with their respective doctors and contact information.
> - **Financial Integration**: Appointment bookings will now include detailed financial tracking (Paid Amount, Due Amount, Return Amount).
> - **Profile Editing**: A new dedicated section will allow patients to update their personal identity, including contact info and profile photos.
> - **QR Integration**: Receipts will now feature a QR code for digital billing verification.

## Proposed Changes

### [Domain & Data]

#### [MODIFY] [models.dart](file:///Users/prameshlamichhane/development/HMS/lib/domain/models.dart)
- Update `UserProfile` to include blood group, member status, and support photo URLs.
- Update `Appointment` to include: Gender, ID Type, ID Number, Payment Method, Total Amount, Paid Amount, Due Amount, and Return Amount.
- Update `Doctor` to include profile photo URLs.
- Add `DepartmentDetail` model to handle location and specific contact numbers.

#### [MODIFY] [hospital_controller.dart](file:///Users/prameshlamichhane/development/HMS/lib/domain/hospital_controller.dart)
- **Massive Data Injection**: Populate 23 departments (Cardiology to Dentistry) with unique doctors and contact details.
- **Enhanced Blogs**: Add 5+ health blogs with high-quality clinical imagery.
- **Ambulance Data**: Expand the list of available ambulance services.
- **Logic Updates**:
    - `updateProfile(UserProfile newProfile)`: Real-time update of user data.
    - `bookAppointment(...)`: Update to handle new financial and identity fields.

### [UI Dashboards]

#### [NEW] `lib/screens/edit_profile_page.dart`
- Full-screen form to edit: Name, Email, Phone, Blood Group, and Photo (simulated).
- "Save Changes" with animated feedback.

#### [NEW] `lib/screens/booking_form_page.dart`
- Advanced registration form with:
    - Identity: ID Type (Passport, National ID, etc.), ID Number.
    - Personal: Gender selection.
    - Financial: Payment method dropdown, real-time calculation of Due/Return amounts based on Paid amount.
    - Summary: Final ticket preview.

#### [MODIFY] [home_dashboard.dart](file:///Users/prameshlamichhane/development/HMS/lib/screens/home_dashboard.dart)
- Update Health Blogs to show actual clinical pictures.
- Ensure the Specialty grid correctly navigates to the expanded department list.

#### [MODIFY] [appointment_dashboard.dart](file:///Users/prameshlamichhane/development/HMS/lib/screens/appointment_dashboard.dart)
- Update the Ticket UI to show the detailed financial summary and a **QR Code** for the bill.
- Fix vertical spacing and ensure "Previous Records" handle the new data format.

#### [MODIFY] [more_dashboard.dart](file:///Users/prameshlamichhane/development/HMS/lib/screens/more_dashboard.dart)
- Link the profile header to the new `EditProfilePage`.
- Expand "Hospital Info" to show the 23-department directory.

## Verification Plan

### Automated Verification
- Run `flutter analyze` to ensure zero compilation errors with the new massive dataset.

### Manual Verification
- **Profile Edit**: Update user name and verify it reflects on the Home dashboard instantly.
- **Advanced Booking**: Complete a booking with "Paid: 5000" on a "Total: 3000" visit and verify "Return: 2000" is calculated and displayed on the receipt.
- **QR Check**: Verify the QR code appears on both upcoming tickets and previous receipts.
- **Department Browse**: Verify all 23 departments are visible and contain doctor details.
