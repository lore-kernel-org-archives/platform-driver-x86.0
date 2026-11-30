Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029048;
	b=4T2HQNlfpwQf4tbfvrkek/+RFD1iP6ZYMEgaPoqduIQUYgmmArjoedq5cqo6M28+MeKI
	 dFBzqXV5xAy6G1BT06lgWCAxyn4O8ZVrYQoX1SdCd9irv2Syhq29bJfSMlNqn4Z35R2zK
	 g46mx3wnf3mY80bEHtDSVq+MNoy4pP9ipvT1rd86F6PJPg6z6kOVZvWKl0Wl9fePCpUwP
	 ZTa4AILjQWF5zpvH1CqIxgAiW5Zi1GLpdDwbJo74RwCx4tyju4JjcQZlvSJFC1q7CqVTh
	 0bhxR61rbqf0KkUHKpsTmMAoVIcU21bZgERF4VIBP+Jy34NWDkhgNS2AbpVY0Xw9q6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029048;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=9dtjix3p/6Wy49tRxWqZfOGUWe3yacg2XHOAJSAR+IA=;
	b=ZE16eZjE0rpNIR9sjKgdE8nc6wtMKAqwdWJORqa9gm58r2oiSHKK9MAFbqy4lgzYFcBT
	 BErPaQjmm4/ZwTNnwpHQfLnkdwMRRmTxSsVXeFM3jyJ7LmPa1ijUl+fY3ExRcB08TEAE0
	 8svmqD84BaDARjGsMbzu5C3BoCh6xg8JhzunyjV/bfUFLssNXiKWJt8AdctVa2VAv3c3g
	 TRU/bRm80qyTXinFbuRabkFO4Iqa53kT+krtjQ+nD4s2xx6jgssUAsChA8jtzF83m4iLQ
	 8H6p0uWAu3I/VWTfQrxa9l+6eHoC4VI2sg4WrfSVR5bzO2V7EkQ1Thr9duoL8yLDujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQ9ddx7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45981606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 08:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQ9ddx7Q
Received: by smtp.kernel.org (Postfix) with ESMTPS id D4FB11F0089A
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 08:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796029047;
	bh=9dtjix3p/6Wy49tRxWqZfOGUWe3yacg2XHOAJSAR+IA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KQ9ddx7QYnXKtVEo4yYvyC8mLlbeSWFT5VEW9zudGGgPki34rXLR6yO57/aPxAf0Z
	 L0/5fqGOSMmlfjOevdtv1bOqlyDCdm198r1dVjLVsahbdu8pdg9ZNQ64HEjVS6/Y87
	 2XcapxsESA5MD6fVXEZcsv0Kf/II2n0xF54XjHzgr59KjZqoNDtghA0rtC2Hwf6Rm+
	 HWPvWgdamyUAVxSl9mwCx0FwCJve1X+c8yfiq05gb0QGTfpaqhvmPNLiSmMpBQxBDP
	 i/KH5ldJSJYmQ5TzpC2bMvrGCVSV9sWMI3cDKRaE57hqsYa/jeGcY40drC1lEGrftw
	 qEg3weakmtS8g==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id D1ABE240040C; Mon, 30 Nov 2026 08:57:27 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 30 Nov 2026 08:57:27 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: neonblade018@proton.me
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222044-215701-W6GSQ04T4V@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222044-215701@https.bugzilla.kernel.org/>
References: <bug-222044-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222044

--- Comment #16 from Piyush (neonblade018@proton.me) ---
Hi Zhang,

Thanks for the detailed explanation. The trigger/brightness approach
works on my machine, and I now have a userspace sync running, so no
further kernel changes are needed for this SSID.

I've opened a WirePlumber issue about syncing the mic-mute LED with the
default source mute state, so this can be fixed for all desktops:
https://gitlab.freedesktop.org/pipewire/wireplumber/-/work_items/1069

If you have time, please keep an eye on it. Your input on the kernel
side (trigger behaviour and the missing MIC_LED flag on the ASoC DMIC)
would help them decide how to handle it.

The quirk patch is already merged into mainline, so please feel free to
close this bug. Thanks again for the help.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
