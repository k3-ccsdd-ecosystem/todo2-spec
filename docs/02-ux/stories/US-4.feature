@US-4 @PER-1
Feature: タスクの削除
  個人の利用者として、要らないタスクを削除したい。なぜなら、不要なタスクを一覧から外したいから。

  参照元: `docs/02-ux/personas.md`、`docs/01-planning/concept.md`
  関係する制約: なし

  @US-4-AC1
  Scenario: タスクを削除する
    Given タスクが一覧にある
    When そのタスクを削除する
    Then そのタスクが一覧から消える
    And 一覧のタスクの件数が 1 件減る

  @US-4-AC2
  Scenario: 複数のタスクのうち 1 件だけ削除する
    Given タスクが 3 件一覧にある
    When そのうち 1 件を削除する
    Then 削除したタスクだけが一覧から消える
    And 残りの 2 件は一覧に残る
