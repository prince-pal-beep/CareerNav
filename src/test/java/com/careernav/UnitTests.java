package com.careernav;

import com.careernav.config.AppConfig;
import com.careernav.model.*;
import com.careernav.service.CareerRecommendationEngine;
import com.careernav.service.CareerRecommendationEngine.Recommendation;
import com.careernav.service.SkillGapService;

import java.util.*;

/** Plain-Java unit tests for the business logic (no database or server needed). Run: java -cp target/classes:target/test-classes com.careernav.UnitTests */
public class UnitTests {
    static int pass = 0, fail = 0;

    static void check(String id, String what, boolean ok, String detail) {
        System.out.println((ok ? "PASS" : "FAIL") + " | " + id + " | " + what + " | " + detail);
        if (ok) pass++; else fail++;
    }

    static Skill skill(int id, String name, int level) {
        Skill s = new Skill(); s.setSkillId(id); s.setSkillName(name); s.setLevel(level); return s;
    }

    static Career career(int id, String name, String cat, String desc, Skill... skills) {
        Career c = new Career(); c.setCareerId(id); c.setCareerName(name); c.setCategory(cat); c.setDescription(desc);
        c.getSkills().addAll(Arrays.asList(skills)); return c;
    }

    public static void main(String[] a) {
        CareerRecommendationEngine eng = new CareerRecommendationEngine();
        User u = new User(); u.setInterests("");
        Career dev = career(1, "Software Developer", "Software", "Builds software", skill(1, "Java", 5), skill(2, "SQL", 5));
        Career data = career(2, "Data Analyst", "Data & AI", "Analyses data", skill(2, "SQL", 5), skill(3, "Statistics", 5));

        Map<Integer, Integer> full = new HashMap<>(); full.put(1, 5); full.put(2, 5);
        List<Recommendation> r = eng.recommend(u, full, Arrays.asList(dev, data));
        check("UT-01", "All required skills at required level -> 80 (no interest bonus)", r.get(0).getScore() == 80 && r.get(0).getCareer() == dev, "score=" + r.get(0).getScore());

        r = eng.recommend(u, new HashMap<>(), Arrays.asList(dev));
        check("UT-02", "No skills -> score 0", r.get(0).getScore() == 0, "score=" + r.get(0).getScore());

        Map<Integer, Integer> part = new HashMap<>(); part.put(1, 3);
        r = eng.recommend(u, part, Arrays.asList(dev));
        check("UT-03", "Java level 3 of 5, SQL missing -> 80*3/10 = 24", r.get(0).getScore() == 24, "score=" + r.get(0).getScore());

        Map<Integer, Integer> over = new HashMap<>(); over.put(1, 5); over.put(2, 5);
        User u2 = new User(); u2.setInterests("software");
        r = eng.recommend(u2, over, Arrays.asList(dev));
        check("UT-04", "Interest keyword matches career text -> +20 (total 100)", r.get(0).getScore() == 100, "score=" + r.get(0).getScore());

        r = eng.recommend(u, full, Arrays.asList(data, dev));
        check("UT-05", "Results are sorted by score, highest first", r.get(0).getScore() >= r.get(1).getScore() && r.get(0).getCareer() == dev, "order=" + r.get(0).getCareer().getCareerName() + "," + r.get(1).getCareer().getCareerName());

        r = eng.recommend(u, full, Arrays.asList(data));
        check("UT-06", "Matched / missing skill lists are filled correctly", r.get(0).getMatchedSkills().contains("SQL") && r.get(0).getMissingSkills().contains("Statistics"), "matched=" + r.get(0).getMatchedSkills() + " missing=" + r.get(0).getMissingSkills());

        SkillGapService gap = new SkillGapService();
        SkillGapService.Result res = gap.analyze(data, full);
        check("UT-07", "Readiness = 100*credit/total (5 of 10 -> 50%)", res.getReadiness() == 50, "readiness=" + res.getReadiness());
        check("UT-08", "Exactly one missing skill (Statistics, gap 5)", res.getMissing().size() == 1 && res.getMissing().get(0).getGap() == 5, "missing=" + res.getMissing().size());

        SkillGapService.Result ready = gap.analyze(dev, full);
        check("UT-09", "All requirements met -> readiness 100, nothing missing", ready.getReadiness() == 100 && ready.getMissing().isEmpty(), "readiness=" + ready.getReadiness());

        Career c3 = career(3, "X", "Y", "Z", skill(1, "Java", 5), skill(2, "SQL", 2), skill(3, "Git", 3));
        SkillGapService.Result r3 = gap.analyze(c3, new HashMap<>());
        LearningResource lr1 = new LearningResource(); lr1.setSkillId(1); lr1.setTitle("Java course");
        LearningResource lr2 = new LearningResource(); lr2.setSkillId(2); lr2.setTitle("SQL course");
        List<SkillGapService.Step> steps = gap.buildRoadmap(r3, Arrays.asList(lr1, lr2));
        check("UT-10", "Roadmap lists biggest gap first and attaches matching resources", steps.size() == 3 && steps.get(0).getRow().getSkillName().equals("Java") && steps.get(0).getResources().size() == 1 && steps.get(1).getRow().getSkillName().equals("Git") && steps.get(1).getResources().isEmpty() && steps.get(2).getResources().size() == 1, "order=" + steps.get(0).getRow().getSkillName() + "," + steps.get(1).getRow().getSkillName() + "," + steps.get(2).getRow().getSkillName() + "; first=" + steps.get(0).getRow().getSkillName());

        String h1 = AppConfig.hash("Secret@1"), h2 = AppConfig.hash("Secret@1");
        check("UT-11", "Correct password verifies against stored hash", AppConfig.verify("Secret@1", h1), "verify=true");
        check("UT-12", "Wrong password is rejected", !AppConfig.verify("secret@1", h1), "verify=false");
        check("UT-13", "Same password hashed twice gives different salted hashes", !h1.equals(h2), "different=" + !h1.equals(h2));
        check("UT-14", "Malformed stored hash does not throw and returns false", !AppConfig.verify("x", "not-a-hash"), "verify=false");

        System.out.println("TOTAL: " + (pass + fail) + "  PASSED: " + pass + "  FAILED: " + fail);
        System.exit(fail == 0 ? 0 : 1);
    }
}
