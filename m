Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291730;
	b=V61WqY9Hp3rDghMfuwLLfQjQKoaZZTTFEU8lrGL/2JfFDCMsdROD1hnhSXybPU0f50As
	 NR/ecZFrmFxBWimWKqlYiZjJg8hVgOHSotmIImRfCjv9G8Mx1cKvzJKtdQOejxgO7LmPN
	 N0ZIkWIj+bCuj+FOgdKJJD57Z9s2Xlvtv4z8uwnm7lxLzS5KumsG/hVnjzwIwY+fa99n0
	 8VDSha/WvW6lUZOMofKYdIbbCLW3bzOJKpwXEv8ceyUrQp7d7lxxTLx1m4pOxh8Ce2bqc
	 lbqPzWVBZ+rRa5xwr0do6iz2qx3Zk3Iu+4mLX2VG6JegKe93ygDawGP9Nyt1fafRqCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291730;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=G7+0Cuff1WmUP4r4OI9oenttzEW5EFFVx3LKoQ+G2sY=;
	b=ojmEHAMRA7j/iYHfdkao1Ey72drAeWooFpd4ZeidGS4umAPAkxrm1Dqz9yev1btljXyq
	 smveJ/YDqncubXhqL1EqmM6nt70SB0abqb720RyxK3DMScvdZvcYzsd/vYXxX3ICteEzj
	 YYVqi58V9FF9deUl1ijv0LtBuKHa2YORiaV6I9ot2x1k46hv/p6UWnbjd9IyXufoiiYM7
	 FDj9OG/PfnAH/GXYUjYsV3Uq/ZP0mFaak3GHsjcO/YnF9o1inQFBbYEjQqr/2JhSGoWYn
	 Fq24+dmNMHfINNKky6o/ALZqmg2c4OMX5764WlxhKMmOGBMxaSm9G+dCubw0x7no03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXBsS7qX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6EE606A321
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXBsS7qX
Received: by smtp.kernel.org (Postfix) with ESMTPS id 205C91F000DB
	for <platform-driver-x86@vger.kernel.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291730;
	bh=G7+0Cuff1WmUP4r4OI9oenttzEW5EFFVx3LKoQ+G2sY=;
	h=From:To:Subject:Date;
	b=GXBsS7qXGhZtRMHuhaHo5bG8VE6NLNOgR/XE9/utyothlPCLb9HCzX7Vt5w7oDu6t
	 HCRUYNZrJYUhz4D6u2jCtxsm0SnTtIIjBbrI5uTKFZvehHflu+JycZqNUj7nGbpqz/
	 9W6JntGFMWeLxbnFeIG8dJ9Y3EY0lUjaRRk6rm045CfZVtIJ0sR+ftimfZ7fOdv0OO
	 TSwuIITAm1zm66JHrh5tuaB/9KSPW7uprs9yjKhKlN4ozs7uOHrdS650nA1vZOqXwf
	 tfrwQLNyJmgQPOlv4mjPSVLNkDszHPv3GVRtVV2DjxYzWov9XugGViN15uco1u6E4p
	 zgoTnPTx554Zw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 19EF924006A0; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222486] New: asus-wmi: expose runtime fn_lock sysfs attribute
 (ASUS Zenbook 14 UX3405CA)
Date: Sat, 26 Dec 2026 13:28:49 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: enhancement
X-Bugzilla-Who: for.e.smirnov@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222486-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222486

            Bug ID: 222486
           Summary: asus-wmi: expose runtime fn_lock sysfs attribute (ASUS
                    Zenbook 14 UX3405CA)
           Product: Drivers
           Version: 2.5
          Hardware: Intel
                OS: Linux
            Status: NEW
          Severity: enhancement
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: for.e.smirnov@gmail.com
        Regression: No

### Hardware & Kernel
- Laptop: ASUSTeK COMPUTER INC. ASUS Zenbook 14 UX3405CA_UX3405CA / UX3405CA
- BIOS: UX3405CA.314 (11/20/2025)
- Kernel: 7.4.0-3-cachyos (x86_64, stock upstream asus_wmi / asus_nb_wmi
modules)
- Driver: asus_wmi / asus_nb_wmi (/sys/devices/platform/asus-nb-wmi/)

Relevant dmesg output:
  asus_wmi: Initialization: 0x1
  asus_wmi: BIOS WMI version: 9.4
  asus_wmi: SFUN value: 0x21
  asus-nb-wmi asus-nb-wmi: Detected ATK, not ASUSWMI, use DSTS
  asus-nb-wmi asus-nb-wmi: Using throttle_thermal_policy for platform_profi=
le
support
  input: Asus WMI hotkeys as /devices/platform/asus-nb-wmi/input/input12

### Problem
On this laptop, WMI Fn-Lock control works via `asus_wmi`: setting `options
asus_wmi fnlock_default=3DN` in `/etc/modprobe.d/asus_wmi.conf` successfully
switches the top-row keys (`F1=E2=80=93F12` vs media keys) at boot / module=
 load time.

However, `asus-wmi` currently only exposes `fnlock_default` as a read-only
(`0444`) module parameter:
  /sys/module/asus_wmi/parameters/fnlock_default  (-r--r--r--)

Listing `/sys/devices/platform/asus-nb-wmi/` shows no runtime `fn_lock`
attribute:
  charge_mode
  cpufv
  hwmon/
  input/
  leds/ (asus::kbd_backlight, platform::micmute)
  platform-profile/
  rfkill/
  throttle_thermal_policy

Because `fnlock_locked` is only maintained internally without a sysfs
interface, userspace tools (desktop settings, scripts, `asusctl`) cannot qu=
ery
the current Fn-Lock state or toggle it at runtime without reloading `asus_w=
mi`
or rebooting.

### Proposed Improvement
Expose a `DEVICE_ATTR_RW(fn_lock)` sysfs attribute under
`/sys/devices/platform/asus-nb-wmi/` (gated on devices supporting `fn_lock`)
backed by `asus->fnlock_locked` and the existing `asus_wmi_fnlock_update()`=
 /
`ASUS_WMI_DEVID_FNLOCK` (`0x00100023`) path, similar to `ideapad_laptop`
(`fn_lock` sysfs attribute) and other `platform/x86` drivers.

Happy to test patches or provide `acpidump` / WMI method outputs from this
machine if helpful.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
