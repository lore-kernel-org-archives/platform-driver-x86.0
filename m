Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494390;
	b=fuyJIf/hLbR6d3sMQGvI4pzbKZtswRGTZ8JRj7S1TTK1NBw87BxJ7tWYM80FNotAXHA5
	 YFHSFvzS0pWFulna95F5SVZ3dxbAsIywTPgDN4qhoCheyXcTgpF0lPHw8/Umn6Vcd3+0v
	 OYC5DLXoCdnAiBfM9EuT2fgWsO6EzV1XNHIPbPIf7tszi9H86VDlgXbAvmJdVqEPeOEyF
	 xAIrHp94bnJkDaTDX5cSl1GlRQT0hu4y6U387mvdwDq8dgjB4gX5ganolg6ZRDkiJ1Uix
	 xCiEmuXfz+fmuCUl7LSM+jurdQxn8fJVX74hWMzeYtAD9zr00D7Vw/WUxEx2S+gdfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494390;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=1HRU/8u+a2uCO5nQc0DsA5SoKPd2eSe2oWq7AYPMqkM=;
	b=QPi/n9QIp3yrq10Obm26zv7OS8FzrdIjTWq7zCsFaL7zz9rIBlbKXXpcYoVWC47EJiVu
	 NK+B7z95oh9RcMEXZjc2vV4fzMCkX76TH2oJ+XhoAdx/TF++GvEVfHNjcyHZqSzaSKmhU
	 KHMpMR21mg/i8uJKJX1Mr1wmDmKKc44/Ufa+YuzFK9SCmH2OILyTSRJNOEwBgqYgqe0ji
	 l7VNJq+jwKgcvypA/ejX9ypi3PLGWvBC+iJN1aP6l45Y3IW5Fag/nyM5S1lpBbEtS57Wc
	 ntug+IzUj9EHpZxjJYizYr5ALNjjeEY3Bwuef20TmbhYAVUUO19VbTwFCuctSrvzaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmT3RYmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08508606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 18:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmT3RYmr
Received: by smtp.kernel.org (Postfix) with ESMTPS id D78DC1F00936
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 18:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494389;
	bh=1HRU/8u+a2uCO5nQc0DsA5SoKPd2eSe2oWq7AYPMqkM=;
	h=From:To:Subject:Date;
	b=DmT3RYmrgQeYZzQhPEWIE9b1DQhgDWOeY7gM0spGo/m9fxDKTjw7NdVXfJ4mv+fov
	 t2JK0gczXWskGfIWqNDmCjSOIV9zKl/y6hhKAV8JdNcicZuJ4zv5e7N2SZU7sAQ20s
	 h9Iq5iqtkqzKdQLRsGH4tbcHkCxqzP08DaS12TOw92JTbtCRL98TCEjOs3cSCNa8nj
	 86MA41Z8rySfvkXV/3Gp2GyIgtG8BHCT34FYMldHttOLhwwPwChV6RCHPj6d/4G4hS
	 0q1ohIEiUimFp8p8FMk5B4DukLnokcv4sZq0Xjuma7ioRWuQ7wbVWIJZ72Y/y82TMd
	 euqLODvvt/SBQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id CBE3C240040E; Sat,  5 Dec 2026 18:13:09 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222390] New: asus-wmi resets BIOS fan mode on ASUS NUC 14
 Essential (NUC14MNK)
Date: Sat, 05 Dec 2026 18:13:09 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: web@alan.build
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222390-215701@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222390

            Bug ID: 222390
           Summary: asus-wmi resets BIOS fan mode on ASUS NUC 14 Essential
                    (NUC14MNK)
           Product: Drivers
           Version: 2.5
          Hardware: Intel
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: web@alan.build
        Regression: No

Created attachment 311679
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311679&action=3Dedit
dmesg, 7.3.7, ASUS drivers loaded

Hardware
  ASUS NUC 14 Essential, Intel N150.
  DMI: ASUSTeK COMPUTER INC. NUC14MNK-B2/NUC14MNB2
  BIOS MNTWLCPX.0032.2026.1013.2056 (10/13/2026)
  The ACPI tables carry the OEM table ID "NUC15MNB".

Software
  NixOS 26.11, distribution kernels, x86_64.
  Tested on 7.3.7 (latest stable on 5 Dec 2026), 6.18.64 and 6.18.66.
  /proc/version on the 7.3.7 boot:
    Linux version 7.3.7 (nixbld@localhost) (gcc (GCC) 16.2.0, GNU ld
    (GNU Binutils) 2.46) #1-NixOS SMP PREEMPT_DYNAMIC
  Taint: 8192 (unsigned module), with the ASUS modules loaded and
  with them blocked. dmesg: "autofs4: module verification failed:
  signature and/or required key missing".
  No fan or thermal daemon is installed (no thermald,
  power-profiles-daemon, tuned, TLP or fancontrol).
  Not tested: mainline 7.4-rc. I can test it if that helps.

Problem
  The BIOS offers fan modes (Standard, Performance, Whisper, Custom,
  Fixed). When the ASUS platform drivers are loaded, the fan mode
  chosen in the BIOS has no effect under Linux. The fan follows a
  slow curve (1,200 RPM at idle, at most 2,900 RPM in the default
  profile), and on the next visit the BIOS setup shows "Standard"
  again.
  With the modules blocked, the BIOS fan mode stays in effect and
  the machine runs cooler at the same power: on 7.3.7, same evening,
  idle 47 C instead of 51 C, all-core plateau 74 C instead of 81 C.

  Modules blocked:
    6.18.x: module_blacklist=3Dasus_wmi,asus_nb_wmi
    7.3.7:  module_blacklist=3Dasus_wmi,asus_nb_wmi,asus_armoury
  Not tested: 7.3.7 with only some of the three blocked.

Steps to reproduce
  1. In the BIOS setup, set Fan Mode to Fixed, duty 100 %. Save and
     re-enter the setup: it reads about 4,100 RPM.
  2. Boot Linux normally. Read fan1_input of the "asus" hwmon device.
  3. Reboot into the BIOS setup: Fan Mode shows "Standard".
  4. Set the fan mode again, boot with the module_blacklist parameter
     above and compare the CPU temperatures.

Measurements
  Same settings in all runs: PL1 8 W, PL2 25 W, case closed.
  Load: stress-ng cpu on all 4 cores for 15 min, one thread for
  5 min, then ten bursts of 30 s, then 5 min cool-down. Temperature
  is the coretemp package reading. Room temperature was not measured.

  1. 7.3.7, same evening (5 Dec), same BIOS Custom curve
     (curve: 40 % duty up to 45 C, then +2 % per degree, so 100 %
     from 75 C)

     a. Drivers loaded, 19:45
        Fan 1,200 RPM at idle, 2,500 RPM at the plateau, highest
        2,900.
        Idle 51 C, all-core plateau 81 C, one-thread plateau 83 C,
        burst peaks 93-98 C, end of the final cool-down 52 C.
        On the next visit the BIOS setup showed "Standard",
        2,385 RPM at 77 C. The BIOS had been set to Custom on 4 Dec
        and was only booted with the modules blocked until this run.

     b. Modules blocked, 22:15, after setting Custom again
        Idle 47 C, all-core plateau 74 C, one-thread plateau 76 C,
        burst peaks 88-91 C, end of the final cool-down 47 C.
        No asus hwmon device, no /sys/class/firmware-attributes, no
        platform_profile, so no fan reading under Linux.
        The BIOS setup was checked right before this boot, after one
        earlier boot with the modules blocked: still Custom,
        3,750 RPM at 70 C. It was not checked again after the run.

     In both runs the sustained package power was 8.0 W and idle
     power about 2.2 W (2.15 W and 2.17 W). stress-ng cpu, all
     cores: 3,719 bogo ops/s in a, 3,795 in b.
     The idle step of a ran within 10 minutes of boot, that of b
     18 minutes after boot. The final cool-down values (52 C and
     47 C) are not affected by that.

  2. 6.18.66, modules blocked, same BIOS Custom curve (4 Dec)
     Idle 46 C, plateau 72 C, burst peaks 84-89 C.
     The BIOS setup read 3,698 RPM at 68 C with this curve.

  3. 6.18.64, BIOS Fixed 100 % (3 Dec), three boots in a row:
     a. Drivers loaded: fan 1,200 RPM at idle, 2,500 at the plateau,
        highest 2,900. Idle 52 C, plateau 81 C, burst peaks 94-98 C.
     b. Modules blocked, 5 hours later: idle 43 C, plateau 72-73 C,
        burst peaks 84-88 C. Afterwards the BIOS still showed Fixed,
        100 %, 4,083 RPM.
     c. Drivers loaded again, 30 minutes later, idle only: fan
        2,300 RPM 25 s after boot, 1,200 RPM within a minute. Idle
        49 C. On the next visit the BIOS setup showed "Standard".

  With PL1 =3D 14 W, drivers loaded and BIOS Fixed 100 % (6.18.64), an
  all-core load reached 100 C after 33 s with the fan at 2,900 RPM.

Driver messages on 7.3.7, drivers loaded (full dmesg attached)
  asus_armoury: No matching power limits found for this system
  asus_wmi: Initialization: 0x1
  asus_wmi: SFUN value: 0x21
  asus-nb-wmi asus-nb-wmi: Detected ATK, not ASUSWMI, use DSTS
  asus-nb-wmi asus-nb-wmi: Using throttle_thermal_policy for
    platform_profile support
  asus_wmi: fan_curve_get_factory_default (0x00110024) failed: -19
  asus_wmi: fan_curve_get_factory_default (0x00110025) failed: -19
  asus_wmi: fan_curve_get_factory_default (0x00110032) failed: -19

Other observations with the drivers loaded
  On 7.3.7:
  - The asus hwmon device has fan1_input, fan1_label (cpu_fan) and
    pwm1_enable (reads 2). There is no pwm1 file.
  - /sys/class/firmware-attributes/asus-armoury has one attribute,
    pending_reboot.
  - platform_profile is balanced; choices quiet, balanced,
    performance.
  On 6.18.64:
  - Writes to platform_profile are accepted. Highest fan speed under
    load: quiet 2,600 RPM, balanced 2,900 RPM, performance 3,500 RPM.
    Idle is 1,200 RPM in all three. None reaches the 4,100 RPM
    available from the BIOS.
  - Writing 0 or 2 to pwm1_enable as root fails with "No such
    device".

From reading the source (not verified by testing)
  drivers/platform/x86/asus-wmi.c in v6.18, v7.3 and master makes two
  fan-related writes during probe:
  - platform_profile_setup() calls
    throttle_thermal_policy_set_default(). The "Using
    throttle_thermal_policy" message is printed only after that write
    returned without error, so it ran on this machine.
  - asus_wmi_fan_init() calls asus_fan_set_auto() and ignores the
    result.
  I have not determined which of the two, if either, replaces the
  BIOS fan mode. I found no handling for NUC boards in the file.

Expected
  The fan mode set in the BIOS stays in effect, or the driver offers
  a way not to override it on this machine.

Attached: dmesg of the 7.3.7 boot with the drivers loaded (hostname,
MAC address, filesystem UUID and store path hashes replaced by XXX)
and the kernel config.
I can provide an acpidump and test patches.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
