Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.172.139.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523852;
	b=Q+eqBkbwX+34lDPsvDJrcbI93oMuVr2tx4IXXabyI8TxX/7EtseMfJnrGBapv6b4aWLs
	 eJG7YKSf5sg/ld+iqOhD9aJ48TK62e0m1czxIEYzWeGW+C47ETxQZe3LCf4wMS3b/UgyE
	 qoIb8PGYWxMmtNOcHDr0jg3dQz1LzlfhpYbt2kut0qqNt5euty10AlvRSsD+cAzWLDOev
	 ksz0o9bVM8KLnsY8uuMXSWC6dYwp6vUu9JiRtDvpKuIpdj/8sUXIvwz7LRb13EqRCN/EO
	 dgnTiloJux0H4z07e3KiwbT2BZva0vIW21HXQEVHM5uJ/fhjCXmTfRDh1XFYhvpiqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523852;
	h=DMARC-Filter:Received:X-Originating-IP:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=TGk84+ZeGbFiZ31dY94QlWOVBadHbwghcLtrXbZeA3I=;
	b=MdGMhavTNFGZni5EwS8iVPMpLn2VD+LRk57Qot5vlSXaBrkf2uOaKQs4ARNz/ZyW01nv
	 QbFsityIFMwV31Kfuf5qD3j34nVtjiD9Ho4hcdLa67J43EsZOUpA+fpbjLmhnV8Okx4kb
	 07nu7yl3ktmUABWr1pRFHu/DnCdLif3Ph1yY5VMfbhM1qJ5FfPUV8zKs7tPOhJVBUjzxh
	 J6Cm2nUsoW4HVzKZKDUvipLyBHVezMVXVlyf69mfK2sl4yC+HuSEBvaKsZ2WTw3Ff+aCG
	 54zObh2TVR5yjTvEiojNCw1ZDeMHWK0qhAznwnUALobcseljnZKl2ndB+es8XOvbOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hana.im;
	spf=pass smtp.mailfrom=hana.im;
	dkim=pass header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=K700mTts;
	arc=none smtp.remote-ip=23.172.139.232
Received: from mail-139-mta232.mxyeet.net (mail-139-mta232.mxyeet.net [23.172.139.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F3D606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 05:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hana.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hana.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hana.im header.i=@hana.im header.a=rsa-sha256 header.s=fb8DECAB367D45E8C header.b=K700mTts
Received: from eu1.workspace.org ([193.108.130.81] eu1.workspace.org)
 (Authenticated sender: smartermail.eu1@mxyeet.net)
 by mail-139-mta232.mxyeet.net (MailFilter Outbound) with ESMTPSA id 1a2c05fd4d1000dd64.01b
 for <platform-driver-x86@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 05:57:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=hana.im; s=fb8DECAB367D45E8C;
	c=relaxed/relaxed; t=1798523835;
	h=from:to:subject:mime-version:date:message-id;
	bh=TGk84+ZeGbFiZ31dY94QlWOVBadHbwghcLtrXbZeA3I=;
	b=K700mTts7OcxhhM6cEj7cxeSwOSlMIlV/yBjfHyMfn8tWYjrC9Nz6gKkEuFX3+QKe42cyMkYfUj
	ieoOJDpRFvUkSL8hGQZGphF8sFBPdTWggv/ul5fptl5C6BXSjEwMqEz8tftZIIhfNpOAoZJ+4F2Ak
	Xx0TXWeYFAsY6A/8M7hFhre194OaygH9db4r6RvBg0LHu/wsMcogNpJBqYlg4tbNs+MqDHt4aGglu
	RzzC+HJV4DJXbtXLvOUAIJ50Opbi7lBMtmO3nsYBN6RLJS21kd1xdZBxhYdjec6/EM0vRJqoBFc9l
	w746QPZxTn5aEzOKZ3To08zRpUCzRzlH9blw==
Message-ID: <17b71cd0-a553-4e66-bd55-fe4d2a4b31be@hana.im>
Date: Tue, 29 Dec 2026 13:54:33 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bitland-mifs-wmi: battery charge limit (command 0x10) on Xiaomi
 models
To: Anton Karasev <uselessfire@gmail.com>, qby140326@gmail.com,
 ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, sre@kernel.org, W_Armin@gmx.de, chris@miget.com,
 matias.civadda2342001@gmail.com, kento@kekto.ru, ilya.gladyshev@linux.dev,
 ericted8810@gmail.com, btx342@gmail.com, wleizc7319@gmail.com,
 wolf109909@outlook.com, vlku.milos.fun@gmail.com, i@rsplwe.com,
 bozhenpeng93@gmail.com, martiya.ar@gmail.com, aleksejirlik@gmail.com,
 zsanya322@gmail.com, nika@nikableh.moe, atomicus.xyz@gmail.com,
 1836949523@qq.com, jaojame6@gmail.com
References: <20261008-xiaomi-charge-limit-0x10-uselessfire@gmail.com>
From: LTSlw <ltslw@hana.im>
In-Reply-To: <20261008-xiaomi-charge-limit-0x10-uselessfire@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Anton,

On Thu, Oct 08, 2026, Anton Karasev wrote:

 > From anyone else, the part of WMAA that handles 0x10, or just
 > the model and BIOS version, would help [...]

On my REDMI Book Pro 16 2026 (TM2425), command 0x10/2 supports
charge thresholds from 40% to 90% in 10% increments. Code 4 writes
0x5A (90%) to EC offset 0xA7.

     DMI:     XIAOMI / REDMI Book Pro 16 2026
     Board:   TM2425 (V24D1)
     BIOS:    RMAPT6B0P0909 (05/22/2026)
     CPU:     Intel Core Ultra X7 358H
     Kernel:  7.3.11-zen1-2-zen

ACPI implementation
-------------------

The relevant method is \_SB.PC00.WMID.WMAA in SSDT25. The EC fields
are defined in the DSDT under \_SB.PC00.LPCB.Q_EC:

     OperationRegion (ERAM, SystemMemory, 0xFE0B0300, 0x0100)

SET 0x10/2 sets bit 0 of LONL (0xA4) and writes the threshold in
percent to HBDA (0xA7). Code 0 clears bit 0 and writes 100 to HBDA.

GET 0x10/2 returns 0 if bit 0 of LONL is clear. Otherwise, it maps
HBDA back to the corresponding level code.

     Code    Limit       HBDA
     0       disabled    0x64 (100)
     1       80%         0x50
     4       90%         0x5A
     5       70%         0x46
     6       60%         0x3C
     7       50%         0x32
     8       40%         0x28

According to the AML, unsupported codes leave both fields unchanged
and return an all-zero buffer. I did not test these on the hardware.

Hardware testing
----------------

I used acpi_call to invoke WMAA and read the EC fields directly.
With AC connected and the battery at 80%, I successfully set and
read back all seven settings in the following order:

     80% -> 90% -> 70% -> 60% -> 50% -> 40% -> disabled -> 80%

As on your TM2309, every SET reply contained only the return code
(00 80), with the remaining 30 bytes zero.

HBDA and the GET reply reflected the new setting immediately after
SET returned. On every transition, AFBC (0xA5) still held the
previous value at the first sample and matched HBDA by the next
sample, about 250 ms later.

I found no explicit writes to AFBC in the ACPI tables.

WMAA only modifies bit 0 of LONL, but bits 4 and 5 appear to be
updated asynchronously by the EC:

     Transition       Before    After SET    ~250 ms later
     80% -> 90%        0x31        0x31          0x21
     90% -> 70%        0x21        0x21          0x31
     40% -> disabled   0x31        0x30          0x00
     disabled -> 80%   0x00        0x01          0x31

LONL remained at 0x31 when lowering the threshold from 70% to 40%.

Raising the limit to 90% resumed charging, and lowering it to 70%
stopped charging. In both cases, BAT0/status changed between the
500 ms and 1 s samples.

The charge limit did not survive a reboot on my machine. I suspect
Xiaomi's PC Manager may reapply the setting on Windows, but I have
not verified this.

Other GET subcommands
---------------------

     0x10/1  returns SOH1
     0x10/3  returns 1 if ADPW < 100, otherwise 0
     0x10/4  reads SCOB
     0x10/5  maps OFBI values 0, 1, 2 to 2, 0, 1 respectively
     0x10/6  returns ADPW directly

I used ChatGPT to help analyze the ACPI tables, write the test
script and prepare this report. I ran all hardware tests myself.

I can provide the full ACPI dump and test logs off-list if useful.
I'd also be happy to test patches for this model.

Best regards,
LTSlw

