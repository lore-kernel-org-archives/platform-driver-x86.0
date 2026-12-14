Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235281;
	b=hjYEC/53kuTfd4xrCPdfp08DBb33d65HVSKKogKCbZc5a+/Joe7+MFIaL1RiaFTGXCUX
	 QkswaKv1vm5rw2Vg8Usd+WCbc2T16aBqRzOk5W8WGE9VkoX+zrbimnZiZSeygWtLUEHEA
	 FhqpOkdjRx99toGe0JT80CpEkJbjSJ8SwmCBPbM/g05s4Dw1ysz6M/TN00vl+ncMQAf+R
	 oWI3UWSL+6J0RnxXBEI0fzVh8hTbmAQ+5g1XCMtL5mzR5jqonwe/OUWd760BIsemla2Tp
	 wF5VyO7d5jQKbN7KHjQEqI5oPs7JMU8PML3rJ861GUkX9dLvsnYgAtZ54iCtV+l51Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Developer-Signature:
	 X-Developer-Key;
	bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
	b=3mPhKgFe52PL0KtvIZRoxmCG/X25oBKI49yr20QM6n3C16a+mv75GOf/ULLV7R0D5gno
	 vBYJJFxbd+oVtWoKlz2AH/Ejyz0FT963yTJ/f8J1WwLAdFgWksFNve0/weRs8GE61vos9
	 FgQX5Zinpunz8P5+4NJvbMXSMh667tLNiRQ3aiW1uwNE0eTqoSTfUpi2dMH8UPL8nZrnn
	 6GuGugTFjD/lhHba6BzccP4yJMwqPvhF7AqOunsYF6pfIIdMBx3wx6e5xpxuSOr+xhmzE
	 xnDNcN24d+gU+luneIs0Q0yH8XUdKoPcA3kiXyEJH/U9Z+4Zt5ynZhUiCuVlhLavAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39ABF606A329
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39ABF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso332766eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 00:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235280; x=1797840080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=xWYNibtsnoc2zEaboIIfFpf7AYRM1HVWzRa0tiA9p/NzyvVERzaLMxVxNxdEOw9gyS
         Eo3gzZf5uTmzArtuxVjpxhEqjw/A6X8DAKCDyDbxqi6nsYUYfrKgTNSNcGBpJNj9ibev
         yOjqWjeS7XVhb2Uv8VazrcDezxDYWaM6FATtAb/Iy6JRcFvwdN4sMS/VAGgidDOlvCzt
         VeX5vlIcoVWhA3+ZoCAfkSJbg/ynSlVtHIUflPAqsCMmVljUFDJ+BtmJeb2Vs2waQ6mX
         w33qz/xto5j6CU4t9jO/UrReuMXbuALLF3I7KmxI9YjTpB2wHtiUwcI1XOO8P27SCYfd
         dggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235280; x=1797840080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=sABUWki65tsBMaPWd1SjpyBBeGoD1F0xd7nQ0gkWECu4cJyh/HQwLXenVWcnOKev+2
         kMM3htGtsJjnJEkcv5rtLuhvj46FokDIeB8/TtPrQwJCz0qNRru5pUQXivvBBwYzTi5G
         zS47ChX1uZHSeD9dmZHnAdjDToKOilZ0KmG+Ou+5f7tt/byaVKIoc8u5c8RxheOUtB8Z
         AFm8E4/Wue9rOqwl5GHDFLIbrdL9HPniGR5PKn1T1G4m8h/3Mj2msVI+qh1gtmN8jMfb
         FzUu66uxMxWSyos2hA4AXxf6ZCRkiX3Mal/huDPbvZetZ80D7PrEUefuCU1H7rpOaube
         TlYw==
X-Gm-Message-State: APuU4Z8fWA++vbT6VMGfqGANEtpWkRFuENvykEHgcz8JH6qephnXRMbs
	oECBk5qSgPuS/Y2v6vv5RgH2aTbMfIPh+mABo0O8OQ0+fv7ugcDazVB8
X-Gm-Gg: AZFdTZfO+Ra6FZA1gkuZ0ItxRIvM9+3PDY6fC1/ta4ZPV7koVlEfTjuOw7LTtZ/vg4A
	vDU+9YtrVcsXPFxhvTJU50dGMVaguYgiveLxQYg5V0Rel7MnwiQYxPoLcWUJ8vQrMqUEPxNpAAr
	LvxwtUG9+APoeJFgWbjoDMquFk222bhIhm4LBdUFlkK5GUlly5lYI8owlx1uS3h2syTWI2QJhMy
	u5UP87z5oD3frpgoy1pZaScXs/BNu7MYAb9XoslBF51Q+oh1q9CmT3/KLz2tMyYeCouYvHHFFW8
	cfMXsCEzd+e5II9qpDOaEL3/KJOOFRS8NQ125yvek0z3v3ALnlB9+CjSrL1Mm7HDVJAKs0DgKeL
	WmYExInGjHX5DwZ/vbejos/L220UZP4MXZkHEG7M6cFOzbDFw8pMfK8pq+WQQ8xOn1TZCBb7RjY
	rmRx+QraiVA9i4PPPLstNoIFjX54j8euL2DduDDeIGx7WyPoBXdj2DgrexcGwREh1j7OWIJiIww
	vTq3nG9mHTuiQ4gzXg0JvWxu4Bqp6UZ1it/OHTwQplGgrzZnmsWd9BKrBii8nWU7x0dSAtmcaLt
	bb0Lt8cmcJkVtFamuheZFEbh9uuLoSciz8UHpHMgv3D+mx3XWpegaBx+5VcmolR3mrnid5+hIHV
	pdiWhPzyLp/98EZh8fdXopMAcaIEkXu47jdQGEljaVTQlnfcpT1vH
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr7378193eec.10.1797235280179;
        Mon, 14 Dec 2026 00:01:20 -0800 (PST)
Received: from [10.54.241.192] ([108.241.87.207])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm23375514eec.11.2026.12.14.00.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:01:19 -0800 (PST)
From: Ziqiang Xia <xiazq123666@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v3 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Date: Mon, 14 Dec 2026 00:01:14 -0800
Message-Id: <20261214-emdoor-intel-wmi-v3-ping1-e7ee684ce5e0@gmail.com>
In-Reply-To: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
References: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
X-Mailer: b4 0.16.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235276; l=121;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
 b=wxLtN9g5untrJ+U/MOFop95fLmmxuCKgP7ZQk6d7USgOTSCg6l3nr15Q80h5t76WxiUZEzMXR
 ZM7fIuqhXx2AH07aYm756mGkGTIfH1N+4VhEUtdKVrqFFYHUuA20pFI
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=

Hi all,

Gentle ping on this v3 series; please let me know if any further changes are needed.

Thanks,
Ziqiang Xia

