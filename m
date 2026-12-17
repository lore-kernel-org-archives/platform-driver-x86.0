Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539180;
	b=xD3iq0xtfJFtL6h4npUdr3dQxEhX+urgRDuAdY3sSsAw52OtoXap7v2rJQyI6w6y0Ya3
	 p3rzpjMsoMgNjVII+9qbLU93JCEL/Bmq5l6gWP36YnHeT05erdcSGSC/EkJF+k8iaI40c
	 cr+nXYRIn1kivtZC48CtzY9M1aq4pqV6eIUHnpebq9GcA1GURh7FIyb+0I9PLNydxL1ph
	 vUFWESjuOsBwnnt+iZV4aLxSAcBOhoG8X3PKpcEhOm+cXLAHHTNNqTBKgGPglIEWWY2bS
	 HNk/Px+xMBV/DS4wAq2eofEUPo2RooCXgtyfBJHpclmU23T3teRXMBRmy6fP0N0IlBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539180;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=6mEhgFgwZOAMkCyiKkf8CfCGUxowhy69QjcZxaoYj8k=;
	b=RyLU3IROTZjKmiph5xPQGpphts4DFiW8Q05zf5iu5usJ9IiuZJj6QUpZg/vrkDOkwpKZ
	 Wbkr+wrSlK1/y6L2K+pCMvg4EzYeoFm9aKb4aZ/Oj5gzQr808K61tn4exuFiLuXdMSQl9
	 ZF3ANmcuSUaWM2/sMlrgjqNLcRCxZ4UmPHpJ3uFTWMwyTRLLFuIOyWVaRzTjbyVKix9GS
	 p7vKbWSZVqfyi3npP5AfUzL9/2Uo4Z8GRKT9C7Y7p3fZ0EwY01TwdQY4DkUQkfSqHWz5F
	 l2cMRwgOagQzrVrrnEDzBNwPuY0wwUAmkqXoKdFqZ1W5WcAzzhkU8A8YDptCMvFtExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jiU/OjC8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD3B606A31D
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 20:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiU/OjC8
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5DE3F1F000D9
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 20:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539180;
	bh=6mEhgFgwZOAMkCyiKkf8CfCGUxowhy69QjcZxaoYj8k=;
	h=From:To:Subject:Date;
	b=jiU/OjC8Vw6US1iVykGbuGTyLMowjgZDXhZCO/ulIzIsx5EAp0MXdNvNo3Er96M+m
	 bjRm7bhbeYsC9Ls4JdIxUWlaPYP4maQS4mZoPObx2yAnYsjQi51udKwKFCxpvZAigr
	 KK2b7uDZa+GNMx3j2GRWmmpsgWx5M8P01lraCt0auUk9t7vUNg2Ia1LgbsDfX99FvV
	 80G1W9XDkCI9y/ezDe9mRhFezxSsz9wZvw/0ZslZopLCZ9jBHQEKy4fzdsCU3jDj79
	 r9tdrUIGSL4n//5Maopx+cqHJ24G1y3QF7puP5eJIOw1HV0yaZpw/9aTGqNK+11sij
	 r/VjR1FKhJ3yg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 4C144240069E; Thu, 17 Dec 2026 20:26:20 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222444] New: 2015 Macbook Pro can't change backlight brightness
Date: Thu, 17 Dec 2026 20:26:19 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: lee.crabtree+kernel@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression
Message-ID: <bug-222444-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222444

            Bug ID: 222444
           Summary: 2015 Macbook Pro can't change backlight brightness
           Product: Drivers
           Version: 2.5
          Hardware: Intel
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: lee.crabtree+kernel@gmail.com
        Regression: No

I'm using Debian 13 on a 2015 Macbook Pro Retina (MacbookPro11,5), and after
kernel 6.18, the backlight brightness doesn't change when using the brightn=
ess
keys (they work in 6.18, but that kernel has wake after sleep problems). I'=
ve
tried every 7.x kernel in debian trixie-backports, and they all fail to cha=
nge
brightness. One thing that's odd is that if I start the 6.18 kernel, set the
brightness low, then reboot to a newer kernel, the backlight keeps the
brightness I set until waking up from sleep, at which point it goes to 100%.
Other function keys (like volume) work just fine.

The laptop has an AMD GPU, using `amdpgu.dc=3D1` in the GRUB parameters, and
`gmux` 4.0.20. Writing to `/sys/class/backlight/gmux_backlight/brightness`
makes no difference.

I used Claude to help me diagnose this, as I'm not this kind of programmer.=
 If
there's information that I need to add, please let me know. This is my first
bug report, so I wouldn't be surprised if I've missed something.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
