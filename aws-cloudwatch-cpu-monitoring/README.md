# AWS CloudWatch CPU Monitoring & SNS Email Alerting

A hands-on AWS lab that monitors EC2 CPU utilization with Amazon CloudWatch and sends an email notification through Amazon SNS when CPU usage reaches the configured threshold.

## Project objective

Launch an Amazon Linux 2023 EC2 instance, configure an SNS email subscription, create a CloudWatch CPU alarm, generate CPU load with `stress-ng`, verify the alarm and email notification, and clean up the resources.

## Architecture

![AWS CPU monitoring architecture](architecture/aws-cpu-monitoring-architecture.png)

**Flow:** EC2 generates CPU utilization metrics → CloudWatch evaluates the metric against the alarm threshold → the alarm action publishes to SNS → SNS sends an email notification to the confirmed subscriber.

## AWS services and tools

- **Amazon EC2** — compute instance running Amazon Linux 2023.
- **Amazon CloudWatch** — monitors the `CPUUtilization` metric and evaluates the alarm.
- **Amazon SNS** — distributes alarm notifications through an email subscription.
- **EC2 Instance Connect / SSH** — terminal access to the instance.
- **stress-ng** — generates a controlled CPU workload for testing.

## Configuration recorded in the lab

| Setting | Value |
|---|---|
| Region | Europe (Stockholm), `eu-north-1` |
| Operating system | Amazon Linux 2023 |
| Example instance type | `t3.micro` (or available eligible type) |
| CloudWatch metric | `CPUUtilization` |
| Statistic | Average |
| Period | 1 minute |
| Alarm condition | Greater than or equal to 70% |
| SNS protocol | Email |
| Load test duration | 180 seconds |

## Implementation summary

1. Launch the EC2 instance and wait for the instance status checks to pass.
2. Create the standard SNS topic `CloudWatch-CPU-Alerts`.
3. Create an email subscription and confirm it using the message delivered to the inbox.
4. Create a CloudWatch alarm for the instance's `CPUUtilization` metric, using a 1-minute period and a 70% threshold.
5. Connect to the instance and install `stress-ng`.
6. Run the bounded CPU stress test:
   ```bash
   stress-ng --cpu "$(nproc)" --timeout 180s &
   ```
7. Observe CPU usage with `top`, then verify the CloudWatch alarm transition and SNS email.
8. After the stress test ends, check whether CPU utilization returns to baseline and the alarm returns to `OK`.
9. Delete the lab resources to avoid ongoing charges.

## Evidence screenshots

The screenshots included in `screenshots/` are the original evidence supplied for this project, with visible account identifiers, email address, instance identifiers, IP addresses, and URL tokens blurred before packaging.

1. `01-cloudwatch-alarm-list.png` — CloudWatch alarm list showing the alarm in `In alarm`.
2. `02-sns-confirmed-subscription.png` — SNS email subscription showing `Confirmed`.
3. `03-cpu-stress-test-terminal.png` — terminal showing `stress-ng` consuming CPU.
4. `04-cloudwatch-cpu-metric.png` — CPU metric graph and alarm status showing `OK` at capture time.
5. `05-sns-email-alert.png` — delivered AWS alarm email.

**Evidence note:** The supplied screenshots show an alarm in `In alarm`, a metric graph with a CPU spike and a later `OK` state, and the SNS email. A separate EC2 overview screenshot and a dedicated alarm-configuration screenshot were not included in the supplied evidence.

## CPU load command

See [`commands/cpu-stress-test.sh`](commands/cpu-stress-test.sh). This is a reference command for a lab instance only. Run it only on an instance you own or are authorized to test.

## Cleanup

Follow the AWS console cleanup steps in the supplied lab guide:

- Terminate the EC2 lab instance.
- Delete the CloudWatch alarm.
- Delete the SNS topic after confirming it is no longer needed.

Also check for any additional resources you created during the exercise (for example, unused EBS volumes or Elastic IP addresses) and remove them if appropriate. Verify the resources are no longer present to avoid unexpected charges.

## Security and publishing notes

- Do not commit AWS access keys, secret keys, private keys, passwords, or unredacted account information.
- The screenshots in this archive have been redacted for public sharing. Review them once more before posting.
- The README deliberately does not include account IDs, email addresses, instance IDs, IP addresses, or subscription ARNs.
- Never use real credentials in example commands or configuration files.

## Learning outcomes

- Creating and connecting EC2, CloudWatch, and SNS resources.
- Configuring a metric alarm and threshold.
- Generating a controlled CPU workload on Linux.
- Verifying alert delivery end to end.
- Cleaning up cloud resources after a lab.

## Original lab guide

The original step-by-step lab notes supplied with the project are included as `LAB-GUIDE.md`.
