Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625512;
	b=OF0xX57j05MHov5Arzg7DBqs9y8BMNMgAZKghW/25ANC6PRd6/Z70DkqeL5K+VSA/uPA
	 ojcCxUWiuKw1DMWgh8Rp5mfpXSOu7PJusZIL//nB0sVABTccCNHhd7z23g5prZoSEezkT
	 EPBQvZS4kUHOtrr+T10gqsW0qOH5dlEGskN6wBsDUSVxd5M4q+zz4LL8BtLSDn1cAYn59
	 Qm22I+zCu6gZ1tfwP6sZFZ8Hv8SqdUXMvZX2rENtAx1aY7U0hNnXF/wqgDiFZN5HqJFyq
	 C8Mb/JyvExVCGfqfmGkFmbQf9D670YS9TICPJh+5rVUwgJwy6WHKU/+tvKT9fzzz2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625512;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=X31sZZTfzVwi1wbdEuVBQ3ABeFFskw/4QoXw36L/ewg=;
	b=c674ezD61Pn2rKPSsdDwQM4nLXlPVm2Ouvc0g9/TKI9LTl98YdBRZwtuRVvha8xOhaJq
	 COJudgDXmEe5z6iNO0lhRqJ/DlSx9vr+zvgtCTfx9yrcGnFivIaP1/9M3O6DbVkN8FWEC
	 O7JfZ0aP2HD/4VM/0IYkHpNJ1OtAzfg/b+VJIuYpJDOhwg+3MZNkzkjW8AYCxzN6WrYYQ
	 m+ZaUnmobU65T0Qo+TGTx1Yo6C5+J17XtOQ/j1pjBBwDTNfFtH46ZqvqxsxYK76UfUP5c
	 HBpK8jAG21mGneki96yoH+dPwkJfe+Ec8K7s6+/w545cjpxKguxlliN0i1ADCNO0shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xqo2AYBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3D3606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xqo2AYBy
Received: by smtp.kernel.org (Postfix) with ESMTPS id E58231F00936
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625511;
	bh=X31sZZTfzVwi1wbdEuVBQ3ABeFFskw/4QoXw36L/ewg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Xqo2AYBySxdmcG5VQc/FOAbDgvm/XFvIE99Pk0/mouBjoBd+Q0T2tgyrhsuguZ1Qp
	 oheyLUBglVA+f/nz7e2l8Y72bAhv+llxsmrSutsdVjZgJrWKd51U1WbxYKpvozB8bY
	 xnO1exbCHNDVVgPGCRiuBITz2Piw0B3iWROdN7sX7BbIraDwvrTAdrcz+fBDW22lg4
	 /Io5n66FIxxCCWTFo3ulJ02hmwfj3th+IUWnoLAbVM32C6UGxISeliPufP9/fWGlBc
	 JKvmWGK9DTsnhDLAP7I+7737vagE0TBZ54kJzA9tXPz/sE7KxCZvY/kCzQ+fs/bRdk
	 0lTghGIHXFcEA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id E2159240040C; Mon,  7 Dec 2026 06:38:31 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 07 Dec 2026 06:38:31 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: zhangheng@kylinos.cn
X-Bugzilla-Status: REOPENED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222044-215701-rmPVkur8HE@https.bugzilla.kernel.org/>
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

--- Comment #22 from Zhang Heng (zhangheng@kylinos.cn) ---
Okay, I will submit the patch to the upstream community.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
