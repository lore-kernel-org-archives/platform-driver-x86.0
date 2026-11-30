Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041612;
	b=trFjjFnDYSaMsRFCrRZITxS4YR/dhUbGHs4grhI1sIT+vKArYreF3kXCpY8pwqKRcjSN
	 fva1/+lEBDOA0WwUcqGXe7FLm4cOadQDCIvGh+QQYK9Z1VW7ApOSNLK0bJXxnH+iJrpV7
	 ochQJvFaWdhz9B3H9HK2hZYimTXel/gw++mJVSfv07PdAuAUec+W8ZRz1Wzd5rG0o/t7E
	 +sPhUjNQh8fk5t1BUBy0HLQGN99bmB9c9Cc/0zBpxlWUhsf7vmJXgA0t4TBCRhNZRKbcv
	 GgB5zliiiuEhQ8rH4QvjfzOjxfVBZeKJ5REGcL7av56y0JQRUxbmNQoNjq4XnVqooTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041612;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=WzGcDvQX1WoYZsfBwzIEmwyL8hBBKJ6Ln9RHnetsH6o=;
	b=CjRBO6OCUgVP+qs/Fd++vCR4YFMyI7SP9B8PQ2+e4o9gnOq/mDwnCkrJnaHJwkYmg3Qw
	 AmcbhGQ0IV9PMh8a9Zw/qITlrlgdIuyHv6RJdLrIvrZcDjKBJJz+TSkeE8ieZDkhwbSCC
	 Sn3Rx724lebEMJcxX+Xs/WTRRDVS0JYCpw5qdNpKT9cIPrPWRyewVo2GOnFa7MvG/ymKe
	 i0ka4EZSECZrWcOzxESiIIYSPVfhci9qxK9jY3JgTHGlI8Rj+F5523QnBvC103ISoT6rW
	 fkpDRU5z6MSVFicrAjcfEFEHy4UulhBIg86VLxy27WFhSI5mMS2Z795t+nQt1vDn8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhKbYUXA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962C606A333
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 12:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhKbYUXA
Received: by smtp.kernel.org (Postfix) with ESMTPS id 808B51F0089B
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 12:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041611;
	bh=WzGcDvQX1WoYZsfBwzIEmwyL8hBBKJ6Ln9RHnetsH6o=;
	h=From:To:Subject:Date;
	b=nhKbYUXAs+9eGFmihQ4WQPD0dTb3uZDjUNSI5XzqWHRlxcjjeks3e1UYrp33RpohN
	 YFFWxzi56sga5wzdQkLCr8N+Ua5sA5tQt1nW2NyGKTnD8JAkXqXxPnKfBSEq8x4IbT
	 Ns8B1vKim3R1GS6/6MH7iLj+zeZsverTnsC8IikF1iVuYTUZDOjQ5MG1OCU6puu7BC
	 grVNgbO/lJ5zsgZTqPqmF20kF7xE1dUDgaaoBI7ur4DXV5RiHMVkqWfc9FvUAAt0Qy
	 NG9IuuaOWYyAml2PbZWs3JvqpAxR2pvmq9X3tsYJkr1pdgoUBlWnde3tXeCuI/cYKl
	 NOQQ3JDXnBEsQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 709FE240041C; Mon, 30 Nov 2026 12:26:51 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222351] New: hp-wmi: no platform profile on HyperX OMEN
 15-ga0xxx (board 8EDD)
Date: Mon, 30 Nov 2026 12:26:50 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: shashwatdeep@protonmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222351-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222351

            Bug ID: 222351
           Summary: hp-wmi: no platform profile on HyperX OMEN 15-ga0xxx
                    (board 8EDD)
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Platform_x86
          Assignee: drivers_platform_x86@kernel-bugs.osdl.org
          Reporter: shashwatdeep@protonmail.com
        Regression: No

Created attachment 311634
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311634&action=3Dedit
ACPI Dump

Hardware: HyperX OMEN Gaming Laptop 15-ga0xxx (product D36DFPA)
DMI board name: 8EDD, BIOS F.09
CPU: Intel Core i7-14650HX
GPU: NVIDIA GeForce RTX 5060 Laptop GPU, driver 620.73.04 (open)
Kernel: 7.3.6-3-cachyos

Problem: hp-wmi does not register a platform profile on this board.
/sys/firmware/acpi/platform_profile and platform_profile_choices
are missing, so the laptop cannot be switched to HP's performance
thermal mode under Linux.

Observed: under sustained gaming load (GPU at 100%), the GPU's
enforced power limit stays at 82.66 W. nvidia-smi reports a default
limit of 70 W and a maximum of 115 W. nvidia-powerd is running and
the driver reports "Notebook Dynamic Boost: Supported". CPU RAPL
limits read PL1 90 W, PL2 130 W, and no thermal throttling occurs.
I suspect the GPU stays at the default mode's limit because no
performance profile can be selected.

Request: please add board 8EDD to hp-wmi's thermal profile tables.
I can test patches. acpidump attached.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
