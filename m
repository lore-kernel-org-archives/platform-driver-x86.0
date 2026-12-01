Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136141;
	b=HrkIJGwOzPi+pOuFQ1JvBfxZsEBCX/gUeRSV6RTDN+TNqS1jZcqTGHGmB0ZcPRI2KryR
	 DjkC7unW3HngekxWPzGOGNpJsOhG4wMVgPIifRN+eVzft55dpDrpnthv3DnRJkCRJffw1
	 BeIOG7NnYGSzSSNtOyfEwmfheBOMn8Yt16NFDrodiN3NNmWJMT7i3+ZHLCOVVoA5RScPX
	 SUNqKDMUHFNSsxAayT0B6bBrIAckvUhsoi9v+3mAKaQk3nOnsvIEQp5B+YsqVDarqJ8Wj
	 b4Sll7+g58pFT28fDtItUgiJTsUCzT4Oqec8Sw7x1J5KfcXt0Ly3XdqdUDs8I0QnzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136141;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=06NKNtVyTLj0zX3kYhee+zdas8wElAvEGwCyah2GnCQ=;
	b=ncUXmad+fAv8uCZic0JlNT/omP9nQOprF7fpiaONzFv4YlMMvwGhe4hA+aJ1+SPclTXk
	 bZSGIWUpW1Vve+vS2nfreT0P7ux6rA16Hyi5zSL8HeX2eYptCrcps0+6I0SrfoMjPLuLQ
	 R9Dn3p2KQR1Cj9GVKzFX9nM0lG1lECRYEebrktOoTqJhMEjROq62GxK6IOgPOUrHFMsOG
	 BCRk1cVOwiyhr3CIyKSnypo9H+KLOTJpV8ihQziaYlfAhlSyUaXslazx50bUG1LhiK7iG
	 IlEAWRBouUoDfl+kPkyqHjdyk3ioliz+ONAYUhIoU8ek++Gvagb4AbcBMQ7cam2wGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=aOKw21rv;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8697606A320;
	Tue,  1 Dec 2026 14:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8697606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=aOKw21rv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796136082;
	bh=06NKNtVyTLj0zX3kYhee+zdas8wElAvEGwCyah2GnCQ=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=aOKw21rvaH+/6H+BzslZiblVpl18NuNNrrY7gkJEQB3QHTdhB+a5PrCYo+QVWrSzq
	 sL7mKQh2thB/xYNRtaCwNk0nLiG8BHbDP02Uwd2t6tfxp5X38LMWg69y11ollmSfNC
	 LNxR1SSxSGvzq1Tk6QXrhLm4am8d3k3tlX/By5Q8=
X-QQ-mid: zesmtpip3t1796136080t2ea29efb
X-QQ-Originating-IP: 5bwETyDm/qR4aTmVrupz+4674I5pR/GLz1OoQ8V4zTM=
Received: from sakura-NbF-XX.sustech.edu.cn ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 22:41:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8856613519159457149
EX-QQ-RecipientCnt: 8
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v5 0/3] platform/x86: huawei-wmi: expose native firmware power profiles
Date: Tue,  1 Dec 2026 22:41:11 +0800
Message-ID: <C155DF63B372E25F+20261201144116.357623-1-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Ma+A2HZKKIKoCyIKUUuguFOySx8zWwBKtGtFF24vGYIqJlgPdCcaeGpu
	y1iaNjTRRdz4qgFafqjSNdsZqIlIyxcRLxloQq2zliZEdfBS3d88i8tnzbCUxXDi/J7JFDC
	y7pSTFRpzh/zitLFlCOSWV0JeINDRNN3K3yvSi3qYJPEuIEh4bB2OM7ZlNRIiwKwQjWU1UX
	xonXyQC7tHt9juuLCWRIB9Kj6CIXNxH8IH3UHfgph/8XOe24wv7xCYpHqiEFvRFIcO4nW08
	7D/mFaetycDUVFYL9j1tDUv5evtS0JjjZ2JJYTYYJd4KMTyXY/DNURWhiixrv7tL5MBhR07
	6FbouGLN+stHYOJdDg9zcFKafDG34hgbZuxnFF06NcxhRonwgaHXuwzdfkJ4RG5k+ULoeP7
	sMLIklbkCky1wIPAwq3H4oAWy/8OCu8dQRbV0q3iApbCgJTiXyNvqtMifLi5Hboe2INuKe1
	9YgsvzGw4KYDTzmu/yIMzxpTZhnYR9QfKW78yDH1Xzk11DpX/r3JHmG4vQVM/bHbl0RZB3T
	IyRCG2/NLTxBIr1kW9keciZrevb5/Fw9yhk0ijtRRztij4R5XjqHF3+srPYEWCtGqeDtKLY
	CNGCuQoMfb4/Qrx9juiJltbbcdn61efv0AP4M4KVe1ZNrWZOEiuImQkFrKT0XJAOqL/tCLX
	KqLAFOZGT9ref7ZdL8d8UD+ACfHL5uG4cl2IVRlLhjtpekte3X6xj8aWpyN+3WiqVQyqVOL
	u8Ttmb5opmq9R66+pOGw8HOrYNts/Il1hOImf84fzzrQl69o8bhqYFS4DITFazQvi4t+MJ/
	W2q7UKu96lwTLw1S6K+ndZih7h6mblmFerC22jyFmfIXMtItA3zPFc8RL0p6qnTjAecnddb
	svW9gohfxKBuemgGdQaB/8uBfyI6DCI0Eote9eSix86vF5/d7esL0YLP2VI16JZh7uBFiD8
	b6VFSwUV1vtPrwD6ilXee3hDeesKSY+uRAENbJdGQ0Mrh3so2VzWKY8az/cTH1KtEcrbAPp
	22K1TX0Ngi07McK/+MYVn7+HAQWgs=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Hi Ilpo, Hans, Armin, Eren and Zheng,

I am truly sorry for the v4 series. It was badly split: 1/5 cleaned up
code that 3/5 replaced, and 2/5 introduced an intermediate
platform-device path that 5/5 removed. I wasted your time reviewing
code that did not survive, and Armin was asked about a design that was
already gone by the end of the series. I should have caught this before
posting; that was my mistake, and I am sorry.

Armin, the v4 pdev question is moot: the final v4 tree already had no
legacy_pdev, and the new three-patch repack has no such intermediate
state in any commit. No need to look at it anymore.

This is v5. It exposes the firmware's balanced and performance modes
through platform_profile, binds the WMI method, hotkey and optional
key-data devices, and keeps the existing platform sysfs paths.

1. What changed since v4

   I fixed the order in this repack: hotkeys first, the HWMI method and
   sized interface second, and platform_profile last. Each commit is a
   coherent step.

   - The old decoder cleanup is not a separate patch. The sized
     interface patch replaces that code directly.
   - The method patch uses wmidev_invoke_method(), names the result
     data size, the battery threshold pair and the Fn Lock wire values,
     and keeps each reply for one attempt.
   - Profile event handling is added after the hotkey path, in
     input_notify, instead of adding a temporary hook to process_key.

2. Base and related change

   This is based on c339f4010dea. Eren's charge-mode series also changes
   the battery helpers; I will rebase after that fix lands, as discussed
   in the charge-mode thread.

3. AI assistance

   OpenAI Codex helped me with the code and drafting.

Thanks,
Fuwei

Fuwei Xie (3):
  platform/x86: huawei-wmi: bind hotkeys and key data on the WMI bus
  platform/x86: huawei-wmi: use the bound HWMI device for laptop
    controls
  platform/x86: huawei-wmi: expose native firmware power profiles

 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 804 ++++++++++++++++++------------
 2 files changed, 488 insertions(+), 317 deletions(-)


base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
-- 
2.55.0
