Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468506;
	b=ltqJey85+gbGngTSyHkzv78xx2iEfbS5iYEW0sqJgAxKXBj3J3AnsvKRhI/+QO3mk+l5
	 QR9KnhI+qdDdx6E9hSUfwfeW/Vi/bav1s8NctkXuDs+NYEcx1BVbseQUQSCvM7VP7PW0N
	 zV+F1+i11SySMzYy+z53EYxPy1adRFybJjOiJaIAB8MVh6YyimmwOou4efyv3upZ6nl5y
	 JW/C3U1acVl7J4pBw68OZtLMtoU/BL7In8zC26z/yZR9NPaK0+wIOjOsHHVrcP8vrfBxX
	 ncGe7wUQ25661xcoOy7/4GyKgq/83P3XlsOZd+cY1FXZHgBZSxE/CDvLb5gg963V6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
	b=LtemtRtnUwuvw6ge9cQcR6KodGGEYXPIX0mbfkKrsqlYYq6ZlGjxB78DGbyfqsPqz/Dy
	 nbrn92n51HXhkuXyul+Q0mC55HOuni/zZHqzRADAxANsx4U+ihlL+X3jeazixsHzHPrNP
	 xOg4u31QvbLOXZDDLZ54Pcf+xuFgU21v0LyYcyP8W3kgVdIJMHMMFsqpGLdUdi6DkkzH3
	 mXr3KGZ61H4o8pHg+Op3AxudEhSX1gSELNTWvdggMPNzos/xK6SHvTQE9g2+eqfA5sf+h
	 lKdZMuqGMi5Srwqf3uWi04aWc3VlgqiRVEz9TT6F2SLdippRm1G1ykmPnT+gco9AxRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABF5606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 14:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNMZhk13
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so37520075e9.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468505; x=1799073305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=GNMZhk13txI2t4l3JXBXMQitT2Ofo2k7/v2kuyKXZ9fXQEj3RM0GxhAIj7EU3sseDQ
         jZBnKk2MfnGZuXjY26dWj6ej78obeaeLrL7rKQyVGfh4zHU57hX6t6SmpUJg3upcvANE
         rF38jujCtm52HVXCRm3C35eqCwDwHNGygHpsnbSyY58vfToVLOH9vHSu3bbS16WV3/WK
         fnHB64aA2IqyQ6a7vRwhpia4TCoVGs67lFv0dD/zXsidm03p0SvULvrNHloaA8DcatSV
         CuN5L/8HansxCYpH5J8v1ezPKckKE9S/h5QMSE+2Q1Rh7Vsx1yXDVcL0BzwWF5TVd9ZN
         aRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468505; x=1799073305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uT4jv8F1+/cihP7x9N/uMfUbfi3C5TUIwFGjbrF9FuQ=;
        b=BFkUUgPjkDtQ5QegxqR1rQfF51E7wPf75vJlGpN0CxwQ+hEKUdKJTNSdX2AtR+hfMW
         XlPWoXT5TzpZWRWBr/M356ntET+gPrNXAsk9cSp71wge/0Tq/SNznQ3qjuf4hxz37hCP
         COUIG0Z+DjoqNZuhNzV5rmzr5rVNTwQSwbxcrA4HLE8xdvEC55W7dbCkA20GYeZDgThI
         bL5IWyfk2StghG3PoY0Nk4ymzGLRFcJzF8Hc82Y9AZiCpfuGbgywLkc/EVzXoA9d+h/c
         idic8MjhDxY+Yx+8NJfAR4zP67MthQfBKgZmdtwjzu8Aii+u6+NjsbaoyuvZdI8vHBOT
         lqAg==
X-Forwarded-Encrypted: i=1; AL+hErGnKJSr+GLg8gmYjewR6J71zaOsT9PiJvKjIEaLTVsg3xES5ZEICYhabWp9NqF1jKkiOxsyHGJ7IqQT+5Y3XvPdtVZY@vger.kernel.org
X-Gm-Message-State: AB4q+uFiruavCQhdZAvRZERxtlfDoIwJ0b9gYgU5tsOaxWX1SrkUmLE8
	yfXQ0z0wOUj3wX5DHUWcFbQjgLVRYSi7J5prnSjP9Rv44YsuSyXPAXnZ
X-Gm-Gg: AZFdTZfVbrt7MKGdgrytKgpBx8sHtrV2QDJbO6lO1grUtY8J/ZgCn9rMAgRp53kW94P
	TDD71u1Xa56BbiF8xGcngBqaumPRY3rmgzTiBBIZBmOaDAHLIogO9DNXyR1Bi+q0GYBUzsBrazZ
	5Z1SebaPI2CiXfcKoANXrw/AR3TZUaqwXs9YoIZWDUYSDGa1STxlDVURF2KjvO/V3mmpFX0GCfC
	7bT+ndqfJT40oq2UYGXN97QsMClRyW7PbZkbsqLjxJdETkfT8pdJsZu4kojXvwVtHA7xL+YIx/z
	tLroziKsNB9I5BL2ZMAXhvhkRJhYtESNoF68J+uetBJx1Q7mfR9kkenYutm8KQXO41HaYk9E7/X
	ENMc3oKWbY/iZRhBMBpQ6IH4vrD8nW7xqtbke7ZNHyPouSkzbguA7fo88y7DDq2SDjfMS96Rcpe
	UK1yZRVOdRYeyAeSv1cwnpGZ8HtbTAPRGgiBYwrzmOddG7Cptzg/bYf5hvVyRD/Dl64dL5QXJso
	/AlrjP0VyOgNXE5Z6dd9FQuIyj2m5Fe5oWUPY7wxPqiOJSD7SY/MLxq2rX0iQJrfqeuMyP9/BZi
	bpUPBepp3eyj3wqabNIPjhF7czYGr6Yme6yY83eSCj0lRTDaizz4jpNs/CJNpDQBjoxCjA2koiL
	giOIFYam8uNjNMRxtSA+UZUGFnsBhy3WlVDRzpt0WBwW7ge3k5BYPYtOAMJmrpzus7TYhgUTsFx
	Q2G0NA3qQ3/RbDoylFPzilsGhjYqRj+E/J03U21jfFg50fLlfMhBBg+DgZzRz1gShclaClkYgnp
	9A=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr290047885e9.35.1798468504748;
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm663236195e9.15.2026.12.28.06.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:04 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: linux@how.dk
Cc: carvsdriver@gmail.com,
	corbet@lwn.net,
	derekjohn.clark@gmail.com,
	hansg@kernel.org,
	hmh@hmh.eng.br,
	i@rong.moe,
	ibm-acpi-devel@lists.sourceforge.net,
	ikepanhc@gmail.com,
	ilpo.jarvinen@linux.intel.com,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	xy-jackie@139.com,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86
Date: Mon, 28 Dec 2026 15:34:49 +0100
Message-ID: <20261228143449.1543042-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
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

Hi Peter,

For the Documentation/hwmon/yogafan.rst change:

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Thanks,
Sergio
