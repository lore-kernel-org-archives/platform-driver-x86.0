Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948972;
	b=HXt9mu6prfBxYxPmwgBABMt8jaP4gY6+AkSUt3kG7RyC2RmJFdAmNx1bv4yc7lAqdAyz
	 tPE9DJbURiWo4Ok6OZgPfsEbHgd4YlkyO2HVgX0K5VMxYu6YYuzHHfhPsxdfSRHyMKmr/
	 ISE3W1I0S251hAWn0kPRdXhkOyiiU9KTPBgoR5MBsVX/uX9bOG3ZJl3FotNPb913rkPTQ
	 ZrfNliOPi6NPL+9ecV7JVTjP12Ekvd4+0ypNWoJVou13CkSgwp3H2EzX2t/vX0mQgS57p
	 jc9+dOs/8V9BJtjfh1mtmAfEfFi6TFcRfq9CHCW5koQsL38VDdLwKIvHD8VKOOrRv+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948972;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=3NtLeIbD0pekKmHCChoiH0pAoSlTEgUTWpt57zSYOPQ=;
	b=Tux9AkwLDFO0cwkMcOie3F+br1V5GmF+xnudWMjdQEifTAFjV0KuMoQd2lETGeTIf4Uy
	 NNV6tXQOplqyryv7lxd5nk31GKudDlr4NAazfJkeDODu1RRO6y6CC4wPBGEWP4C6zivyu
	 9F8FpDacaBEf/N5YM/jxd894IkHEFNY1roJ2quN016+7mDe5JDip2AhcxgjIapF00BEOG
	 81jMVD0zyBn9cP+4DVPNwuU8tdgca7TxwVPN+oS0pFAcxihpZNsQrtzFTsUmp2m2dVhG/
	 X2LU/n3KDtY8BYb7sKMthJnWOAyUDcQjIqGmxh2qD5tKZXNNkm2QZfN10OAD9OPMRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ8fBoHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0E9606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 14:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ8fBoHf
Received: by smtp.kernel.org (Postfix) with ESMTPS id C09BD1F000DA
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 14:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797948971;
	bh=3NtLeIbD0pekKmHCChoiH0pAoSlTEgUTWpt57zSYOPQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=iQ8fBoHf3elGIOO/uvuiUW23/i5roJHttmFWJHP4hh0kVFUQtDRBfc8eKxG0IAqUz
	 Syjhu1vPxVFfObkR/SSmPiRJji2Vv4oMDGs9YjqFwd5GjLo9zGh8DVhfcfwABLaZSY
	 FRO+NvhlbD6o+ScxOMNe365xrpggDcWOESkvpdOJn8hipOUiT2z9XeobmsP1S2m4Nm
	 kVaLW/VaR9HTIMeoRVmFsstUwxJ6/UaobgDOaYf26LAj79+4BZtTpkAvRwvklma2/2
	 PT+5j8nyS1SpAVmwn5rmQzJgZ76+axnapYqiaFjPCKr4LAkmzdequD4Y7N/Lfn6KCm
	 FOYYJV4dZtbBw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id B8335240069F; Tue, 22 Dec 2026 14:16:11 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222161] platform/x86: lg-laptop: Double input of super key
Date: Tue, 22 Dec 2026 14:16:11 +0000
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
Message-ID: <bug-222161-215701-9PKm7L2SbG@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222161-215701@https.bugzilla.kernel.org/>
References: <bug-222161-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222161

--- Comment #23 from Armin Wolf (W_Armin@gmx.de) ---
I believe that only the original bug reporter can change the metadata.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
