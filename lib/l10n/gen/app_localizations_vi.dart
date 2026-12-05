// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'Đăng nhập để lưu những số bạn đã giải.';

  @override
  String get registerSubtitle => 'Tạo tài khoản để lưu những số bạn giải được.';

  @override
  String get loginTeam => 'Thực hiện bởi';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get loadingSolved => 'Đang tải các số của bạn…';

  @override
  String get solvedLoadError =>
      'Không tải được các số đã giải. Những lần giải mới vẫn sẽ được lưu.';

  @override
  String get navPlay => 'Chơi';

  @override
  String get navHelp => 'Trợ giúp';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get helpTitle => 'Cách chơi';

  @override
  String get helpRuleGoal =>
      'Lập một đẳng thức đúng bằng 4 chữ số của số, theo đúng thứ tự xuất hiện.';

  @override
  String get helpRuleDrag =>
      'Kéo phép toán vào trước, giữa hoặc sau các chữ số. Để bỏ một mảnh, kéo nó ra ngoài hoặc chạm hai lần.';

  @override
  String get helpRuleEquals =>
      'Dấu = là một mảnh duy nhất: đặt nó ở chỗ đẳng thức chia làm hai vế.';

  @override
  String get helpRuleNoJoin =>
      'Các chữ số không ghép lại: 2 3 không phải 23. Giữa hai chữ số luôn phải có một phép toán.';

  @override
  String get helpRuleLevels =>
      'Cấp càng khó thì càng ít phép toán. Chỉ cấp Dễ chấp nhận phép chia không ra số nguyên.';

  @override
  String get helpRuleSolved =>
      'Mỗi số bạn giải được lưu vào tài khoản và không xuất hiện lại ở cấp đó. Nếu bí, hãy bấm Bỏ qua.';

  @override
  String get helpClose => 'Đã hiểu';

  @override
  String get helpRuleScore =>
      'Mỗi số giải được có điểm theo cấp: Dễ 1, Trung bình 2, Nâng cao 3 và Khó 5. Điểm được lưu vào tài khoản.';

  @override
  String get helpRuleShop =>
      'Dùng điểm trong Cửa hàng để mua trang phục chú hề và hiệu ứng chiến thắng. Bảng xếp hạng tính mọi điểm bạn từng kiếm được, kể cả điểm đã tiêu.';

  @override
  String get navScores => 'Điểm';

  @override
  String get navShop => 'Cửa hàng';

  @override
  String get cancel => 'Hủy';

  @override
  String get save => 'Lưu';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Đã kiếm $points điểm',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Số dư: $points điểm',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Điểm';

  @override
  String get scoresRanking => 'Bảng xếp hạng chung';

  @override
  String get scoresMine => 'Số của tôi';

  @override
  String rankingNickname(String name) {
    return 'Biệt danh của bạn: $name';
  }

  @override
  String get rankingEditNickname => 'Đổi';

  @override
  String get rankingNote =>
      'Bảng xếp hạng dùng mọi điểm mỗi người chơi từng kiếm được; tiêu điểm ở cửa hàng không làm ai tụt hạng.';

  @override
  String get rankingLoadError => 'Không tải được bảng xếp hạng.';

  @override
  String get rankingEmpty => 'Chưa ai ghi điểm. Hãy là người đầu tiên!';

  @override
  String get rankingYou => 'bạn';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'Biệt danh của bạn trên bảng xếp hạng';

  @override
  String get nicknameHint => 'Từ 1 đến 20 ký tự';

  @override
  String get shopTitle => 'Cửa hàng';

  @override
  String get shopSkins => 'Trang phục chú hề';

  @override
  String get shopEffects => 'Hiệu ứng chiến thắng';

  @override
  String get shopEffectsHint =>
      'Thứ xuất hiện trên màn hình khi bạn giải đúng. Chạm Thử để xem.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Mua · $price',
      zero: 'Miễn phí',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Còn thiếu $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Dùng';

  @override
  String get shopEquipped => 'Đang dùng';

  @override
  String get shopTry => 'Thử';

  @override
  String get shopBought => 'Đã mua! Đang được dùng.';

  @override
  String get shopNotEnough => 'Không đủ điểm.';

  @override
  String get shopBuyError => 'Không hoàn tất được giao dịch. Hãy thử lại.';

  @override
  String get skinClassic => 'Cổ điển';

  @override
  String get skinWizard => 'Phù thủy';

  @override
  String get skinRobot => 'Người máy';

  @override
  String get skinPirate => 'Cướp biển';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Phi hành gia';

  @override
  String get skinSkeleton => 'Bộ xương';

  @override
  String get effectClowns => 'Chú hề';

  @override
  String get effectConfetti => 'Pháo giấy';

  @override
  String get effectStars => 'Ngôi sao';

  @override
  String get effectCoins => 'Mưa tiền xu';

  @override
  String get effectFireworks => 'Pháo hoa';

  @override
  String get musicVolume => 'Âm lượng nhạc';

  @override
  String get soundVolume => 'Âm lượng hiệu ứng';

  @override
  String get scoreTitle => 'Điểm';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã giải $count số',
      zero: 'Chưa giải số nào',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points điểm',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Bạn chưa giải số nào. Các lần giải sẽ hiện ở đây.';

  @override
  String get historyLoadError => 'Không tải được lịch sử.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsTheme => 'Chủ đề';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsAccount => 'Tài khoản';

  @override
  String get settingsMode => 'Giao diện';

  @override
  String get modeSystem => 'Hệ thống';

  @override
  String get modeLight => 'Sáng';

  @override
  String get modeDark => 'Tối';

  @override
  String get settingsAccent => 'Màu nhấn';

  @override
  String get accentTheme => 'Theo chủ đề';

  @override
  String get accentCoral => 'San hô';

  @override
  String get accentSky => 'Bầu trời';

  @override
  String get accentMint => 'Bạc hà';

  @override
  String get accentViolet => 'Tím';

  @override
  String get accentRose => 'Hồng';

  @override
  String get settingsFont => 'Phông chữ';

  @override
  String get settingsTextSize => 'Cỡ chữ';

  @override
  String get sizeSmall => 'Nhỏ';

  @override
  String get sizeMedium => 'Vừa';

  @override
  String get sizeLarge => 'Lớn';

  @override
  String get sizeExtraLarge => 'Rất lớn';

  @override
  String get settingsPreview => 'Chữ trong trò chơi trông như thế này.';

  @override
  String get settingsSound => 'Âm thanh';

  @override
  String get soundTurnOn => 'Bật âm thanh';

  @override
  String get soundTurnOff => 'Tắt âm thanh';

  @override
  String get musicTurnOn => 'Bật nhạc';

  @override
  String get musicTurnOff => 'Tắt nhạc';

  @override
  String get music => 'Nhạc';

  @override
  String get musicHint => 'Nhạc gốc do chính trò chơi phát. Mặc định tắt.';

  @override
  String get themeToLight => 'Chuyển sang chế độ sáng';

  @override
  String get themeToDark => 'Chuyển sang chế độ tối';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get soundEffectsHint =>
      'Âm thanh khi giải đúng, sai, đặt mảnh và bỏ qua. Mặc định tắt.';

  @override
  String settingsSignedInAs(String email) {
    return 'Đã đăng nhập: $email';
  }

  @override
  String get themeFelt => 'Nỉ';

  @override
  String get themeCosmic => 'Vũ trụ';

  @override
  String get themeMinimal => 'Tối giản';

  @override
  String get levelEasy => 'Dễ';

  @override
  String get levelIntermediate => 'Trung bình';

  @override
  String get levelAdvanced => 'Nâng cao';

  @override
  String get levelHard => 'Khó';

  @override
  String get gameInstructions =>
      'Kéo các mảnh để lập một đẳng thức đúng với 4 chữ số.';

  @override
  String get gameRemoveHint =>
      'Để bỏ một mảnh, kéo nó ra khỏi biểu thức hoặc chạm hai lần.';

  @override
  String get gameEqualsHolder => 'Kéo dấu = vào biểu thức';

  @override
  String get gamePreviewEmpty => 'Công thức sẽ hiện ở đây khi bạn ghép.';

  @override
  String get gameCheck => 'Kiểm tra';

  @override
  String get gameClear => 'Xóa';

  @override
  String get gameSkip => 'Bỏ qua';

  @override
  String get gameNext => 'Số tiếp theo';

  @override
  String get solvedDialogTitle => 'Đúng rồi!';

  @override
  String verdictCorrect(String value) {
    return 'Chính xác! Cả hai vế đều bằng $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Chưa đúng: vế trái bằng $left và vế phải bằng $right.';
  }

  @override
  String get solvedTitle => 'Đã giải!';

  @override
  String get errMissingEquals => 'Hãy đặt dấu = vào biểu thức.';

  @override
  String get errMultipleEquals => 'Chỉ dùng một dấu =.';

  @override
  String get errEmptyLeft => 'Bên trái dấu = còn thiếu.';

  @override
  String get errEmptyRight => 'Bên phải dấu = còn thiếu.';

  @override
  String get errDigitsMismatch => 'Bốn chữ số phải giữ nguyên thứ tự ban đầu.';

  @override
  String get errOperatorNotAllowed => 'Phép toán này không có ở cấp này.';

  @override
  String get errMissingOperator =>
      'Chỗ này thiếu một phép toán. Các chữ số không ghép lại: 2 3 không phải 23.';

  @override
  String get errMissingOperand =>
      'Cạnh phép toán này còn thiếu một số hoặc biểu thức.';

  @override
  String get errUnclosedGroup => 'Nhóm này đã mở nhưng chưa đóng.';

  @override
  String get errUnexpectedCloser => 'Dấu đóng này không khớp với dấu mở nào.';

  @override
  String get errMisplacedFactorial =>
      'Dấu ! phải đứng ngay sau một số hoặc một nhóm.';

  @override
  String get errDivisionByZero => 'Không thể chia cho 0.';

  @override
  String get errNonIntegerDivision => 'Ở cấp này, phép chia phải ra số nguyên.';

  @override
  String get errNegativeSqrt => 'Số âm không có căn bậc hai.';

  @override
  String get errInvalidFactorial => 'Giai thừa chỉ có với số nguyên không âm.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Giai thừa quá lớn (tối đa là $max!).';
  }

  @override
  String get errUndefinedResult => 'Phép tính này không ra một số hợp lệ.';

  @override
  String get errProfessorRejected =>
      'Bộ chấm của giáo sư không chấp nhận phép tính này: dùng số nguyên đến 32536, lũy thừa với số đến 9, mỗi lần một dấu ! và căn khai được hết.';

  @override
  String get opPlus => 'Phép cộng';

  @override
  String get opMinus => 'Phép trừ hoặc dấu âm';

  @override
  String get opTimes => 'Phép nhân';

  @override
  String get opDivide => 'Phép chia';

  @override
  String get opPower => 'Lũy thừa';

  @override
  String get opSqrt => 'Căn bậc hai';

  @override
  String get opCbrt => 'Căn bậc ba';

  @override
  String get opFactorial => 'Giai thừa';

  @override
  String get opParenOpen => 'Mở ngoặc';

  @override
  String get opParenClose => 'Đóng ngoặc';

  @override
  String get opAbsOpen => 'Mở giá trị tuyệt đối';

  @override
  String get opAbsClose => 'Đóng giá trị tuyệt đối';

  @override
  String get opFloorOpen => 'Mở làm tròn xuống';

  @override
  String get opFloorClose => 'Đóng làm tròn xuống';

  @override
  String get opCeilOpen => 'Mở làm tròn lên';

  @override
  String get opCeilClose => 'Đóng làm tròn lên';

  @override
  String get opEquals => 'Bằng';

  @override
  String get loginGuest => 'Chơi không cần đăng nhập';

  @override
  String get loginGuestHint =>
      'Không có tài khoản, tiến trình chỉ được lưu trên thiết bị này.';

  @override
  String get accountTitle => 'Tài khoản';

  @override
  String get accountButton => 'Tài khoản';

  @override
  String get guestTitle => 'Bạn đang chơi với tư cách khách';

  @override
  String get guestPrompt =>
      'Đăng nhập hoặc tạo tài khoản để lưu số lên đám mây, vào bảng xếp hạng và mua sắm trong cửa hàng.';

  @override
  String get guestSignIn => 'Đăng nhập hoặc tạo tài khoản';

  @override
  String get shopNeedsAccount =>
      'Hãy đăng nhập bằng tài khoản để mua trong cửa hàng.';

  @override
  String get close => 'Đóng';

  @override
  String get loginOr => 'hoặc';

  @override
  String get signOutError => 'Không đăng xuất được. Hãy thử lại.';

  @override
  String get loginNoAccount => 'Chưa có tài khoản?';

  @override
  String get loginCreateAccount => 'Tạo tài khoản';

  @override
  String get loginHasAccount => 'Đã có tài khoản?';

  @override
  String get loginSignInInstead => 'Đăng nhập';

  @override
  String get fuiSignIn => 'Đăng nhập';

  @override
  String get fuiRegister => 'Tạo tài khoản';

  @override
  String get fuiEmail => 'Email';

  @override
  String get fuiPassword => 'Mật khẩu';

  @override
  String get fuiConfirmPassword => 'Xác nhận mật khẩu';

  @override
  String get fuiForgotPassword => 'Quên mật khẩu?';

  @override
  String get fuiForgotPasswordTitle => 'Quên mật khẩu';

  @override
  String get fuiForgotPasswordHint =>
      'Nhập email, chúng tôi sẽ gửi liên kết để đặt lại mật khẩu.';

  @override
  String get fuiResetPassword => 'Đặt lại mật khẩu';

  @override
  String get fuiGoBack => 'Quay lại';

  @override
  String get fuiResetEmailSent =>
      'Chúng tôi đã gửi email có liên kết đặt lại mật khẩu. Hãy kiểm tra hộp thư.';

  @override
  String get fuiSignInWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get fuiEmailRequired => 'Cần nhập email';

  @override
  String get fuiEmailInvalid => 'Email không hợp lệ';

  @override
  String get fuiPasswordRequired => 'Cần nhập mật khẩu';

  @override
  String get fuiConfirmPasswordRequired => 'Hãy xác nhận mật khẩu';

  @override
  String get fuiPasswordsDontMatch => 'Mật khẩu không khớp';

  @override
  String get fuiWrongPassword =>
      'Sai mật khẩu hoặc tài khoản không có mật khẩu';

  @override
  String get fuiUserNotFound => 'Không có tài khoản nào với email này';

  @override
  String get fuiEmailTaken => 'Đã có tài khoản dùng email này';

  @override
  String get fuiWeakPassword => 'Mật khẩu phải có ít nhất 6 ký tự';

  @override
  String get fuiUnknownError => 'Đã xảy ra lỗi. Hãy thử lại.';

  @override
  String get tutorialTitle => 'Ván đầu tiên';

  @override
  String tutorialStep(int step, int total) {
    return 'Bước $step/$total';
  }

  @override
  String get tutorialDrag =>
      'Kéo một phép toán từ bảng vào khoảng trống giữa hai chữ số. Ở đây: + giữa 1 và 5, và × giữa 2 và 3.';

  @override
  String get tutorialEquals =>
      'Kéo dấu = đến chỗ đẳng thức tách thành hai vế: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Chạm Kiểm tra. Nếu hai vế bằng nhau là bạn đúng! Để bỏ một mảnh, kéo nó ra ngoài hoặc chạm hai lần.';

  @override
  String get tutorialSkip => 'Bỏ qua';

  @override
  String get tutorialNext => 'Tiếp';

  @override
  String get tutorialPlay => 'Chơi!';

  @override
  String get tutorialBack => 'Quay lại';

  @override
  String get helpShowTutorial => 'Xem hướng dẫn';
}
