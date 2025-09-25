"""A Virtual Garden Simulation"""

import random;
import from byllm.llm { Model }

# Use Gemini for fun gardening tips
glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

"""Give a fun tip or reaction about garden status"""
def garden_tip(action: str, plant: str) -> str by llm();

walker Garden {
    has plant: str;
    has growth: int = 0;

    can start with `root entry;
    can care with plant_node entry;
}

node plant_node {
    has plant_type: str;
    has stage: int = 0;
}

# CLI entry point
with entry:__main__ {
    root spawn Garden("corn");
    root spawn Garden("bean");
    root spawn Garden("flower");
}

impl Garden.start {
    if not [root --> (`?plant_node)] {
        next = root ++> plant_node(self.plant);
    } else {
        next = [root --> (`?plant_node)];
    }
    visit next;
}

impl Garden.care {
    if [-->] {
        visit [-->];
    } else {
        here.stage += 1;
        self.growth += 1;

        if here.stage < 3 {
            print(garden_tip("care", here.plant_type));
            here ++> plant_node(here.plant_type);
        } else {
            print("Your", here.plant_type, "is fully grown!");
            disengage;
        }
    }
}

