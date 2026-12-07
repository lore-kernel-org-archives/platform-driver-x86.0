Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650710;
	b=F4/F/N/Jm5yoDP4o9u/Po8DLQbdlpj6IuUMCK0bquv1ola3quTy5oUbz0mmbuCBN6arY
	 UeGxQ5N8r10qkKqOh+3psho+jW9gvR3m/Xnj/ImCeNlNPyoxZp00FNyn7U5+QzqN1z0Dk
	 XqW+939EIZRBDU/vE/7pP4rublZDSkKqOVKvS3eRJwObKL3VV7vwRDF12zm10sIH84LQJ
	 HBNB3j4MlJGkti+16Y3cSsXcq7zdwpjLRFxS0ntS5uJJK/9lJ6OlbQSD10hyb3uS46X5B
	 9ZiWCHh7BLzAv6VuhqZKEUqYoiOM7nUP0a1LamILpz5NHtoK7rus9rxtzo0s8eyBH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650710;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=bT59ujce/qbgPA21HsDJm6KcqtCue1y4cXdGjH6qqk8=;
	b=hnmN441xT+mgINMWshDT3KHqTjUtoj3HjiLkMYGo/iUZY3Q+krTIh8+LpSIk7+EzEQXh
	 qo5D+sH3pXWpvX+aE2xU5tjJcIRzbK9mdFCpeNqfR2C8eQHl7v0T5ZGIywNgeOWKon+Nd
	 Z5IdnLLg0FVb9IsqmZxPlWv7AmzFch7/4KWagi+77kspHSjlURW0oVsIABFWe73CMQxxQ
	 uC8ZmqLLjhwsc9J7Y6jMbJ8P6brjUvOKe2APFG+YhoE6wK7l8wl4Fx3qGptRyyBcBRrUB
	 k+5O2XkZyj8KdAK5kXs06cQ/c9KCDOZgifSrb0Zies3ddz6vw3i5lxw/pMTKQBFwvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAtX9GuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCBC606A695
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAtX9GuQ
Received: by smtp.kernel.org (Postfix) with ESMTPS id 6609E1F00A20
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650710;
	bh=bT59ujce/qbgPA21HsDJm6KcqtCue1y4cXdGjH6qqk8=;
	h=From:To:Subject:Date;
	b=SAtX9GuQZSFhAPGkilCyh7AABZTnD1eo/jQHIxje6893ia7OoJbkFstxAtkKwVvcv
	 UfPsrZtbyNflLhS7btAYIxVdcC5+lKxEwLCa7zSChy++l8hV79+FhB0B7+eQszhK9J
	 Wu03d/MdEvryZGYU4+hPxpE96zIitXWYU1sVvY6OoaUxz/hkt7AzEbrO2bh+ICkEwF
	 Z5LPOb7V0Dk0knPK2jkPN2tKOkm4bMixX+0eDtiZc98uYJkRtIq+VK+YthpdkcUB1t
	 1p2VXbsYEsVtO63o351rjTqZKgf4F25qz8JTod2oPt09PwDZTUQ15zd86HwT3qfhI3
	 peD78CxCckNXQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 62311240040C; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222398] New: platform/x86: hp-wmi: query 0x4c error 0x6,
 missing platform_profile, CPU capped at ~7.5W PL1 on HP 470 G7 (board 865B)
Date: Mon, 07 Dec 2026 13:38:30 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: tracery.crest-32@icloud.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version
 cf_kernel_version rep_platform op_sys bug_status bug_severity priority
 component assigned_to reporter cf_regression
Message-ID: <bug-222398-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222398

            Bug ID: 222398
           Summary: platform/x86: hp-wmi: query 0x4c error 0x6, missing
                    platform_profile, CPU capped at ~7.5W PL1 on HP 470 G7
                    (board 865B)
           Product: Drivers
           Version: 2.5
    Kernel Version: 6.18.66
          Hardware: Intel
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: tracery.crest-32@icloud.com
        Regression: No

On an HP 470 G7 Notebook PC (board 865B, Intel Core i7-10510U), hp-wmi fail=
s to
query the thermal policy during boot, no /sys/firmware/acpi/platform_profile
interface is exposed, and sustained CPU power is capped at ~7.5-8.0 W (~1.60
GHz all-core) at ~51-52 C on AC power. Under Windows on the same machine, f=
ans
spin up and the CPU runs at full TDP under sustained load.

System info:
- Kernel: Linux 6.18.66 #1-NixOS SMP PREEMPT_DYNAMIC x86_64
- Vendor / Model: HP / HP 470 G7 Notebook PC (SKU: 8VU24EA#ACB)
- Board: 865B
- BIOS: F.78 (03/24/2026, latest available from HP; "Fan Always On" enabled)

Relevant dmesg errors:
[   20.094880] hp_wmi: query 0x4c returned error 0x6
[   20.118987] ACPI Error: Aborting method \_SB.WMID.WQBD due to previous e=
rror
(AE_AML_OPERAND_VALUE) (20250807/psparse-543)
[   20.144071] ACPI Error: Aborting method \_SB.WMID.WQBC due to previous e=
rror
(AE_AML_OPERAND_VALUE) (20250807/psparse-543)
[   20.147543] ACPI Error: Aborting method \_SB.WMID.WQBE due to previous e=
rror
(AE_AML_OPERAND_VALUE) (20250807/psparse-543)
[   20.353436] hp_bioscfg: Returned error 0x4, "Invalid command type"

Observed power/thermal behavior on AC power under sustained multi-core load:
- Brief initial boost (~15-20s), then sustained package power drops to 7.2-=
8.0
W (all 8 threads locked at 1.60 GHz) with CPU package temperature at 50-52 =
C.
- /sys/firmware/acpi/platform_profile does not exist.
- Raising RAPL PL1 limits via sysfs on intel-rapl:0 (22W), intel-rapl-mmio:0
(22W), and intel-rapl:1/psys (35W) has no effect.
- MSR 0x64f (IA32_PACKAGE_THERM_STATUS / Perf Limit Reasons) reads
0x000000003c000400 under load (bit 10 PkgPwrL1 active; no thermal/PROCHOT
throttling; core_throttle_count =3D 0).
- Running thermald --adaptive reads PPCC limits (TCPU.D0 Limit:0 max:15000
min:7500 mW), logs "Unable to find a zone for SEN1"
(\_SB_.PCI0.LPCB.H_EC.SEN1), and does not lift the ~7.8 W cap.

acpidump output is attached. Happy to test patches or provide additional de=
bug
logs.

Dene Ellis

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
