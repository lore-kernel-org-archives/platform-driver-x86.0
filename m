Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090155;
	b=dke3DSHpxVtLLJMBJ8gBhYw6CxPO4Kzflzy3TwYsJtvPVp5ZFbeP5ZpSERa1vnKV9/kv
	 S9nKiTzoYq3dHZIFAbn2ay0o/BsOShoqlR5lec10HtlFT+CQ/eLzKUABGUMIZ84deB+wv
	 KSL/6kCgxvPcSgWmmprJgM3LoVwo0tZCbL4zdWYEZH4DhK2MEEj3SXlQf8IEsrCRO3/Vq
	 R+Ztj45AJxUsSI61co//b3UBG+HpHGiNvzN60wm/iJLj2o6Rny1tkLJdkOAxAQSbZrsyq
	 I0BcoGxpWe3HbEiFfUVuU7dnXxHTFhh902jIkbLwFa90vA6iGZJfYbelDXTu3s762NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090155;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gU0eWLtWQeA0j9ADmLFeU0jpkEEdRsM8k1tQFuKoGpY=;
	b=D6yx7n1w/nnZjSUuJQf1isn7f5zkIC5HiF7hZCAmyBAyArlVMkQPfib7L1XqZ95WU2DG
	 +h58Tle5EuZoHGJnU/VUVkYFe/TAFE5yHTQccblb+lyyTuv01LBY1IbDeBZ9nlvLjrlo+
	 hI7rl8s8uB7LaK+KDzjMeEKaBdsixvb7V6HiV+7jAYb1QiU4K6jdJYWLgQfr1rO/qJCtd
	 adXtVCLZxP4vaNrEQwaPsx+lDkuzRS7EnRAOk4UII01xMDju10HloPng9C/SU+iLUGomn
	 PuEjbyEig98JK+MS7gWW/2G/ybiwjWRXf8HzFpyRR3+vT4FYb1ktL1Anmj5jqp8fu1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=QgHiK21M;
	arc=none smtp.remote-ip=31.44.14.19
Received: from forward503d.mail.yandex.net (forward503d.mail.yandex.net [31.44.14.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83FD606A31A;
	Sat, 12 Dec 2026 15:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=QgHiK21M
Received: from mail-nwsmtp-smtp-production-main-48 (mail-nwsmtp-smtp-production-main-48.yp-c.yandex.net)
	by forward503d.mail.yandex.net (postfix) with ESMTPS id DB055100015;
	Sat, 12 Dec 2026 18:42:31 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-48 with ESMTPSA id SgXjd4fcYGk0-NClJHRj2;
	Sat, 12 Dec 2026 18:42:31 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797090151; bh=gU0eWLtWQeA0j9ADmLFeU0jpkEEdRsM8k1tQFuKoGpY=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=QgHiK21MCn1tulGTHVjT93lYYqfomP3vHkFP1dczINU4kTadXPNGpUD/Gims5r3Mi
	 xw1SDENpFsTy4clJl4fItQDxks5EOQ/AuQo5cQiR+dN4DXU9rEgsJye7l/xRFyZ9Ts
	 rJpSkD24uzLMMfG3ZAd02zZuf8JieQrzu65f5nZ8=
Authentication-Results: mail-nwsmtp-smtp-production-main-48; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Eren =?utf-8?q?=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>,
 Fuwei Xie <12313607@mail.sustech.edu.cn>,
 Nikita Dubrovskih <testname142@gmail.com>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, Denis Yakovlev <mfthesun@vivaldi.net>
Subject: Re: [PATCH v4 4/4] hwmon: honor-fmi: add DRA-XX fan support
Date: Sat, 12 Dec 2026 18:42:28 +0300
Message-ID: <179709014840.312641.1929789301930789029@mfthesun.ru>
In-Reply-To: <7R5ltgz5XZqheW73vl333rd2Mz-mmWBRJCQ_8buA-MyxEiSeNQpKEZhpYxgue0LjrGLA4YyfqnJbwD3ApKTzGtlB7vHkCXAyocS-ITJW5mA=@protonmail.com>
References: <0cf34113373c343b2e68164997230b5e@vivaldi.net> <7R5ltgz5XZqheW73vl333rd2Mz-mmWBRJCQ_8buA-MyxEiSeNQpKEZhpYxgue0LjrGLA4YyfqnJbwD3ApKTzGtlB7vHkCXAyocS-ITJW5mA=@protonmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Eren,

Thank you for testing the driver on the MateBook 16. The paired comparison
with the EC fan registers and the unload/reload test are very useful. It is
good to know that the direct \GFNS interface also works on CREM-WXX9.
A separate DMI patch after the DRA-XX one is applied sounds good.

v5 adds DRA-XX to Documentation/hwmon/honor-fmi.rst and includes Nikita
in Cc.

You were also right about the transport problem. The standalone messages
were produced by Vivaldi Webmail after an SMTP rate limit, which broke
threading and made them unsuitable for b4 or git am. Please disregard them.
The complete v5 series has now been sent with git send-email with proper
threading.

Thanks,
Denis
