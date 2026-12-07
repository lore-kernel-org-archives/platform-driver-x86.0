Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.165.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626232;
	b=WcuEby2btRrcTqZlnf6D0C9rBseqxBesuK0n5Syv8uvkvtUPA7ggQta+/oHMlEIcsuXs
	 bWzuSstGjAnjL3ymPHbVYbc9FYhzJbBkwQksFk9xWTg8LzVH1yEUgtSFoT5S9q6a5oL22
	 xSyebtpu0iCiZ6LIe9rYWXhgYU3TsV+e15zfcAqBMhn6Z9ADDehS4XgnF4KYap9Dh1rHa
	 qSkKvemPQCrW8QRdov39EJL942bQrriBDftFPuKe7Vo1cOjM7rRaxvrqxNvVyPQKzIkZp
	 YH2feN2shBTckFRlQxzIZNOjyG8EVyB1Z6rbpHbdGoUopI5F1I+y1BnCEL8FC0G6wPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626232;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
	b=vpnlcps0K9koKOypIRydvAAzOgRvaY547ZfgbaVii9xevVIUXeIup9Ixmi/2GqwzW18e
	 rbfxWECfDgrWk9T7gsbudvgesoqifWPVEjJEmKNE05QA4RCSzN2tVfc+U2zN4FuR7G1zS
	 usIapp5MelHANwWYSp5kTQDF3vzgNZGBCsYEqvcBSi2j9/Q9YsSyXFB2G/J/Pwevitqj6
	 Um1FySsbt40ur9tkCiw0h8LSVcHcdiqpOnGKjrRQmR21+T27dDVDvVf71KIWmMKxIrM3W
	 roG/7cGx9XRKbOfRPoOT/Q4QSGWqMJGgG+aAfZlA4qPQvnvi74LpLVHtvv8daM6OZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf;
	arc=none smtp.remote-ip=87.98.165.38
Received: from 6.mo560.mail-out.ovh.net (6.mo560.mail-out.ovh.net [87.98.165.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1726606A321
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1726606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=CZkurOyf
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.54.155])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4jjXmH57vtzBCmv
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-vqkwn (unknown [10.109.231.97])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 3EAB38016B;
	Mon,  7 Dec 2026 06:50:23 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-vqkwn with ESMTPSA
	id iRpFBy9XFmsdnycAumq0tw
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:50:23 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S008461fc6a7-9a93-4257-898b-52627417aac0,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: ilpo.jarvinen@linux.intel.com
Cc: filip.golas@3mdeb.com,
	hansg@kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	michal.kopec@3mdeb.com,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v4 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Mon,  7 Dec 2026 07:50:22 +0100
Message-ID: <20261207065022.1981964-1-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
References: <e3261eef-08d7-c3aa-601e-647decbfcf08@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6282240008986226438
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEfEK2Ciin2uGfsBQkPTV2xewQr4Z3XDhC2yH6IrC6hHv+jFpr3mvmPopB5wHmOsm7Rmy//eia0iTv7loLGvk9kJKY6EXHrjPvx0wUNhXV7Y2856TGoxS9Amzmh2ULdma7KI5oH8GqBp9Cm+HaWuf9pySK6wr8QYOs+nAbGK7kVprm8ACOEGQrcqsq2CwKj5X1nmxW0Iy2lSBMH3kcfh2TjeJqI0cEq4lXh0ZrweC7/ceq/OsG9NEsAkBi3lo2cpYU+58l2MXYfvEIxOws95sco+DdCXJJpvK4NQw0nzFwJ8XcZq4vQNCa9oiStO5oQsu+VBNQMd8c9xwNcJu2jBLNza6eEczcVi0A7aTTq0tSAljGi9IPKBiHURm3dEhWtJ56vR/FQvpdcN54vHNn44UX/PuRCbh2o4BMkBw6mfdUuargICNQ/YU+LKQEMrdTdkvXo1ngJ/HVdIklZ7TQ/ksPNSIGrbM/qa1Yf2ucrBQ/FeC4SnoVqxyP/hZ6R0t/EhdW2qM98XocHX5eklKdcOX7JAj/s9MDEq6zU2e5arXOMogGpnEUt/6ZAvMcgVddFZxbGgdWQBf61IphC5Z/2VX210fpm6HK+Wqe1ikTcFxr32ov+MZqfHdmgPBFie/yqvHjmc2UTmT3VdZPQhG7O+RVGQ/kkbGJBWoInWi7Q4tAHuw
DKIM-Signature: a=rsa-sha256; bh=/wKmsg/nEJZPdypSml8HlAMDHYG2kKLM2nr8iqhWcjY=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626223; v=1;
 b=CZkurOyfR5uLBCwgPBODBShOKx8OT9cgkS4jopz2v22eXOXzFZScXmcqQG4eLzKWKMuZwTCx
 7I5/YwuO3FUng0vgetWio/g8AOQo86YSYTcf1ap11FXytj/eKVsS+lcTmpOGXYlMvsV/HvlbPPA
 0yPLnz1pMPPAck3bnI4grJKQFaWPcN0pmcIPibrMYPCoggRpV3uRdTho6EKCCVebwZg6m5tskHJ
 EllHRXNsaUOdKhcBHWCHIAW6u9n8jD0bp4B3sGfrAAV+XnaceNhMx9l6o7SEM+Jb15GTqimCpxq
 Ra1DvpUm52OeG3fMhMm5XbJcFaNIlFMUtocZ46Qq5A2TA==

Hello Ilpo,

Thank you for the review. I've addressed your comments to patches 2/3
and 3/3 in v5.

> Is it legal to have a non-monotonous curve? Should driver ensure it?

The firmware rejects non-monotonic curves on commit (CFCV),
and dasharo_curve_point_store() returns -EINVAL in such case.
I believe a driver-side check would be redundant. I'd be happy to add it
if you prefer so.

Link to v5: https://lore.kernel.org/platform-driver-x86/20261207064819.1981211-1-filip.golas@3mdeb.com/

Thanks,
Filip
