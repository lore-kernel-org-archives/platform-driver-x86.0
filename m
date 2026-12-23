Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020680;
	b=LOWPgcsBhR0xap3FngTajt2VEifI4GV0md2GYRwZrWlTIrYbxsXzak36sskzqdondLE9
	 VuMUw0PdYuBK5gaANgKhSiTf2imHLozWkVrz7l8rCg5qwt4s9t5i4ZezhYmnBJM4P2MhB
	 eY1QfcEaku4EYc7XZOserWlmJPZnOwmVxp6PxfK4hmNnw5W1bRoItzTeazZ3uPTMoWzkI
	 210zOVTPKI8gWX//hmACKc7lrfUCHBTcWjVPf60jjQPt5qK5UjGKneNBm52cKtlPhtxpb
	 SNFShM7Ov6W0tgGugeUpwzsentJvZod0KgJdRqhscAmCrImzhk0Bl6cFRXpMenxqXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xcsh7+1wW1HRCqW1O84b0OUjRGwK1fcEq2CgnSEoMZs=;
	b=0ypUoFaORvnvsBQ9ylbNFmR8DHP6hb0pBMt2KxrHyQ9b+E5ru/AJ/VtpQ0HEWhGEXhWI
	 AdjGjPFrCE5P8UhOasfa+ogKXzDh7ut1NARZJfuUw4X3UajaU6tW34et3LA3SIv9Pls6G
	 dEXTmbOttWiAPTl4EXrvK7nzdXhGSnvBQdcnnQXRU6Zcp9C23zYyF6PBpFS1inOGyzs2X
	 YjZhVmRjlG1ftCnvjqF+ffY2fx1evUwpe6iQQqtH9zPkhFgkDp12Zs3CDXwY7V9EPWlTp
	 qxIqMyx600oHzMzaBJ7VnzI57CQFnZqQe/JW1Ipa4KU/0sXWvu1cLvy1VM6C+kJCShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=llXuV+jw;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB11606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 10:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=llXuV+jw
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 93256240027
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 11:11:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798020677;
	bh=xcsh7+1wW1HRCqW1O84b0OUjRGwK1fcEq2CgnSEoMZs=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:From;
	b=llXuV+jwfnaP6LyamMODnkRBwb732S5ZQFPUm+UjrmpnS8c6KiVRjtV/glpxSkUlV
	 aeYj1ljOtRmVBJBv6VaiXYgBNJj/oe43/K1r5PflNww1A9Rd11du+ll0w5u9tbFmJd
	 ve9oRIt1Yefo2fdJziK49rO3rMUhmGi2blk26CsyQd6mn7wqlUu09pSzXsS3h2DUUc
	 zK/mn2OJzUZuipqPyb7fqzKEOjxCemq6BXmQy2MyFTfG+1mxgnboC9qNiJ5WEchF+C
	 +zH8ZN9EET51hhHy5tUSx5aRGNLu0aHEUhE/2QhkEjtvrLot0+FhRG+9DCQdvaTMNH
	 s4vyGT6Y9iYDg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jvSSj16W5z6twP;
	Wed, 23 Dec 2026 11:11:17 +0100 (CET)
Message-ID: <28268045-95d0-4d73-b9bc-5252b02a6dd6@posteo.de>
Date: Wed, 23 Dec 2026 10:11:17 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: ThinkPad E14 Gen 7 (21SX, Arrow Lake-H): hard freezes in core C6,
 bugzilla 221923
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: "platform-driver-x86@vger.kernel.org"
 <platform-driver-x86@vger.kernel.org>
References: <e4080429-f857-4811-b16d-089f4fb9edd9@posteo.de>
 <03dfc571-4089-419e-9bd8-47fa2f5b89ee@app.fastmail.com>
From: "Matthias B." <matthias.b@posteo.de>
Content-Language: de-DE
Autocrypt: addr=matthias.b@posteo.de; keydata=
 xjMEaPkB5hYJKwYBBAHaRw8BAQdAJVUDYh5hFaqVQCwk34bSiDbJO/06wbVOaRBRCpNGmHHN
 Ik1hdHRoaWFzIEIuIDxtYXR0aGlhcy5iQHBvc3Rlby5kZT7CjwQTFggANxYhBEdoUeEO6U17
 MUyxksSm7rjJER8lBQJo+QHmBQkDwmcAAhsDBAsJCAcFFQgJCgsFFgIDAQAACgkQxKbuuMkR
 HyUb0QEAv+MemOMCAEcHo3mBUufh2dVC9MwVnnf+1mfWF3NKdQEA/0FXvAD47uy9W4AtdQ2l
 /JX8f3ljtrsjIlNhq1CpJu4LzjgEaPkB5hIKKwYBBAGXVQEFAQEHQIcyz3trEd2yS8Rl4F/m
 wF1cu4vfovUubOweQJWuZD4DAwEIB8J+BBgWCAAmFiEER2hR4Q7pTXsxTLGSxKbuuMkRHyUF
 Amj5AeYFCQPCZwACGwwACgkQxKbuuMkRHyWooQD+Ohv3mMqvC4nUZHbcinqZZZCtt585XaKI
 6BSlgAeMrV4A/ivbYFLThUqFTH8qv3vKmOz3M8e81wY5TXU1iF08SzgI
In-Reply-To: <03dfc571-4089-419e-9bd8-47fa2f5b89ee@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mark,

thanks for the quick reply, and sorry for using the kernel list.
I have opened an issue here:

https://github.com/fwupd/firmware-lenovo/issues/673

No hurry, enjoy the holidays.

Matthias


Am 23.12.26 um 02:09 schrieb Mark Pearson:
> On Tue, Dec 22, 2026, at 3:57 PM, Matthias B. wrote:
>> Hi Mark,
>>
>> I have a ThinkPad E14 Gen 7 with a Core Ultra 7 255H (21SX004SGE, BIOS
>> 1.59, microcode 0x122). It froze hard 9 times in about 51 h of uptime.
>> With intel_idle.max_cstate=1 it has run for more than 1275 h without
>> such a freeze. max_cstate=2, which still allows core C6, froze after
>> 63 s.
>>
>> I know from your comment in fwupd/firmware-lenovo#603 that the Arrow
>> Lake version of the E14 is probably not Linux certified. But this does
>> not look Linux specific, and other machines are affected:
>>
>> - Owners of several ASUS models and a Lenovo Yoga Pro 9 16IAH10 report
>>     the same freeze in https://bugzilla.kernel.org/show_bug.cgi?id=221923
>> - Another Yoga Pro 9 16IAH10 hangs on its factory Windows 11, with a
>>     similar crashlog: https://github.com/intel/crashlog/issues/122
>> - The crashlogs decode to an internal Punit/Pcode error, MCA code 0x96
>>     on the 285H and 0x80 on a 225H.
>>
>> It resembles Intel errata ARL036 and ARL037 (C6 entry/exit), where Intel
>> says the BIOS may contain a workaround.
>>
>> Could you ask the firmware team, or Intel through Lenovo's channel:
>>
>> 1. Does the R30 BIOS (1.59 or 1.60) contain the ARL036/ARL037
>>      workaround?
>> 2. Is this Pcode error known, and is a fix planned?
>>
>> The cap costs a lot of battery life: suspend drains about 8 % per hour.
>> I can test BIOS versions or patches on this machine.
>>
> I know it's a pain - but can you raise this on our forums (forums.lenovo.com/linux) or maybe fwupd lenovo issues (https://github.com/fwupd/firmware-lenovo/issues) please. You can tag me on either (mrhpearson).
> (You can ping me directly to point at the issue - with the understanding that it's Christmas holidays)
>
> I would rather not use kernel mailing lists for FW bug reports. Doesn't seem fair on the poor kernel maintainers who have enough email traffic as it is without dealing with Lenovo FW issues.
>
>
> Thanks
> Mark

