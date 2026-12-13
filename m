Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166053;
	b=CtV5yko2VrwyL2h4B68mAC9Vqm1ciWPyihhaLrYx4/PyABPmWsznxzgpIRiZq142/vTC
	 KGU0jjgYq2G3a3UH3LNqfWq7eY/QxPwhoPXb4yJ04OstUsmZfQjioSGfJA4/DShwIlSO5
	 lmvGjSDx1K/u4d29WJcTFJUPyaOKB9NiPn2selhCVejcHBbdvmm8KxzTYvH+40uCap95n
	 J36lSDZDRLqwh958MdNWD6uSuqDNr6fJkRgPNp0kS2ms/T1K1gYamwUmEquglAzdFgNLS
	 tnQVas5iOO5twcVwLlBr+g7fjXZt9hz0wmsttPwioCfXu3w0k8wZaQ09xyuL0gbrn5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
	b=t/vRXLKs4iV4R2RF0ydyFfXm34+KxZD9Rr6RqpbIexTZXdMXNDLhnfw5wWzTrPp65+RI
	 8NsImzzZdPk8AcUm82ttlC9gNI9lxrK9OWcvIfGBon1rIqm1X19KcFcWIF76I+FOn2qo3
	 4dctQeuYoEOML5FMEgTIjFlVAKH0Kd4YclDGTo+yHSY9d4nxAUZixqyBn+TQ2VXT5h3tH
	 ot1p0CAxFjWAJqQhdIl4+vSmitzNWaWRz1J79wYGOGrQW31xXwIEfdo+fngmeP12PT06x
	 AtjsMTOtNgn7LUKEn+lgKQH6G/3A7NXzRp88ee2gMhzFNj8vziwr6Sd6nzwS2fomPiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5A7606A33F
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B5A7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c336eab8so2192837eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166052; x=1797770852; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=BrMAyP1SXRVtaHfUYVBf0zBp/4emfPjy9TvPXs0dH6QrFJXEohKbl7U1fgELFApf/K
         l7ktqLXs+2FEJQjVcwwRQNNvKve1uvRhIUA1YhM6z4yBFlvK5L9oMiIh5d1xF3HN1H3Z
         PPJSebyZ4p0bqT+FheTkFbi0UYyML34XBM0xcmXpvAIyQCw+Hw7C7rS9BAFC+p4fUUoo
         WxtZLB/LPB1V5RunnJhR+rhnDUcP+xnsjckfU6Vsfkwap/UknaM0DSkPW92fsxV5QvHi
         OS5J6TeJGLzRDKAEHtgtqwUMlSob8BsV2t56G85NMyu1sXry2FZ8PGOwsc4azudYccpn
         A5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166052; x=1797770852;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=rsC5UaLzdzcJMp/C6GgqCRZhwdEsCBP9xCfaH6PVHf1g2xzIVY1ac9urZ9VnrazgSg
         /iPCpezsTHneFAHRsNSrG9QhGJ2AOvw84iKhOJmgm+CW2YUxSQDNMdKg7uDt68pd4rM7
         wpzbi5D7DYX0aFHinCqhDcqOu8B7S6S8fcgZ8RA2hWJ5mx8tmbEvdCAydjOSynMmJIMO
         h0HpCv7HsYeMZKkVPlm0O+lF+AP3qpran8feFHdiDBCZOvyPV7QRy5MQWTGb5Dt2qma9
         BdhvbS4XbwJ+3zZzsYQiBSlfsK5X5NVala6KEQ1UpA8RiOmYmVU+Z05lnjh3Srp5VZvw
         EG0g==
X-Forwarded-Encrypted: i=1; AL+hErFyVErw2ZBrbBHcYQBBJjhIa9Xf8lDgaI4CBS82WgS54DqDOd2f696IJSqV/nJIjgxtxIBbd09+ZW67VnGJ+z2t2B+p@vger.kernel.org
X-Gm-Message-State: APuU4Z8sfvyCzUtOCW/b+wOUSw9XBMKgjbXiKP32qBHi2FCJrCTQB3g2
	3dCwEHpEArAYDgzEw5loToJ5emEQ8TMmwpUFjrne8hR63HaiP+7AKLkB
X-Gm-Gg: AZFdTZf3DaKs+4dP/PCMvJQzv1BeDTzMTtW/ErxojAu/a/Eit8FN44TZY3QuZ2rx7/6
	fLmW9U2mhKBc7tXLltoHinofMbSD7ac6vrDkyYB1mGfHt3toZ62twz+QuPT6tvokt81zkdenDe4
	K4G/O58+zMIbiVLGJqv/aLJ4he4ulEjJV9CuH9vs483c1Qnl2LRaNhr2lZmwChfYfQaIBNbrVK6
	EfnDqS56ftl5zgLA2URsEmooPeNKwV7kI9unNM4URJKtEABGEYXKvT210jfudUztga9EqSVwweb
	+LKdViqNkRF7zOrbDlb9X1pcWIF0Mcxmyr6EPNCwaidchcm7dMfUP30vKXy+vkS396/nN9nCkAg
	klf2p1dkklhG2qum/SEhjUiBVzub61DTKtyEEmT8JFxAk+UDS+qxinIXK5XDd+fKhDD4G85byuj
	2aJ8knYtp38R1glEtJjiHCzI1tnu0/gcK+XFs4CpDmmS5E1dYlSFZbwUVo5Xl55s9Nh0OaC1Shm
	feIvcjEkkGpBS0b+XPlAjfWJnYpfbJutzSb4XErUVraJN3U3ky4N7mP09y192M5S9poY5ELYfaO
	BPQCm5NZCNEm/83nxHw9aBvdQQhOatVTbV0egGQXx1ydowFosmipv/XgZxIYApPMRr/wYerlAOI
	ql8s0UZsXdBjvetC8DsX8+S+HQ3QvM59vmdY=
X-Received: by 2002:a05:701a:698d:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b6216c00f8mr3530883c88.20.1797166052087;
        Sun, 13 Dec 2026 04:47:32 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:31 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB events per connector
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.13724476436304219675@gmail.com>
In-Reply-To: <179708174101.96393.7071592579081158475.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-4-getfeus@gmail.com>
 <179708174101.96393.7071592579081158475.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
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

Hi Pengyu,

Thanks for explaining how the first USB event was used to confirm
that PAN notifications were enabled.

> We need one usb event only, then the fallback is
> retired.

I went back to a November 24 trace from a pre-v5 test kernel on my
MateBook E Go. With a USB-C to HDMI cable, I saw this sequence on the
same right-hand port in one boot (seconds since boot, hex bytes).

  426.140  USB event 0x22
  426.144  0xd3 read    port_updt=02  port data=09/19  HPD high
  455.891  connector change (0x21), unplug
  457.919  fallback     port_updt=02  port data=02/00  HPD low
  508.789  connector change (0x21), replug
  510.815  fallback     port_updt=02  port data=09/19  HPD high

The driver saw no further 0x22 in that interval. I can't tell where
the notifications went missing. Retiring the fallback after the first
0x22 would have skipped both reads. That's why I'd keep it available
for later connector changes and cancel only the pending check for the
port handled by a USB event. I agree this deserves a short comment.

> If the port is already in queue, should we refresh/stack the ddl for
> the same port?

v5 keeps one work item per port. A new change on that port moves the
deadline to two seconds after the latest change, to give its USB event
time to arrive. Repeated changes could keep postponing the read.
The trace above doesn't settle whether we should extend the deadline.
Would you prefer to keep the first deadline when a check is pending?

Best regards,
Lee Youngjoon
