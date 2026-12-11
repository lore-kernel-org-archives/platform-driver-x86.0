Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979664;
	b=LqWJ+j5E6YDkyWY9X8exYdTIi4pY4ia+BgOSEgvoAEHDQpnghWxTzY1a2IABJ1Bv0nBD
	 9/w/P2YcWmWm7/+6i+t5pl2Qufd1n72gM7EvCtMiboYgjspKee4jHIG+2GbNAeCpHXY0T
	 mGqX4s35ktPAM0cgHyp4SFgHH0HD2stGpItlhQyHefBh/TT+u1qi+rjd4UZM7Gm5BhIFP
	 lzcMOABX8p+PnecWTAI9goFYYdWqYCospD7ERw/Kk6uuPIT/j30PHVT9UwK5SpOfA0kMv
	 2ZedBOrpcjNcuPGL3vuD32A+dF+x4juCQDm/ozoBIgtC/NWKc6efVE/rVRL3UCVhCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
	b=mfJePo+2kX43mzofZ5JxLIWTCQqLEZrb4gky7GVWsAprXVvXiVlKaoWY+HIT5orHUsor
	 7S/QOkZNuGmGcvKJbpnT/Fx3KaIVPk/ALAf2u+f3u1QU+LXQBQaEcZYftOoIxmQaEyasO
	 SO8lm0H2V6p7w5XGOaJDWXsU3bcJ45ejXNBDUfMfguMx50NQUiKfYlZKxlbqWREBimyP7
	 VOA0Mpj9u8QUPfq8gHsOoVRAS9XyU0CwTvMK9AKlPZf6UK0UzVe21ucsUAVKxD41DG6wD
	 7v9Yf2P0IJYuSnOucTG3cRA7JTLCpKlGJcOR0yLY0DU7eQ4EStc2IKw9JatphLRL6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163DF606A682
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 09:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163DF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2dq1DRn
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso2726955ad.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 01:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979662; x=1797584462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=Z2dq1DRnVgwa8iPqp2YfzdcVJ1qPTaF3wHl5XyDqJIZ2+UK3ADIA9iiVpdaAr//vMd
         ZSxn4RuErYs+p/2vRBXFRUPD5356huRaqdcHv7V0Ft3BXp11WZ7+WSDvA6XqZ+YMuvTi
         H6BZJDC3mMzMPpR4gDPdXW8XC0sKpAeBvs6FkOhPGfbrj4pzzDbW3s0gou0f2cCKDTD1
         m+in5dkVD34t1IfjI6N20cx5gRKOjo6F1aufx2P4ErzPHZA2HeatSpSKOhn22E8/IF3Z
         TQOvFT64ucAPTxASVN1Q4Opjc48wZVQ5r/l8r1kVCn3l3FK0azAPerP4PWbwV5kbk7Ca
         y6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979662; x=1797584462;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TvThrvAxyQBxn4ivjVCCq5iAkt+jUN/xjEr3FF7n7A=;
        b=o1+mm8MWIOtOx09B2d2Wxj2s/LsA7z27bS5oFMFEwi2OorYW0n/j+0oXZdF8VOuVsG
         tUPSL9wQ6eu2D+RbvpXlwzHXo7LYG/sWBTE6PIO/wZ9QiUQysI/UPRVPolOvyGEyA1L7
         UCcqU6W/Hw+v5IferLt6qr20cC/qVacWHSZTF/20GT7ZuKcoQkZpvR+vQdEPoPshMa7p
         qIOor6ZEDL32uDHaHD3bCyEmZCS90mymkoJ7REvB+PFe/rkNcMHqqeFrZsR973qeO043
         Epu5g+2CqT9dDSjN6gkrp4XuyRlo0ZxsqdNmmW5CHt+w/O97ZFOheqCKquKCJCr9cJX5
         vZcw==
X-Forwarded-Encrypted: i=1; AL+hErHBPuAGCE9GyqnbEAafA6BacDtGU/xI3vgZeN2ufV5RhNGV2XhobKraz+cjsLId82S1Kmc9T6EyiN1b/QbQRCeVFwYf@vger.kernel.org
X-Gm-Message-State: AB4q+uG45HoPacVasappt574P+FpZfuDv973FfaSkiCmYv4s9AZ0ylTy
	6zONHuF7fCWNG2w38kyS9hw2o5YxLfWe4yjnFwOEq4Zl2y0uCP1E6DGq
X-Gm-Gg: AZFdTZc4/N0HforELsPMkV1gzZjIOUCQLWdkkietV8glWBB43sDbP6FCfI01ijlFYLg
	HD/pc2PuXUMbCZXgNWCnIsmiL9R+sm9DthZp6FuXUWJHu+hwRvL8K54+0b0sO39spTReyCHF6LM
	7EiSHyRTMr3OJugR2Plxc8NVM+j4+yYVEm2q77ImNYbKxtHboXdfrAVgjmy7WDfMH6nHyy+/nvd
	a7/Pz4dnLE/PJnDIpjNHye3V6pAN+DP5vD8q3Df80rZ9cCBeE8INYE/VUKgECCwavTCgnLIjrTH
	7IbWk6JN+21GmiuPfAurhLKZH11r6Rd2N1RZGnBsMtEU4g+S1fpgEJc2SbCNh/BbugFUmBLxEQN
	A2HYKRA4xRU/yrUgeTBJidHLuvjFAsnAy/ilpprDLHnRYpoZ1Yod4iOHBEi8TOyfT04/ZUO42F4
	2lYaCu+clAbMyJKYQJBGD85on6CVDC18oRUC3q10VxaRSTOmP1q0wEshQYismTlGCXJGCst+WEs
	7E5m17jlSJs72V2lj7Bkxcuy2yMxXd9VL3Nika0+59IZozkm0JiPpiXf3qkYOTAxv5vBwomUth9
	6pmkPtNyu8d6kbIQippTHjo=
X-Received: by 2002:a17:903:124f:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f486bd256amr5934575ad.43.1796979662407;
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909f2sm12205435ad.28.2026.12.11.01.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:01:02 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Dan Scally <dan.scally@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Marshall <pm@petermarshall.ca>,
	George Neacsu <geocausa@gmail.com>,
	Hao Yao <hao.yao@intel.com>,
	Fernando Rimoli <fernandorimoli11@gmail.com>,
	Emfox Zhou <emfox@debian.org>,
	"D. Manresa" <dmanresa@gmail.com>,
	Jizhou Tong <fqwqf@fqwqf.xyz>,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] media: Add the ST VD55G0 global shutter sensor
Date: Fri, 11 Dec 2026 18:00:51 +0900
Message-ID: <20261211090053.12788-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114095815.74012-1-lsa.uz@pm.me>
References: <20261114095815.74012-1-lsa.uz@pm.me>
Content-Type: text/plain; charset="utf-8"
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

Hi Sergey,

> 3/6 matches SMO55F0, which is also the Surface Pro 9's IR camera, and
> v4 and v5 have not run there.

I ran v5, with your fixup for 2/6, on a Surface Pro 9 on top of
next-20261210. 3/6 works as it is:

- the sensor is found and probes, with vddio and vana from INT3472,
  vcore as a dummy, and the clock at 24 MHz;
- Y10 644x604 streams at 59.14 fps, 120 frames without errors;
- led_mode turns the illuminator on and off (frame mean 65.8 off, 98.3
  on, including a black level of about 64, at exposure 600 and analogue
  gain 8);
- v4l2-compliance: 46 of 46;
- the sensor is runtime suspended after streaming.

Y8 does not work here, unlike in Fernando's test of v2: 779 of 882
buffers had errors, with "too many consecutive IRQs" and "Transfer FIFO
overflow" from the IPU6. It may be the receive FIFO problem Emfox
mentioned on the Surface Pro 8, so I do not count it against this
series.

For 2/6 to 6/6:

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

The kernel also had Hans' runtime PM series and Robert's ov13858 gain
patch from the list, and a local ipu-bridge change that adds the rear
camera's VCM type.

With Hans' series the privacy LED stays on after vd55g0 stops streaming.
That comes from its 1/5, and I have reported it there.

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
