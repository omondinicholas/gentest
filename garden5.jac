"""A Simple Garden Growing Game"""

walker Garden {
    has plant_type: str;
    has stage: int = 0;

    can start with `root entry;
    can care with plant entry;
}

node plant {
    has plant_type: str;
    has stage: int = 0;
}

# Will run when in CLI mode (not in cloud)
with entry:__main__ {
    root spawn Garden("Sunflower");
    root spawn Garden("Rose");
}

impl Garden.start {
    if not [root --> (`?plant)] {
        next = root ++> plant(self.plant_type, self.stage);
    } else {
        next = [root --> (`?plant)];
    }
    visit next;
}

impl Garden.care {
    if [-->] {
        visit [-->];
    } else {
        here.stage += 1;

        if here.stage < 3 {
            print("Your", here.plant_type, "is growing. Stage:", here.stage, "/ 3");
            here ++> plant(here.plant_type, here.stage);
        } else {
            print("Your", here.plant_type, "is fully grown!");
            disengage;
        }
    }
}
