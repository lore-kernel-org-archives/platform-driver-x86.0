Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650786;
	b=BrDKwCzq8USzJnDErsNOehEY+rMnTlW1HOgybm/TI+6rxy2dpYneOpHhT+PRHbpxg5/p
	 WyNpkXFrvfZ8jhSDzjQlfbGGTeQMwBv19AUM+EWrlAduJ0HDd5UHu5JHcahZk8tIfBqIq
	 wzN4PQq9CXKpidpR7kfWztxzvktKmMLuDCYBetgYIg6DCgAPFxMSctRqPR5yTwrK2FHwx
	 YUXEdvOR3SN3rxoX1KfoM8Awgn6oTED8l8FnEN8gvTr+Vuv553H6YiJoB5WFLUURI82h/
	 ZtD7m6QRKQCC82z6aFwWPh3Jqx8w41yOoOggVcvQmoxHM3/b8HMHoja9kVqrMNtEPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650786;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=1JaDB6g+Q+zggphv55TUQS4nQq7SZASvrE+nF4ZY5vo=;
	b=QHas/vyVwk+g/EJYtXqz3fIrFTBtHpO6fo40Ofryj5j32x4eZGqD7aBWyvmmO6TTDaLp
	 Ch5SQzWeq5EXHvGzhl7RoRDJ7T5/LaH8aQVbfhDbV1yRFg6v7Bo/okPFZRX/GRpelvrOD
	 JiBeMok3BpzJljUOfRiCrnbnU08e3J6Jz0Ze2b665yaYeoagwkvUwiD3v0/jm7snTCM+B
	 3lxCXQ23GXmQ/VuqWXkwGTzKCJloabwT0fCGOIqkDFWzhalM/nQPNQeEkfWW0HR0q8fEr
	 HrL2loyOH49V4Y07z8bvpjPclGH3n09ZxIDsDym3/C0hBOOI/mIYfcyxF5aGIi2SaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8NNyryc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A5C606A6A9
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 13:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8NNyryc
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7BDA71F00936
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 13:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650785;
	bh=1JaDB6g+Q+zggphv55TUQS4nQq7SZASvrE+nF4ZY5vo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=P8NNyrycY55m4kG1I3QSKBuHKKLtnA6BkNYEzYUmiexMPnZeanRa9oaEY87Ro47eb
	 OVnmKZzjguRTnnJ3WbUY7/qIVEBq+0Yp78atxDqZ1ccK2NFjC5m8O9hrZq9kCkwMt7
	 DqJWLRF7L49rzo/t/UjePaPb6MRxna4+iyB8OuJFJw6aCObNVE/kkXey/VHagC5RxI
	 Z4Ocn1jQA7t4nxyT1nag5oV436uxdppgCpLOJSCzQ11ndwIp82V/gOCeYZU0C9bGwc
	 jkJOyayDIZvkBd9CED5j6O6rs8iLSv0RMBMMWIkIyh33SwrbR7YIMimdcLv4JzS84i
	 WAn1omFG3UQ6Q==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 78595240040C; Mon,  7 Dec 2026 13:39:45 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222398] platform/x86: hp-wmi: query 0x4c error 0x6, missing
 platform_profile, CPU capped at ~7.5W PL1 on HP 470 G7 (board 865B)
Date: Mon, 07 Dec 2026 13:39:45 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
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
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222398-215701-qtenvSRKyh@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222398-215701@https.bugzilla.kernel.org/>
References: <bug-222398-215701@https.bugzilla.kernel.org/>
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

--- Comment #1 from Dene Ellis (tracery.crest-32@icloud.com) ---
Created attachment 311697
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311697&action=3Dedit
acpidump output for HP 470 G7 (board 865B, BIOS F.78)

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
