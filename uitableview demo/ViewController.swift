
import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate{
    let Fruits = ["Apple", "Banana", "Orange", "Kiwi", "Mango", "Pineapple", "Strawberry", "Watermelon", "Muskmelon", "Papaya", "Guava", "Avocado", "Cantaloupe", "Cranberry", "Grape", "Kiwi", "Lychee", "Nance", "Peach", "Pear", "Plum", "Quince", "Raspberry", "Strawberry", "Tamarillo", "Tomato", "Ugli fruit", "Yuzu", "Zucchini"]
    @IBOutlet weak var tableView: UITableView! // ib outlet for table that connects storyboard
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }
    func tableView(_ tableView:UITableView, numberOfRowsInSection section: Int) -> Int {
        return Fruits.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexpath : IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.text = Fruits[indexpath.row]
        return cell
    }
}
