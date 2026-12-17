Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513380;
	b=VKfcIrTHTkXrSlmEe556abDFRVQJKaB8FKxRf18mUY4eajs83XqhbXuc1UabZLJ6hCYr
	 7n42o06T5PRM69QSkOPi1TdolwJzgJemVx3aRgkYGNoXOSBtDLsFWxvqq4nvXJl3kO0+7
	 cmQOH1t3Pwx66PZZxKaYW+XQrTCMq7YOOXZpSzTs9rSDPblhnnh2ZugHekfYS044fMhFR
	 iJklojtHEUdLrr2yZgkGsi6GmD/VxEm64hH0Wcj2O3OSkRdF3CuWQjaUd189MaQh5X4/J
	 scyTgfUD0ht8QoKshcAup8Mex0q+bOvhUUOhNOS2XI7UtYliGF95VPE4mIAsfuOBlSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
	b=H/ZvtGdoQBc8PQfOF7aX7XLuJZIaKEgSxWJKjpqVoNbakhbaUgKxE+08C7696lrfJjkl
	 ypTwnoCBxcj+1lbCvD7WPwnEpPSSRpButrfvWSbaXJa8s6ztOLGOk5/dPqkUM3OqFS86J
	 +w5rAYu6owge+lxbe7F0N6Ns9pwk2BrXQrW1ZXIgvPT2H54DxDbZslXIKssPT/CU15rN+
	 itgnfvxYXBaQ5yunsGdA4VHWgQTqESjHPB2YyEnr8f27EJ9QogfwLGQzwqHqOVuYEw9Wa
	 aDGkd+n+3vwOhoTsWLckBuhHQxa9bUy/HcQ8cqyWrhpuYAo0sNwbQCyWQXPQOCCTH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4765D606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 13:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4765D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so5486505e9.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 05:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513378; x=1798118178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=T6DIvZIH11/GJnT8n9r4uYcLYiuGebsGilUAIoH6OBUB4uA4+egklQpbTj0fo0qFwv
         oZQDPeacrfFvEVF+x7E5Iq2Q5VxETI9kGcrzotYvI0V1R69XhkfDm8klhao6V4opeSix
         Yy5ad6aGDzVtaY7dNHs7K8duoxEX3X4Xy5UBIooRyGsYlWdQvRPqddSrZ137nwSyyfPW
         E7dUv7r7Lf1bBJS3mJ6lSXOVt6BRswuUQ+T1Qs0+UfQxoLbtQGg5FKpDQRaPkOQYb093
         h7OE+DC2bq5+wSkL+g3KkiyCFZLZEHpocRIH7wk+oXXWMINFvbrshAp7zky0T8xAaUFI
         eHZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513378; x=1798118178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=QotCs95IEKkvsyyrTfMgvOwkV5zaGqAnkzT2LfAZQrb0Ff4tzleibRpk2uG+6TBRXB
         lpHQmcplEvAd75ZqKOXsnQXy5zYaczuJbTbcK44rk+MxrNK8AeekKXLqzwhtU3T0RTvR
         hW0XWYJVS0056jdHcnaUfTvHh39wQJVOHOKMT0SZdmJgerug6blVSQopzsXZECFLURLI
         A9IXLHpQQZbhr8YiIudoSh3wCS+naUMqdhK1Cf5kazMvkGPi7lnJ9Aw/r1+dsN+yaSZE
         JO8GwiZtx/0bhjar6eOb78FJXcWvH7fSQUT6BqCZUDH2T0z181B7Fw6p1IWRIKiUDQNA
         rM8Q==
X-Forwarded-Encrypted: i=1; AL+hErHXys9rs+iCfEUEysp8xG2hZx5Gj9NUHsFtlP+q/ICao//Aye9uEhSkQwt1vwyvhDF7gdDkvAhogaQI8qXIsAM4tFVq@vger.kernel.org
X-Gm-Message-State: AB4q+uHPJP7pe2n6lM22QD0ESzesOfqi2icpbjdMxeYLjXdyxMEc389i
	A8mEYDdi3pdM7CNTwF9RklU3auFjRpsQ1LD+moHPuPY61QEZOiAhHVG3
X-Gm-Gg: AZFdTZdRzuD05g/IhAnO0CQpCOVHzEG2nxQVLfkcsxuCf+sfIIVxaXrdafUD8zLJdqA
	InFiDEvlpd05eXce/F9g1Wtu7IFuixFnjbdv1woQlDKLejTNqB1FZ7thVNNNYD/h593hR64MWis
	ALoIHxd5KtmhBEV9oi60vb7lr4ASyzl9eSEPBQuSC7UCWRVyY/5ocp6+0YI+ivl1iU2tueeuF28
	hBMjbJdOS49Oo6M95RYhJNBiq6E+X5l7G+hIUQ8im3JtoMmH1TyOHKxL1jvEPADAuGma0jTyE3g
	v3IRwcoI1812thW6hle6wifZn537kBWSlnf7P09lPboDBHjpOYJHXi/1NE4TpTJ48NFUSBfbrY9
	73I2J8ppILWSHol5uqGlZ9NjLaqUI8wtmKXRlwIQYqpYM82NsI4vfnK8gBBie35r6hInAW81BUS
	XDsncNDXQ7vKMC71LnYaA0iHM6xYSo0tHhfIHvBHChPQ5iL7IqasoFcRnQCA0JBPUtYv7Tu+04H
	Ca+/64EdcEsnJWXm/xak5pjejNrt7vF7ARc1lHXe3NUDwmJj0aU9Z2ZD7LxYQnE4FdEPkPvTuqA
	/d3MinqEolFh28MHHgTxpJZSraWwEl1pRJV+jxpf+woi5My22mMmVtI8MicXIF/qvGY22le7kN/
	xupp2dOSshAefPnMSBnnv0amFND3In7s=
X-Received: by 2002:a05:600c:5246:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bd9dee8b68mr35861005e9.0.1797513378347;
        Thu, 17 Dec 2026 05:16:18 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm199797395e9.5.2026.12.17.05.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:17 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Bartu Alev <bartualev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 0/7] platform/x86: asus-wmi: expose the firmware fan floor tables
Date: Thu, 17 Dec 2026 13:16:16 +0000
Message-ID: <20261217131616.694807-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
References: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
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

On 11/1/26 10:46, Bartu Alev wrote:
>  3. Registration API: floor attributes are added to the existing
>     asus_custom_fan_curve device via devm_hwmon_device_register_with_groups(),
>     matching existing auto_point attributes. The with_info API has no
>     auto_point channel, while hwmon.h marks with_groups deprecated.
>     Is extending the current group acceptable, or would you prefer
>     converting the device to with_info with auto_point attributes carried
>     in extra_groups?

On the with_info question: the other hwmon device in asus-wmi ("asus")
would convert without any trouble. It's just fan1-3_input/label, pwm1,
pwm1-3_enable and temp1_input, all standard attributes, so it wouldn't
need extra_groups. The fan curve device could stay as it is.

I've just done the same conversion for nct6683, and I'm happy to send a
patch for the "asus" device once this series is in, to stay out of your
way. I've got a Vivobook X712DA here to test it on, though it only has
the one fan.

Hans, Ilpo, would you want that, or would you rather leave it alone?

Thanks,
Darren
