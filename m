Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185466;
	b=hTY2F4avSeB1bLoPdSsJ3zbh71KrMy0nLLFy24Lmd8idSDxu1bfAreEcMTt14tMIrjvs
	 PUO4t/3B1E3RP0JMHu97ok8kw1LBHr8h5zktBHSu8WTZgCqP6kFQD8krs6G2V1iKoc8wy
	 FLpZ7FoeojWXEyth60p57RHjXZjFpYOidLM6ngLcMcY4mTKqSM5GGDt7qme44fERGnX0q
	 0X6VZeRHlV21MqOsICmqEVyoHrNuhHX3L5k26nzS9YRAtReZE4zQykXGFaJv0zZT5i3Hf
	 XAaI2R3MuGaQEO6sA651RwkqqmIXOuGLvDbJ/zJ0BUaUKdJ+2iQ+TFNiTrRZXVLy1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
	b=RDX8ArK1P4ePkDdKTxKvq97mTSTGgsaXbb1vWzSehmE4Xkibm8qmxkcY8WFM3WEKw9Oq
	 sGGABRo/NHjZ1NjZLmu9m2jp3OPmiLF/mVlE5UdVdT7IdFT0oSJjORi+7ioZup9Va3tK+
	 2KfZZOp5XAvzFKCNZz2vSArxrFXGR6ZaHtoNC1jusGQaTpLNF/4r9ErJbLh44hT52iNnW
	 KmlKbAcEQnM5a/HqZytygRf3g8mJbYMUOv8/sDrEft561CiBwNcQTzVgFXpQo6NVPCPM4
	 W9XCasUsIWUzwChQD+Vx4ohcaTSj7+pGtSWU6TL5AuWbSmIWf0NhOhnFoMv8secjQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24274606A329
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 18:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24274606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so2002622f8f.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 10:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185459; x=1797790259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=ciHFNKSuQ9GKmoLdSuvRAXuU2HGjMgtZHR4eSb7rVCHST7D/wuvX9qyNRJdKD4y1dw
         3NSsRUVRvzNwZSPmsd3IS7wBKd7EMsIjv5M4VitaR82ZTWzHbtJSScjcRm45oB5BTpnq
         dW52vvZrGfCkhv4GEvBiRqKd2ghwPL/aSZoWYzalX6dPna1xhigVL33k1B0G0dvh0gvo
         L6u21QI5BA70+hgBOu743dKQ01FtsffdQe7K6oeHhYdClF1VUUp0siwF903+YqLZUEci
         5XyP7VSD0Xa9XrpDHVn8T2zPo8ExwqYW2RW9JvPov98qIal3K0p57HhgwTsTVQGIE1Aa
         nItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185459; x=1797790259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=x+957UbdmCB51zn772kDe+k8xjQe9xOnufxFIrAR34ca0vpJrtmSFGL4KobfIls4j6
         +Ua6MRxnQcWlrOZQBe1H0iyAUzP6rjv0oOcs7i8CJhojXN7kAgRSmdGkfs2VDX1DKnx+
         +bfqcdCiIt7odkAhR8TtNrHIGMgs5zlq6ouieBRiKggkkOHFJDaHgGRJuVurRCq+k/J4
         TZf9SX9KoQBFttYnTmHVmEMLXS/kjZQNv7Gun+cIrM5ZC0uMgcngxqYhbxW+CqEOCB4j
         881uqD7JwkFUdr+K2Ry1mXY4u4B+7tgjuh1DC+a7NXCBSgKwjIXz3byVfZXqKV9+Vt/9
         b/Xg==
X-Forwarded-Encrypted: i=1; AL+hErFtQuo0+pomcYjJus6NPUVYBj3Eml+AFrMwSytspQqGENkfS7AXgGAl4c7oJbqpSO+HknKLzYEfon0c7t5rij5O6AHQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFhmmpSN2T/p9LoDPp4ceAPSR+iPuEdfTUr47Rq/MO0EuSvfiMd
	Ib5H6S7dBGAmyD7JUoT5WLaw7b8DJnNw6WzrWLCMcVr4u48SsFE2jvoE
X-Gm-Gg: AZFdTZfXSqCb+TLGKQSpK+A7hRiSJ3E3H2rs5Ki6G9xuHQjbgWpRMawlSMIpJIqH1AH
	hSE602R/bjRiujbKNNWzy53r8rTbaOAZJoqnkxil93wAOdw+Hl/lzBPzdHF88kr5YRDuRnCmzN9
	u+cKOwVpn/zH8LhooTXtjnzz7VuJIfDqvH7IL/9IVMdA2aEdrV7mSXcIdI/e67hzvPwrKRMdzhW
	a5VNkRFGjEvJRRsl4C8fBd4x+LZ5PwFDImd5/b6cs0WNrBtiVJmlWFEBDAj66sNzVrjLfbrwp0R
	r6lunZPPpopB3W+cqIUR6ZiMon5YZCQSOtHViasVXvopEJD8JFiO9SosTJO/LFcW0fEQZFtbPLx
	UF0YF0IE6lzt+l+/U3h2HFxc5Qq19yJ7gX+TJ8xBHcAWkD1DcOZ+2dzd2C236y+ajkWNMbF4p1/
	cjwEey/p2wi0GBh2AsJalMsL1gHLpJVJhPR+I7MucUuA+Ol3CVExT3nyOgieSr21johvQudYLkR
	ncnXCw3nn55QMicc1dh483O8DBL8d4asEvPRYK219fT+iOAFVD69st4l3ARHMXbdyp8zf8pJLb/
	IriWf4Nor48iMOSiwTvrsnqdvhosrsOD4uLXQUAxHHhYNx+C/a8m1yDQQiZ/jjc2muK7X6QFpF9
	11ST8UBxY4htLp/Fnw7A1SZCNBM7ugo5V1CRSHAklWo0NFDEbQaHIRFlM0lgUmg==
X-Received: by 2002:a5d:5d01:0:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4e55a7d97bdmr7698372f8f.40.1797185459364;
        Sun, 13 Dec 2026 10:10:59 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm4941684f8f.5.2026.12.13.10.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:10:58 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Sun, 13 Dec 2026 19:10:57 +0100
Message-ID: <20261213181057.652243-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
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

Hi Rong,

I tested the full series on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW)
against 7.3.6 (with three small changes for 7.4 APIs), and compile-tested
it with W=1 on review-ilpo-next.

This laptop has no LENOVO_FAN_TEST_DATA and its fan SetFeatureValue() is
a no-op, so I couldn't test the constraint checks in 2/6 or whether pwmX
writes change the actual fan speed.

What worked on 82XW:
- gpu_nv_cpu_boost is exposed (current 0, default 0, min 0, max 20).
- With default parameters, relax_fan_constraint=1 alone, or
  expose_all_fans=1 alone: fan{1,2}_div (100) and fan{1,2}_input (2200 RPM)
  are exposed read-only; fanX_target, pwmX, and pwmX_enable stay hidden.
- With expose_all_fans=1 relax_fan_constraint=1: fan{1,2}_target,
  pwm{1,2} (21 at 2200 RPM), and pwm{1,2}_enable (2) appear; out-of-range
  writes return -EINVAL, and writing pwm1_enable=2 succeeds.
- Sysfs unbind and bind work without issues.

Thanks,
Vladyslav
