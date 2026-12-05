# User stories

These stories describe possible user outcomes for product discovery. They are
not implementation specifications or commitments. Acceptance criteria are
discussion prompts for what a useful outcome could look like, not a
prescription for the technical solution.

## 1. Notice a possible health concern while away

**Persona:** Ernest, an experienced hobbyist who keeps separate freshwater
and saltwater aquariums, including a sensitive, high-value fish.

**Story:** As an aquarium owner who cannot watch every tank continuously, I
want Posejdon to notify me when it observes a potentially concerning change
in a tank I have marked for closer monitoring, so that I can investigate and
decide whether to act sooner.

**Context:** Ernest has provided tank and species details, linked a camera to
each tank, and enabled higher-priority notifications for his saltwater tank.
While he is away, the camera captures behavior or appearance that may be
consistent with a health concern.

**Desired outcome:** Ernest receives a timely, actionable prompt to check the
tank and can use the available evidence to decide what to do, rather than
discovering the change much later.

**Acceptance criteria to discuss:**

- The notification identifies the affected tank and when the observation was
  made.
- It describes the visible observations and why they may warrant attention,
  distinguishes a possibility from a diagnosis, and communicates uncertainty.
- It suggests safe next steps, such as checking relevant water parameters or
  seeking advice from a qualified aquatic veterinarian; it does not prescribe
  medication or dosing based only on camera analysis.
- Ernest can open the supporting image or clip when available and can
  acknowledge or dismiss the alert.
- If monitoring is unavailable or the evidence is insufficient, Posejdon says
  so rather than implying the tank is healthy or continuously monitored.

**Assumptions and risks:** Camera footage may not show enough to assess a
health concern; visual patterns can be ambiguous and false alerts can cause
unnecessary worry. The value depends on useful evidence and honest limits,
not on claiming automated diagnosis.

## 2. Get started with a new aquarium

**Persona:** Maya, a first-time fish keeper who is unsure how to prepare a
tank for its intended inhabitants.

**Story:** As a new aquarium owner, I want an assistant to help me understand
the setup information and checks relevant to my planned tank, so that I can
make more informed decisions before introducing fish.

**Acceptance criteria to discuss:**

- Maya can describe the tank and intended species in everyday language and
  review or correct what the assistant understood.
- Guidance identifies important unknowns and distinguishes general
  information from advice that depends on the specific tank.
- The assistant explains why suggested checks matter and points out when
  species or setup compatibility needs further research.
- The assistant does not imply that a checklist guarantees a safe or
  successful aquarium.

**Assumptions and risks:** Beginners may not know which measurements or
details to provide. Guidance must avoid oversimplifying cycling, stocking,
or species-specific care.

## 3. Understand a concerning water reading

**Persona:** Sam, a hobbyist who tests water periodically but has difficulty
interpreting readings and changes over time.

**Story:** As an aquarium owner who has recorded a water measurement, I want
to understand how it compares with my tank's context and recent readings, so
that I can decide what to verify or investigate next.

**Acceptance criteria to discuss:**

- Sam can record a value with its unit and measurement time, and can correct
  an entry.
- The assistant surfaces missing context, stale measurements, and relevant
  changes instead of treating every reading as current and certain.
- An explanation shows which recorded values and tank details informed it.
- Suggested next steps are cautious and do not infer a definitive cause from
  one measurement.

**Assumptions and risks:** Test kits and sensors may be inaccurate, units may
be confused, and target ranges can vary by species and setup. The owner
should be able to verify the source and context of guidance.

## 4. Keep up with routine care

**Persona:** Jo, a busy owner who wants consistency but forgets recurring
maintenance tasks.

**Story:** As an aquarium owner with a regular care routine, I want reminders
that reflect my tank and schedule, so that I can keep track of planned tasks
without relying on memory.

**Acceptance criteria to discuss:**

- Jo can create, edit, snooze, and complete reminders.
- Reminders are associated with the right tank and show their schedule.
- A reminder does not claim that a task is needed solely because a generic
  schedule elapsed when tank-specific context matters.
- Missed tasks remain visible without generating excessive notifications.

**Assumptions and risks:** Care schedules vary. Reminders should be owner
controlled and should not encourage unnecessary maintenance.

## 5. Oversee several tanks in one place

**Persona:** Alex, an experienced hobbyist with several aquariums and
different monitoring needs for each.

**Story:** As an owner of multiple aquariums, I want a clear overview of each
tank's recent status and open items, so that I can focus attention where it
is most needed without mixing up tank information.

**Acceptance criteria to discuss:**

- Each reading, camera, reminder, and alert is clearly associated with one
  tank.
- The overview distinguishes a recent observation from stale or unavailable
  data.
- Alex can see which tanks need attention and open the relevant evidence.
- The interface avoids implying that an unmonitored tank has no issues.

**Assumptions and risks:** A summary can hide important differences between
tanks; users need clear recency and source information.

## 6. Know when monitoring has stopped

**Persona:** Priya, an owner who relies on a camera or sensor while away from
home.

**Story:** As an owner relying on remote monitoring, I want to know when a
device stops reporting or its data becomes stale, so that I do not mistake a
lack of alerts for evidence that everything is fine.

**Acceptance criteria to discuss:**

- Priya is told which device or tank is affected and when data was last
  received.
- The product distinguishes a device/connectivity problem from an observed
  aquarium problem.
- Monitoring status is visible without waiting for an aquarium-health alert.
- Priya can acknowledge the outage and see when data resumes.

**Assumptions and risks:** Device connectivity may be intermittent. Repeated
outage notifications can cause alert fatigue, while silent failures can
create a false sense of security.
