Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857134;
	b=odAW4fpztLISUDCYRVYK6lbrs8PSzeJ7nCy95gaME6R9r8PJgo3AbGDfORvgPSw0+PvV
	 xwygN0ncNy5hE1zU7YOYYDL2pCAXIXlAO6sGjWXd6cQgNhPYUtnRR/cGeSneWAvcYuAzw
	 kRSLYna4R3Sru75AEMB5XcupH/p+SkEj4FYTyHdjpfUg2Djeqgbff7ccqfpJntbSliXFI
	 RpJr2ngx+lJrOZGEV7HW8qHmV8hbqNnjwKaagfmR7a0h18r3zDzVn/f0gMAODRG9sP8Q2
	 F2E3m96COSHjCcyuVuhWtuBMZ/rRpCmd3XvWfmqG534uiwq2+b3Q/lZbi7znpViHSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857134;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=xWZd1u0XN1jYNkrnf4KtML1x7gvTSbtAFskvA1KAIsM=;
	b=rD9mlGVGXnZ+yUwTplrlQo0cpDpzCafq/Hf6nPLmFAkji/JguIoQgWWAYEJXQm97+2wF
	 RhDceHCetHiGYzI9NFT8ghbn12y/38CprOd5eBNypKt3i06jhPdLR7ifXiDpdOncKFzPM
	 haJN+ULv6/dwPBIaaBJ/bNE0r78QauO21qtuJv+y6PJ461E3kZvQcA3T4cIbPJOAQGDt2
	 TSduICFrijh4xlerVUpSWSMc7noCtDdEThd0ucBsLh5wIFqLRTzBIVAjTPEkGz/zlbKo9
	 2kcaFSig60+6P1TFa5KO/vZNzVMF/mXD7x7P8hoKgCde96w1a7UK2yy3ylelhg/1tBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oYJ/DK8M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088EA606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 12:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYJ/DK8M
Received: by smtp.kernel.org (Postfix) with ESMTPS id D96301F000DB
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 12:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857133;
	bh=xWZd1u0XN1jYNkrnf4KtML1x7gvTSbtAFskvA1KAIsM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=oYJ/DK8MGQrCZOwVS8ftSJHI3w6WGsdKiwiz1f9HSBQeKKOHyd/o/AVeQNSM5hKeK
	 G1cai+C6+hVgKlWcK+lKIQ++6qQYnq5oqF0dDiHimIFgFCFb5a+ayiNJH5UXRUmrcz
	 TgpYZ/j9yhAPsEVsdzR8S2VKQYB3HNP7iTDcUXvxrVd9EnrauV+zWpnBprcjpPnzvQ
	 BiapE3v0+kQ8sI0SqU/D/X33S8QZhOZJgoWGWifaqpa+s91ekHPiNUBnCNM4dpW9pd
	 ZU+QvNuvW/XnPOOMvXFRazgSdUBChB51beO0w9Lft3B9sgFiGjBSAwHi8ufxLIsLko
	 KIMyL8GfaXErw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id D0B7224006A0; Mon, 21 Dec 2026 12:45:33 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222444] 2015 Macbook Pro can't change backlight brightness
Date: Mon, 21 Dec 2026 12:45:33 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: aros@gmx.com
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: ANSWERED
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_status resolution
Message-ID: <bug-222444-215701-PDm5weGbOm@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222444-215701@https.bugzilla.kernel.org/>
References: <bug-222444-215701@https.bugzilla.kernel.org/>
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

Artem S. Tashkinov (aros@gmx.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|NEW                         |RESOLVED
         Resolution|---                         |ANSWERED

--- Comment #1 from Artem S. Tashkinov (aros@gmx.com) ---
Please report here instead:

https://gitlab.freedesktop.org/drm/amd/-/issues

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
