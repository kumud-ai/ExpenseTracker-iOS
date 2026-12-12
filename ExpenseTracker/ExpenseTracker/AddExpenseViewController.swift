import UIKit

final class AddExpenseViewController: UIViewController {
    private let titleField = UITextField()
    private let amountField = UITextField()
    private let categoryControl = UISegmentedControl(items: ["Food", "Travel", "Bills", "Other"])
    private let datePicker = UIDatePicker()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Expense"
        view.backgroundColor = .systemGroupedBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        buildForm()
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    private func buildForm() {
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: scroll.frameLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scroll.frameLayoutGuide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -24)
        ])

        stack.addArrangedSubview(fieldLabel("Expense name"))
        configure(titleField, placeholder: "e.g. Lunch with friends", keyboard: .default)
        stack.addArrangedSubview(titleField)

        stack.addArrangedSubview(fieldLabel("Amount"))
        configure(amountField, placeholder: "e.g. 250.00", keyboard: .decimalPad)
        stack.addArrangedSubview(amountField)

        stack.addArrangedSubview(fieldLabel("Category"))
        categoryControl.selectedSegmentIndex = 0
        stack.addArrangedSubview(categoryControl)

        stack.addArrangedSubview(fieldLabel("Date"))
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .compact
        stack.addArrangedSubview(datePicker)

        let save = UIButton(type: .system)
        save.setTitle("Save expense", for: .normal)
        save.titleLabel?.font = .systemFont(ofSize: 17, weight: .bold)
        save.setTitleColor(.white, for: .normal)
        save.backgroundColor = .systemIndigo
        save.layer.cornerRadius = 14
        save.heightAnchor.constraint(equalToConstant: 54).isActive = true
        save.addTarget(self, action: #selector(saveExpense), for: .touchUpInside)
        stack.addArrangedSubview(save)

        let note = UILabel()
        note.text = "Your expenses are saved on this device and remain available after you close the app."
        note.textColor = .secondaryLabel
        note.font = .systemFont(ofSize: 13)
        note.numberOfLines = 0
        stack.addArrangedSubview(note)
    }

    private func fieldLabel(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        return label
    }

    private func configure(_ field: UITextField, placeholder: String, keyboard: UIKeyboardType) {
        field.placeholder = placeholder
        field.keyboardType = keyboard
        field.borderStyle = .roundedRect
        field.backgroundColor = .secondarySystemGroupedBackground
        field.heightAnchor.constraint(equalToConstant: 50).isActive = true
        field.autocorrectionType = .no
    }

    @objc private func dismissKeyboard() { view.endEditing(true) }

    @objc private func saveExpense() {
        let name = (titleField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty else {
            alert("Please enter an expense name.")
            return
        }
        guard let amountText = amountField.text,
              let amount = Double(amountText.replacingOccurrences(of: ",", with: ".")),
              amount > 0, amount.isFinite else {
            alert("Please enter a valid amount greater than zero.")
            return
        }
        let categories = ["Food", "Travel", "Bills", "Other"]
        let category = categories[max(0, categoryControl.selectedSegmentIndex)]
        ExpenseStore.shared.add(Expense(title: name, amount: amount, category: category, date: datePicker.date))
        titleField.text = ""
        amountField.text = ""
        datePicker.date = Date()
        categoryControl.selectedSegmentIndex = 0
        alert("Your expense has been saved.")
    }

    private func alert(_ message: String) {
        let alert = UIAlertController(title: "Expense Tracker", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
