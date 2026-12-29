Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526356;
	b=KEkQnkiWG5sKBdmh/WiGyPArsIhHjzonW1gKCmvRirpIkC5HylIYT4z4Wf1gCyhxL0tM
	 ybL6bKhghd/Y+mSbRLDV9JdhSVTB/pRplALZU11qqKJZHBSntLF2ghDC1mbp5bWY091b0
	 dPQV2JPJRg1cNfZKrIJIWIka4y9zdqYlQgr6WMLbo7QAmyBcEegBTI1TOcPs9x+dwa4ru
	 h09QcWrYip1pQHEeRmLYwN9sVU/uiApQB3j4CcVCLuyOIRKwLZc5HrnUU4sG7U9ww3UH8
	 IgBxc3H/lEyF1LgTPmjp5dM3FMCXruOYiZIVdNLSm4ybv6Y2h9+m+GGqT6UHi6XCuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526356;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=VI1GwJWeyXf4YCTexg38pfRGbAbQUkiwGpWpB89NYao=;
	b=aD5RbYSciA45vmC09pEDG62nTMytzTfFC22+NLjbJH4FTpla2XcLK7gb0lg/uTiCIHO8
	 1Bo3DaDsGeKpFZ1NuohxTdrLSlQeJkK1yaxrhlnJz/4TxXbt7DXP8v3sv6GJcaXy4JRxw
	 GCpd5nEZxWjVLtbszlHaKTaTKZY69sRUt82hJm7JAr5thKCL78bUqP/wsmFTQkUj5EuuW
	 O70g3KnBUpVrgWVqwIN80WjdRtHO93W4jSksCTBNBm/45fCEzhD5RJ8SY8Zn6k0i1ta+v
	 Hoht4PHlcil9Uz7MuK3u8jxdKdKCOTAWR6oUxhl7FVffC0Tnu9X4GxQWaCRkEXWK3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I6Es/PVT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A2F606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6Es/PVT
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5E67D1F000DA
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798526356;
	bh=VI1GwJWeyXf4YCTexg38pfRGbAbQUkiwGpWpB89NYao=;
	h=From:To:Subject:Date;
	b=I6Es/PVTjcAPUNTKnsGk6v+Cbalcif7NuSqbiOwQqPKA/t3IhB4R9LDYzAar9b8gl
	 w/WyQUdjmU+OpGARDE5WdhvCcbIfBodg5h5T2fuzqCEr4NQXZVtpxjHLVw670RIG4v
	 HgU1NMJzNjw8jCMTb/VfMvreN3Pol9+phIX7dmMB4W33mSV9+NuorgnBN3vwTMp1JP
	 iDqx2k6HHr0R1UQavbnzNwmXUVYgX1ErA83Eh/uSMecP5QCmnH6giZxMvfuKKYhdAc
	 PYS9kkNeFwWQh4TSSIW7UmycKKTU7P9zLQBQdwRjVLXTzWlWrKX7e9+q/NgL4nG6cG
	 FhJRxd4Y3LxNA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 5551024006A0; Tue, 29 Dec 2026 06:39:16 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222498] New: amd_pmc: hard hang entering s2idle on ThinkPad
 P14s Gen 6 AMD (21QL / Ryzen AI 7 PRO 350)
Date: Tue, 29 Dec 2026 06:39:16 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: cryptoquick@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222498-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222498

            Bug ID: 222498
           Summary: amd_pmc: hard hang entering s2idle on ThinkPad P14s
                    Gen 6 AMD (21QL / Ryzen AI 7 PRO 350)
           Product: Drivers
           Version: 2.5
          Hardware: AMD
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: cryptoquick@gmail.com
        Regression: No

Hard hang entering s2idle on a Lenovo ThinkPad P14s Gen 6 AMD (21QLCTO1WW,
Ryzen AI 7 PRO 350), matching the exact signature and A/B/A amd_pmc
reproduction reported on the 21RV (Ryzen AI 9 HX PRO 370) SKU in Ubuntu
Launchpad #2167115:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2167115

System:
- Model: Lenovo ThinkPad P14s Gen 6 AMD (21QLCTO1WW)
- CPU: AMD Ryzen AI 7 PRO 350 w/ Radeon 860M (family 26, model 96, stepping=
 0)
- BIOS / EC: R2XET43W (1.23), 2026-10-01 / EC 1.13
- Distro / Kernel: Garuda Linux (Arch), 7.3.11-zen1-2-zen
(linux-firmware-amdgpu / amd-ucode 20261224-1)
- Desktop: GNOME Shell 51.2 / Mutter 51.2 (Wayland)
- Sleep: /sys/power/mem_sleep =3D [s2idle], /sys/power/state =3D freeze mem=
 disk
- Driver / SMU: amd_pmc bound to AMDI000A:00 (smu_fw_version 101.28.0,
smu_program 11)
- Kernel lockdown: [none]

Symptom:
On an idle battery suspend triggered by gsd-power, the display froze at the=
 GDM
lock screen and required a hard power-off. Nothing was flushed to the journ=
al
after PM: suspend entry (s2idle) / Filesystems sync, and systemd-journald
reported unclean journal shutdown on the next boot:

    systemd-sleep: Successfully froze unit 'user.slice'.
    systemd-sleep: Performing sleep operation 'suspend'...
    kernel: PM: suspend entry (s2idle)
    kernel: Filesystems sync: 0.045 seconds

/sys/kernel/debug/amd_pmc/ (captured on a fresh boot before any suspend
attempt):

    smu_fw_version: 101.28.0
    smu_program: 11

    =3D=3D=3D amd_pmc_idlemask =3D=3D=3D
    SMU idlemask : 0xffce1a5d

    =3D=3D=3D s0ix_stats =3D=3D=3D
    S0ix Entry Time: 0
    S0ix Exit Time: 0
    Residency Time: 0

    =3D=3D=3D smu_fw_info =3D=3D=3D
    Table Version: 0
    Hint Count: 0
    Last S0i3 Status: Unknown/Fail
    Time (in us) to S0i3: 0
    Time (in us) in S0i3: 0
    Time (in us) to resume from S0i3: 0
    Active time (in us): DISPLAY=3D0, VDD=3D0, VCN=3D0, USB3_0=3D0, USB3_1=
=3D0, USB3_3=3D0,
USB3_4=3D0, USB4_0=3D0, USB4_1=3D0, MPM=3D0, JPEG=3D0, IPU=3D0, UMSCH=3D0, =
VPE=3D0

Workaround:
Blacklisting amd_pmc (/etc/modprobe.d/blacklist-amd-pmc.conf). Happy to att=
ach
acpidump, dmesg, or test patches/quirks.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
