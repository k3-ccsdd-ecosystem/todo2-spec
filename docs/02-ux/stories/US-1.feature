@US-1 @PER-1
Feature: タスク一覧の表示
  個人の利用者として、自分のタスクの一覧を見たい。なぜなら、今あるタスクを確認したいから。

  参照元: `docs/02-ux/personas.md`、`docs/01-planning/concept.md`
  関係する制約: なし

  @US-1-AC1
  Scenario: 登録済みのタスクが一覧に表示される
    Given タスクが 3 件登録されている
    When タスク一覧を開く
    Then 一覧に 3 件のタスクが表示される

  # 企画書に無い振る舞い
  @US-1-AC2
  Scenario: タスクが 1 件も無いときの一覧
    Given タスクが 1 件も登録されていない
    When タスク一覧を開く
    Then 一覧には 1 件も表示されない
