Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309481;
	b=aeQCI+aqt9KoHs/o8De3CHg5vw/emnMJe5iRcr4QodoFmXfS02Aj85hzhImr6eEqbzYR
	 qxVcDFBwPyFXR6LDrWKfFO4w2y0QQk7/ZraKcFtfGC7mj3NOnxgbDKrKegCJn889NuvFs
	 PYyIo3FPdWcHxBjSKWX3NQeFZGT84wP1XR+ND1i9ctHe7JiGm+Kr2FT6SebD0IDSOZ6iV
	 Zk/ogeKxu/xTlzK78+CXIZKbed8qtZXKs3aN2NT6Tdwjvdk4N2h08wqGb8kvijBZwXE/8
	 9RivkUwKfg3ZqO/hYLmsJURiUg3PO2G5SMBniOEh6NBO0vYube9l3k4f/LUaUEgR2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309481;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=/4QvUY9OOjV70jReY5dRo/zNLW3+Ew3pfsE5DShMUB8=;
	b=M3TPKUI9kmjsB/T082rQx8ta4vY5umqAL/Z+H9xNOTYwomiSvYofemL9c2WtyXo7ESsl
	 vPXAzdlg7/oC3W3P+brh95NYEv3eWdu/4PLApn1AqSWuwNZvx4HU0GWPsQwTDcKpH5/UH
	 yjEofmkVjZnr4tqQIsyvyBafae7igioazx1lXKp2Pl7RmlytIuZsU16+QX43sofDcuqkO
	 d3ncmKs0CCex+gG6gwvYzx0nZ+JDpcuWVm5QxAAnDQ8Op01rvPIbBLTLSXh2iXVuEjJXp
	 +Y3aa//zS8hdAYYP7olI6reg1rvskbAfv+TbrQTSHNDL6DmF9qlGuHLgKgsb3PXFZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEFNsbCX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56014606A339
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEFNsbCX
Received: by smtp.kernel.org (Postfix) with ESMTPS id 937E31F0092B
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309480;
	bh=/4QvUY9OOjV70jReY5dRo/zNLW3+Ew3pfsE5DShMUB8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hEFNsbCXK9LfDYisEL9SsjRk+MGSopZmUSAaerM7Fpq8gCXIE9iFwuaCsxw9ZZBNh
	 ZKPDubiAm6DmFEyuArAzMlqlUBpluFGb6i5j5N9o0sWFdHKvGO5iA+yzfuklxF0rDC
	 slMpgLNnIPuMVSe1HkJNVQaO+VgHbXLgnJNLOnsLafdnYiLMoehtZiwM4NyelCfd7M
	 w/ziaAF7c+2nv0Epe39ZHWDzo5FEZMswcr/ooq+8amlJWKXzffeocbhIKQbCfTbHZQ
	 MPouJiaOlfsDcRqghcYS2zEyR6TbagC3yH5RiUya1CXq3WKl5ZLW28NyxZ0TYlk9G6
	 xfnxElHGDSvOQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 8AB27240040F; Thu,  3 Dec 2026 14:51:20 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222275] lg_laptop: LG gram 16UD55U - kbd_backlight has no
 effect, unknown WMI scancodes on Super key
Date: Thu, 03 Dec 2026 14:51:20 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: W_Armin@gmx.de
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222275-215701-hPKD0P7rDG@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222275-215701@https.bugzilla.kernel.org/>
References: <bug-222275-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222275

--- Comment #11 from Armin Wolf (W_Armin@gmx.de) ---
Good news: the patches have been accepted upstream and should land with ker=
nel
7.5, however i believe that the super key fix will be picked up by stable a=
 bit
sooner.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
