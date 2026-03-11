package tests;


import org.junit.BeforeClass;
import org.junit.runner.RunWith;

import com.intuit.karate.junit4.Karate;


@RunWith(Karate.class)
//@KarateOptions(features = "src/test/java/features",tags="~@ignore")
public class TestRunner {

	@BeforeClass
	public static void before() {
		System.setProperty("karate.env","qa");
	}
}
