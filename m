Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404769;
	b=cmarIKPnlPIJ0Ya76nS7gc0+p6D2OhzLLM1OxuE4gOdYPlSFags8R6FCS5SG1QTWlDTI
	 naSI0sIGUjxrx0pL3jMgd+uL/bI8ixit0JcM70vA9FNvcwWdZ0jPkmQ/wKRkhFoM2RQrt
	 i9gnStymIWWtXgmXsxI0VgHFgoUcR5/duwcjfsj9x/hlDl2o2MoUGiL5mcHIZsq1f0AH/
	 VoVQtOnH+I91Sq7Gu89blYU6SwdjA+lw+bfyqUYuzP8pRepV9fkNPkyNVQfassYUjQNBd
	 K12wHJuYTC0sNitOS7thamgL4vrqUPZ2RlSkJJJMwqtbpQiseBLgMAqHO/gD8oZQiEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404769;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Fc39GQr/sgYRjSzVZGO30czH9dh/xS9elsOYv1MMIHI=;
	b=LMt6cCUfblCTxYBOYe55+8MNtDCDivVWZoT3r+Ev8XH0IffXLwarO3+Bd0t2XlHFf71P
	 OoSAmKSHhDt6Jy6SM1DGpLZkhEMt7EY9M7uLSBh0PrRDcuLHlVrkCv/BvUpTSYskzPzRL
	 ZGaZi2ePx51Hc21kCoKRCs9Stq3NNJ0lllNPARQKy4Ya6rPcRCav+StsIKHLUj/asmgLh
	 SzeyDUh0Wfv99ibVzvUjMcLsuTlnln01hfJ7uZrXwzxUenIP3BRw2NLsz+C60J0kgfanH
	 KjLswYsc6rhXDZ8UGstVPaO7jjuzOd04d+ZWa0LGEGC36MB0VsQ9K5qUpBDZWnMcl3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qLr3hZA6;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B1E606A31D;
	Wed, 16 Dec 2026 07:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qLr3hZA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797404765; x=1797663965;
	bh=Fc39GQr/sgYRjSzVZGO30czH9dh/xS9elsOYv1MMIHI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qLr3hZA6yd/03iYF48ueOvrUP5BcU+ZoJZ/ybm9wax4vMBZoDYBzHk8Gg8E9tLbS2
	 2UtAzj8HDABGzDOygQShlECaSD3l9KhWYQ9MkqFuClQxyx5btAkmH1Tq+rRs75c6aG
	 52Np9SnjlDwApFF5Y83LHQg7i0zW6UwC+gsktwLgNcmgOseXBtbzfjE7Dzfj+k5HhP
	 b2hYXgia+8NXAfFwrNrYYAsUPWgTLSkgURqmXuwQnHTs7jO45QxbpHXjDAe4awITaU
	 fZ076L/67hnbYvkC+O8sBHH2HDt3Zc5oj7oWjMtkKnNJrmtKlwbCYOXafz4T5XB7ni
	 Y7eQ/Qn0AWSTQ==
Date: Wed, 16 Dec 2026 07:06:00 +0000
To: Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>, "12313607@mail.sustech.edu.cn" <12313607@mail.sustech.edu.cn>, "denis@mfthesun.ru" <denis@mfthesun.ru>, "cian.ruane1@gmail.com" <cian.ruane1@gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Message-ID: <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: abd01d72b0a6bdf83aa91d81552de2e292330b8b
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Christoph,

A few of these overlap with work already on the list, so some pointers
before you do a v2:

1/5: The symptom looks like the one  my charge-mode patch fixes on the
MateBook 16 (CREM-WXX9) [1]. There, the driver's 0/100 ends up as 0/0
in \SBTT, which puts the EC into charge mode 4 ("smart charge"). The EC
then ignores the thresholds, but \GBTT keeps returning the old ones. v2
writes through \SBCM in mode 1 instead and reports 0/100 when the EC is
in a mode that ignores the thresholds.

The CREF-XX ACPI dump on  linuxhw [5] has \GBCM/\SBCM too (same HWMI
functions and argument layout), but they go through a different EC
interface than on CREM, so I can't say whether v2 works there. It
doesn't need a DMI entry, so it should bind on your machine as is.
Could you give it a try? The raw \GBCM reply before and after
disabling the limit with the in-tree driver would help too (as root):

  echo 0x1603 > /sys/kernel/debug/huawei-wmi/arg
  cat /sys/kernel/debug/huawei-wmi/call

2/5: Cian Ruane's keyboard backlight patch for the MateBook X Pro uses
the same \GLIV/\SLIV commands and was applied to review-ilpo-next on
Dec 14 [2]. Your \GLIV returns the level in percent, though, so the
read side would need a per-model decode on top of it, plus your i8042
part. Your base predates that commit, so 2/5 needs a rebase either way.

3/5: For the \GFNS fan speeds, the honor-fmi hwmon driver has been the
route so far: Denis Yakovlev's series adds DRA-XX to it, with Guenter's
ack [3]. I tested it on CREM-WXX9 with an extra DMI entry, and CREF-XX
could be added there the same way.

4/5: Fuwei Xie's v5 [4], which  I co-developed, does the same
\GTUB/\STUB profile with capability detection instead of a DMI quirk,
and also handles 0x2a6 and re-reads the mode on resume. It has been
tested on CREM-WXX9, HONOR FMB-P and DRA-XX (Denis reported one issue
with mode 3 that still needs a fix). A test on CREF-XX would be very
welcome.

5/5 doesn't overlap with anything I know of.

[1] https://lore.kernel.org/all/20261214-huawei-wmi-charge-mode-v2-1-b8d474=
b25711@protonmail.com/
[2] https://lore.kernel.org/all/20261026131720.9885-1-cian.ruane1@gmail.com=
/
[3] https://lore.kernel.org/all/20261216053053.22756-6-denis@mfthesun.ru/
[4] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-12=
313607@mail.sustech.edu.cn/
[5] https://github.com/linuxhw/ACPI/tree/master/Notebook/HUAWEI/CREF-XX

Thanks,
Eren

