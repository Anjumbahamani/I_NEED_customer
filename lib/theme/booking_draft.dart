class BookingDraft {
  String serviceTitle;
  double rating;
  int reviews;
  double fixedPrice;
  String duration;

  DateTime? selectedDate;
  String? selectedTime;

  String bookingNotes;
  int uploadedPhotosCount;

  String selectedAddress; // Home/Work
  String promoCode;
  bool promoApplied;

  String paymentMethod;
  double serviceCharge;
  double taxesFees;
  double discount;

  BookingDraft({
    required this.serviceTitle,
    required this.rating,
    required this.reviews,
    required this.fixedPrice,
    required this.duration,
    this.selectedDate,
    this.selectedTime,
    this.bookingNotes = "",
    this.uploadedPhotosCount = 0,
    this.selectedAddress = "Home",
    this.promoCode = "SAVE10",
    this.promoApplied = true,
    this.paymentMethod = "**** 4242",
    this.serviceCharge = 85.00,
    this.taxesFees = 7.50,
    this.discount = 10.00,
  });

  double get totalAmount => (serviceCharge + taxesFees - discount);

  BookingDraft copyWith({
    DateTime? selectedDate,
    String? selectedTime,
    String? bookingNotes,
    int? uploadedPhotosCount,
    String? selectedAddress,
    String? paymentMethod,
  }) {
    return BookingDraft(
      serviceTitle: serviceTitle,
      rating: rating,
      reviews: reviews,
      fixedPrice: fixedPrice,
      duration: duration,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      bookingNotes: bookingNotes ?? this.bookingNotes,
      uploadedPhotosCount: uploadedPhotosCount ?? this.uploadedPhotosCount,
      selectedAddress: selectedAddress ?? this.selectedAddress,
      promoCode: promoCode,
      promoApplied: promoApplied,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      serviceCharge: serviceCharge,
      taxesFees: taxesFees,
      discount: discount,
    );
  }

  static BookingDraft sample() => BookingDraft(
    serviceTitle: "Full Home Deep Cleaning",
    rating: 4.8,
    reviews: 124,
    fixedPrice: 89,
    duration: "3-4 Hours",
  );
}
