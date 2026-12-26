Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288346;
	b=vgLO4KX3IxHHa4z52oNt3Drhhr2lUkMcwmN3Hl8J1GwEN2ScD8yYUOEtUaWZNDBu8dQ2
	 V2KFQIRKTiUrMLmNqoYNSJB+UKYvOE0OeyTRufBj1vQhP6jZi/PtK5lVrPKCnU9sp5PYK
	 gyt+omBgq8Q1NrqMEWiESPlKI3kQ+RJ8WBfdoae/k6RIrMyvp6IwTk+7XvTkylbmCbKvt
	 BN1LC8X1zpM7i/Q+ltgzpbQqSLzn03JJhhExj3gKYCfuukmgTUD/oNJvaxbz+7TRymYK6
	 sgqLB4kTKPXjHWTMqIlURWZfQrJi3cP1x59gwowxnzeddcqDa0SkY/3d3Fm3XnRAxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288346;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=nrGVQfIwXtAqj4P273jjYuMQeVcj8NTfbSPcIMYOHfE=;
	b=DA33ZkIJsYIjBQg+th/zj0r0OAiZmODDV5uWhgiCUf7hvIql1BZemDJIGiEvKAEFCeY+
	 PXaz1ZUCFtZmZ5gBHVwrjRXwg15KRfNvrz++KMFdYdx4zRW/ncx3b9Wcq65R02g+YwHa0
	 VH8nLoBmMJ0DcsglILw9UmnAUjoqDRPBt4yEOND6ZAQSphHyq1WA4QLut8JJO8TjcGINM
	 oJuWrIvWNCWts+hGSlrF4qS78mjRF445jYBXgmqsYBToZ2ovi4nFVvQtXWqPchPbBhMgE
	 YEnQq7ANUkE6AZV8KNf4y9fhy1Iy53qYYG6UlCmKKeXCfEAk9L1oDmtWirc5RsbuClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD8WPCDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AB4606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 12:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WD8WPCDz
Received: by smtp.kernel.org (Postfix) with ESMTPS id 58D1A1F000DB
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 12:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798288346;
	bh=nrGVQfIwXtAqj4P273jjYuMQeVcj8NTfbSPcIMYOHfE=;
	h=From:To:Subject:Date;
	b=WD8WPCDzr5Om7H/8uamQp4Oa4VU6e29U2xctfRtpYP0wokcO1QdGfY+f5XYv6cUwz
	 E5k4jKiGhmwLjCEwJ2C909d9cpHOVRphL2zJJb9g95U7KDPrsBvTilpLx5AuTOyWF8
	 zCrAmXuXNjHO467fPSf7a7Sm+2RBV4sLQPRs2QSxDY+m1v2Kw/nT7fYKD2hBDhKiDx
	 yh70OKi8vHipX8Eoo2NImeabeyhMH2SDl9pA+Whasx5HykXI4wz3sU+yqkr2AUCuTR
	 i9RgTVUTQs6GikMVmRxQq4aZRKjYt6wxoC5zsfjBDbPNR7lkavNmtVZvg7u7VAiyeK
	 qig5bBXWfLJqg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 5393A240069F; Sat, 26 Dec 2026 12:32:26 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222485] New: [BUG] platform/x86: bitland-mifs-wmi: suspend
 fails with -EIO (-5) on Redmi Book Pro 15 2022 (TIMI TM2113)
Date: Sat, 26 Dec 2026 12:32:26 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: lukasz.kulisz@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222485-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222485

            Bug ID: 222485
           Summary: [BUG] platform/x86: bitland-mifs-wmi: suspend fails
                    with -EIO (-5) on Redmi Book Pro 15 2022 (TIMI TM2113)
           Product: Drivers
           Version: 2.5
          Hardware: IA-64
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: lukasz.kulisz@gmail.com
        Regression: No

Hi,

After upgrading from Linux 7.3.9 to 7.4.0 (CachyOS 7.4.0-3-cachyos),
system suspend (s2idle) completely fails on my Redmi Book Pro 15 2022
(TIMI TM2113) because bitland_mifs_wmi_suspend() returns -5 (-EIO).

Because KDE PowerDevil retries suspend every ~11 seconds while the lid
is closed, this puts the laptop into an infinite suspend/abort loop and
heavily drains the battery.

Hardware & System Info

Kernel: Linux 7.4.0-3-cachyos (x86_64) =E2=80=94 regression compared to 7.3=
.9
  (where bitland-mifs-wmi was not present / not bound)
CPU: AMD Ryzen 7 6800H with Radeon Graphics

DMI:
  sys_vendor:      TIMI
  product_name:    Redmi Book Pro 15 2022
  product_family:  Mi Laptop
  product_sku:     TM2113-39463
  board_vendor:    TIMI
  board_name:      TM2113
  board_version:   V24H2
  bios_vendor:     TIMI
  bios_version:    RMARB5B0P1010
  bios_date:       06/28/2023
  bios_release:    1.16

# WMI Devices Present

  05901221-D566-11D1-B2F0-00A0C9062910-5  drv=3Dwmi-bmof     oid=3DAB  coun=
t=3D1
  05901221-D566-11D1-B2F0-00A0C9062910-7  drv=3Dwmi-bmof     oid=3DBA  coun=
t=3D1
  1DCEAF0A-4D63-44BB-BD0C-0D6281BFDDC5-2  drv=3Dnone         notify=3D22 co=
unt=3D1
  3F9E3C26-B077-4F86-91F5-37FF64D8C7ED-3  drv=3Dnone         notify=3D23 co=
unt=3D1
  46C93E13-EE9B-4262-8488-563BCA757FEF-0  drv=3Dredmi-wmi    notify=3D20 co=
unt=3D1
  ABBC0F6A-8EA1-11D1-00A0-C90629100000-6  drv=3Dnone         oid=3DAA  coun=
t=3D1
  B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B-4  drv=3Dbitland-mifs-wmi oid=3DAA c=
ount=3D1
  FA78E245-2C0F-4CA1-91CF-15F34E474850-1  drv=3Dnone         notify=3D21 co=
unt=3D1

(Note: 46C93E13-EE9B-4262-8488-563BCA757FEF-0 is bound by redmi-wmi;
bitland-mifs-wmi binds to B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B-4.)

Symptoms & Kernel Logs

1. Reading the registered platform_profile fails with -EIO:

   $ cat /sys/class/platform-profile/platform-profile-0/name
   bitland-mifs-wmi
   $ cat /sys/class/platform-profile/platform-profile-0/profile
   cat: /sys/class/platform-profile/platform-profile-0/profile: Input/output
error

   Kernel logs:
   platform_profile: Failed to get profile for handler bitland-mifs-wmi

2. Keyboard backlight LED calls also fail with -5 (-EIO):

   leds bitland-mifs-wmi::kbd_backlight: Setting an LED's brightness failed
(-5)

3. Every suspend attempt immediately aborts in bitland_mifs_wmi_suspend():

   PM: suspend entry (s2idle)
   Filesystems sync: 0.005 seconds
   Freezing user space processes
   Freezing user space processes completed (elapsed 0.003 seconds)
   OOM killer disabled.
   Freezing remaining freezable tasks
   Freezing remaining freezable tasks completed (elapsed 0.000 seconds)
   printk: Suspending console(s) (use no_console_suspend to debug)
   leds bitland-mifs-wmi::kbd_backlight: Setting an LED's brightness failed
(-5)
   bitland-mifs-wmi B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B-4: PM:
dpm_run_callback(): bitland_mifs_wmi_suspend [bitland_mifs_wmi] returns -5
   bitland-mifs-wmi B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B-4: PM: failed to
suspend: error -5
   PM: Some devices failed to suspend, or early wake event detected
   leds bitland-mifs-wmi::kbd_backlight: Setting an LED's brightness failed
(-5)
   PM: suspend exit

   systemd-sleep: Failed to put system to sleep. System resumed again:
Input/output error

Workaround Verification

Unloading the module (`modprobe -r bitland_mifs_wmi`) immediately fixes
suspend =E2=80=94 s2idle enters and resumes cleanly (verified with a 6-minu=
te
suspend/resume cycle with no PM errors).

I am happy to provide an acpidump / BMOF dump or test patches if helpful.

Best regards,
=C5=81ukasz Kulisz

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
