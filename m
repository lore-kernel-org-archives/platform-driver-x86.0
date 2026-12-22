Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973038;
	b=rf9pfDC1Dwi3El7aZWUkbTthnoXp/qnDwguBX5iTbev0e62gCK65QfgWaOd0zADei9Cs
	 JaqPBqeVqZhnn+KfT+N/KFG+G9qCT9ipiYTletFdOA48ypdEZh4jonv7Oxds+GYnGPF3k
	 6MLY4APMe4Meir1bpvoxykPDHp4BUXHili74RRWyOhz09qIuiG85FfMHL2Abiaf+XpFav
	 JlA0M5FhUesa7oxui1BRbocA+0xHdZQlZReDQC9FZj5KlVe5n563IGo0IBAJAhQPG1x4a
	 OvdYInAZ1g00orTa9eHZPKkuvdW0K2DM5rmF0CYO5XEinPurAf018aGt0G6s3TqWIjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973038;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:From:Content-Language:To:Cc:Subject:Autocrypt:
	 Content-Type:Content-Transfer-Encoding;
	bh=5hVC8ibC0Vu8RkKzQGYwglKCi9FMxTXmfH2X8O9pVNU=;
	b=yDebBq8iw2anLnlIvSzkVfB8CgF8817PedVZTzF/wbKZCpdmvLXeXS+/vr3MLY/j3Lsv
	 VN619U7FPOxWgRWfTqe82aUSipIEn/W3Lny9S1dmzK2YBiBiksagP2lec5H3S7LTjNZ3o
	 01rVuW+RDbUwTtLN/MsricDa8G2E0oEWv2YfKEl2vBSMVbjTQ7iaFSTNiI9enXtky3vRp
	 9pUoGaMczQnne51CP1Kb6ygjJPQzsDY4iUFSMOM5GCui4RH2X3n20vmrIF1zIls38Zx5z
	 cCPmfSU1NrD7WYJ0cVjXR7sqjL3EeTPUMCJdFmiPcUZjd2mtxXZ+QHWDL0cMKrlqa2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=UoW5DaiD;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4865606A334
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 20:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4865606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=UoW5DaiD
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id E811F240027
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 21:57:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797973029;
	bh=5hVC8ibC0Vu8RkKzQGYwglKCi9FMxTXmfH2X8O9pVNU=;
	h=Message-ID:Date:MIME-Version:From:To:Cc:Subject:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:From;
	b=UoW5DaiD1f43WwNHvtpPnTGseA/QYK4uLGk3hvWLYLPVMOHi0GinmYkSF7LbqQRn2
	 KcuEIqGTWLSZNiHBMZbigADUUjW8nhiFLDgF0cVRC/aJy184nBNK1JmXtjt4inxqOR
	 47Yr/bItpXWSlfq1JMXVCuFKBHnX4qtXT1tQgSi1uj6HGaYOXUR0nON6S1/+/pTzBH
	 FErzo/xcpSZ9wIPd2tp2dcZxmNoau97N/DxGj0+yf376jIFKQRbvgwz51b02aNCSzS
	 aNpRp4VKTPF5d7roivCWeELau5eDWNsrz2jTXxU8IEw/UJvTwDFY/sCfIhc2EB51Pv
	 2CRmsVE7yTwNA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jv6rP2LwPz6twP;
	Tue, 22 Dec 2026 21:57:09 +0100 (CET)
Message-ID: <e4080429-f857-4811-b16d-089f4fb9edd9@posteo.de>
Date: Tue, 22 Dec 2026 20:57:09 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Matthias B." <matthias.b@posteo.de>
Content-Language: de-DE
To: mpearson-lenovo@squebb.ca
Cc: platform-driver-x86@vger.kernel.org
Subject: ThinkPad E14 Gen 7 (21SX, Arrow Lake-H): hard freezes in core C6,
 bugzilla 221923
Autocrypt: addr=matthias.b@posteo.de; keydata=
 xjMEaPkB5hYJKwYBBAHaRw8BAQdAJVUDYh5hFaqVQCwk34bSiDbJO/06wbVOaRBRCpNGmHHN
 Ik1hdHRoaWFzIEIuIDxtYXR0aGlhcy5iQHBvc3Rlby5kZT7CjwQTFggANxYhBEdoUeEO6U17
 MUyxksSm7rjJER8lBQJo+QHmBQkDwmcAAhsDBAsJCAcFFQgJCgsFFgIDAQAACgkQxKbuuMkR
 HyUb0QEAv+MemOMCAEcHo3mBUufh2dVC9MwVnnf+1mfWF3NKdQEA/0FXvAD47uy9W4AtdQ2l
 /JX8f3ljtrsjIlNhq1CpJu4LzjgEaPkB5hIKKwYBBAGXVQEFAQEHQIcyz3trEd2yS8Rl4F/m
 wF1cu4vfovUubOweQJWuZD4DAwEIB8J+BBgWCAAmFiEER2hR4Q7pTXsxTLGSxKbuuMkRHyUF
 Amj5AeYFCQPCZwACGwwACgkQxKbuuMkRHyWooQD+Ohv3mMqvC4nUZHbcinqZZZCtt585XaKI
 6BSlgAeMrV4A/ivbYFLThUqFTH8qv3vKmOz3M8e81wY5TXU1iF08SzgI
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mark,

I have a ThinkPad E14 Gen 7 with a Core Ultra 7 255H (21SX004SGE, BIOS
1.59, microcode 0x122). It froze hard 9 times in about 51 h of uptime.
With intel_idle.max_cstate=1 it has run for more than 1275 h without
such a freeze. max_cstate=2, which still allows core C6, froze after
63 s.

I know from your comment in fwupd/firmware-lenovo#603 that the Arrow
Lake version of the E14 is probably not Linux certified. But this does
not look Linux specific, and other machines are affected:

- Owners of several ASUS models and a Lenovo Yoga Pro 9 16IAH10 report
   the same freeze in https://bugzilla.kernel.org/show_bug.cgi?id=221923
- Another Yoga Pro 9 16IAH10 hangs on its factory Windows 11, with a
   similar crashlog: https://github.com/intel/crashlog/issues/122
- The crashlogs decode to an internal Punit/Pcode error, MCA code 0x96
   on the 285H and 0x80 on a 225H.

It resembles Intel errata ARL036 and ARL037 (C6 entry/exit), where Intel
says the BIOS may contain a workaround.

Could you ask the firmware team, or Intel through Lenovo's channel:

1. Does the R30 BIOS (1.59 or 1.60) contain the ARL036/ARL037
    workaround?
2. Is this Pcode error known, and is a fix planned?

The cap costs a lot of battery life: suspend drains about 8 % per hour.
I can test BIOS versions or patches on this machine.

Thanks,
Matthias
