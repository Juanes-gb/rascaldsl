module Generator3

import IO;
import Set;
import List;
import Syntax;
import String;
import Parser;

str generator3(cst) {
    rVal =
        "Info of the planning DepartmentABC\n"
        + "All Persons:\n"
        + intercalate("\n",
            [ "<name>"
            | /(Person) `<ID name> { <Role role> , age <INT age> }` := cst
            ])
        + "\nAll actions of tasks:\n"
        + printTaskWithDuration(cst)
        + "\nOther way of listing all tasks:\n"
        + printTaskWithoutDuration(cst);

    return rVal;
}

str printTaskWithDuration(cst) {
    rVal = [];

    for (<action, prio, duration> <-
        [ <a, p, d>
        | /(Task) `Task <Action a> person <ID n> priority: <INT p> <Duration? d>` := cst
        ]) {

        rVal += "<printAction(action)> <prio> <printDuration(duration)>";
    }

    return intercalate(" &\n", rVal);
}

str printTaskWithoutDuration(cst) {
    rVal = [];

    for (<action, prio> <-
        { <a, p>
        | /(Task) `Task <Action a> person <ID n> priority: <INT p> <Duration? d>` := cst
        }) {

        rVal += "<printAction(action)> <prio>";
    }

    return intercalate(" ,\n", rVal);
}

str printAction(action) {
    if (/(LunchAction) `Lunch <ID location>` := action)
        return "Lunch at <location>";

    if (/(MeetingAction) `Meeting <STRING topic>` := action)
        return "Meeting <topic>";

    if (/(PaperAction) `Report <ID report>` := action)
        return "Report <report>";

    if (/(PaymentAction) `Pay <INT amount> euro` := action)
        return "Pay <amount> euro";

    return "Unknown action!";
}

str printDuration(duration) {
    if (/(Duration) `duration: <INT dl> <TimeUnit unit>` := duration)
        return "duration <dl>";

    return "";
}
