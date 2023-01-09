package performance

import com.intuit.karate.gatling.PreDef._
import io.gatling.core.Predef._
import scala.concurrent.duration._

class PerfTest extends Simulation {

  val protocol = karateProtocol(
  )

  //  protocol.nameResolver = (req, ctx) => req.getHeader("karate-name")
  //  protocol.runner.karateEnv("perf")

  val createPatientAndAppointment = scenario("create and verify patient and appt").exec(karateFeature("classpath:performance/CreatePatientAndAppointment.feature"))

  setUp(
    createPatientAndAppointment.inject(
      atOnceUsers(100)
    ).protocols(protocol)
  )

}