Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622184;
	b=JpKght3CVRP4ltQHKlDQg+CiV9nelDKV7x54lYYo2P9LPxDTtCPHvNUY90KuK2pulH3R
	 wPJCYz/tB9dZkqSiq6Y8bQMAtWFthWvDuX0SSbxOJZEiLFWuVJxHApKIpS983Y/AshU2M
	 Ns9LUThF60/GLxCCtw22NWczuPi0zlvr8Q5DDXv43Gu3B2obNOo4OsnWWN2NISy+/XDwq
	 ShjlLXzlh5YpWtF+lvkk/XnZZnvvQs+KQxLV6YDabCLHTBenqrI8zaRE6OhyPd6N8KM/a
	 nBqL44bwp02f+0NbGVKlu7avxviR/ZwsgO380Ue/GfAGpZJXesBnz07jteEPasoDxJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622184;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=FzlWIreMijEdpg4DRtzsjGVe9cLQqWG69nETJmwUB8I=;
	b=qqtQElkahAeXbL8i+nZhJoLogki0kVAdjvxHAUV6cX5ODFcwckojckXCVmPlSufoxFxd
	 pad2cwJW3KJMCyulDFFpaqDULD2oVq1yc7rejesUWfv29Snzs+ftYSJiFbBMGURUvDtTs
	 pmXD5SuHkFJfefTnNgH7g5O0aqu6+Xw+2myqzj2JJM1XLs8Y+dJ1s5D9X2w7u/9Wjv7j2
	 e0M6ULOA/EEhXWdJLZMCmasZJsdW9JdtQ0D5A4d9LoXizZLkfU7ZfQXxfbTK0LQ7cqJFj
	 66nmyFKlj4fE0TuYU9AzCSFf4/dLY/PHVXOBSrNJRQDRBFNH9V5gTvePwTllasFbwNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5MRKPDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2613A606A337
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 05:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5MRKPDi
Received: by smtp.kernel.org (Postfix) with ESMTPS id AB2B81F0093B
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 05:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622183;
	bh=FzlWIreMijEdpg4DRtzsjGVe9cLQqWG69nETJmwUB8I=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=C5MRKPDiay5jl72nJjmfFM1iop2BEjaMB8398C53fCO5wm0Mm3RzX6gXcFQ79jJah
	 ZrmU8uRV3E6etBQIVjyA9bDY3PHl2sN0zb46WjEUqmOaZ02yO2SkE+pj6sw62yQmMu
	 6qfO0cgpQwhxLODViQcAB9GpMAnvjtY9vKju47YhV6YpeN7eW/uHrOa9vqGEwL+RXm
	 qAx9YuFnU1Vi5p+tqHDsHTUeeuwi6joPOmnatRKgxdnRJJ69vIbeIBykCeB0z35i0G
	 6+SjmL2DdryiA05jw6/1OOZ1QXPKv6KHmNtFKbb4nz9iPTd1rOHEq8IvD72THLNRr8
	 wAT7YrBuAwamw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id A7E27240040D; Mon,  7 Dec 2026 05:43:03 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 07 Dec 2026 05:43:03 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: neonblade018@proton.me
X-Bugzilla-Status: REOPENED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_status resolution
Message-ID: <bug-222044-215701-iaWaudL1As@https.bugzilla.kernel.org/>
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

Piyush (neonblade018@proton.me) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
             Status|RESOLVED                    |REOPENED
         Resolution|CODE_FIX                    |---

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
