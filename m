Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=p08qlxdwIsR6inM9oHa70i59QEHqBBF7VdHf/7bvjMFzMzr7KsDU41YF7AkTVObRheee
	 i/16Yqhm4+24ttHNI+PjpP28Zww3JwJXdcPIoQ3bUPJIUY7fKZ8owo7DOtGeag5f8eLip
	 6ugsezbgo5o5WXBqsBTgn/1/fI4LQ+X02+cebvJhimAhZLXUNHMzUtQsROOyp0KtpuyGZ
	 oL5fawwGOcxq4QRGcwFBJgFUapncwQxrqzzsiHvq7Jl84vgZJqYzBz003VNO1nimeeE96
	 GRv2O+UgUvZzhaqH04FmFrzCc/O45pHH/M6tmFSS8XQ829YzPPy//aWKhF20ylFyqmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=BNO/PhRFwbH8RzF4cfqWA1x1BWRi6PfU/wCBWj12LPp3OTpNBvQM3lcgSjfSagzj+CYL
	 l/5xMQ9q5WPR5WNuShxkS+XHENwBMR/68mwirLDQ3l3x08/AtYsDJG4WakIYWcf5LK2BX
	 2kduBhYviUP38/umReEbS9cnZnHXBFGDqn2irXMiGoOdp40fQ31Mf1IMcbT+bfEaa8256
	 8suhUivkJOZx2n6WtRQtxD0+JG7IK8dXlX8Tutz4bvSQbai+/CFFLnOc/6aBVsgAawRw5
	 DaIJ0ap9Qc2vbVCw6ynR6JGw/2Eh5Pv6MBoo2Xf/ue1bUm+rqM+m4dDdn+AARmVmAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9D3606A337
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9D3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so1927586eec.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=10HOyT3VBBrOM+9vO4F07DvmUKoqCltU6ueL9gIAdwjsYYjiFVQ0OdPFklXln3QynG
         eLPgPUt7rQ4KhKCvgHDVKjZgKxBxHfi56r44kFVbOmfpTiZ8juBRpUohKcOpqe85mH0D
         WKJu2SG7x0DXfE4UbIEh8vWungYniyoR3nVliO8dsC7Ubk3eZViPNVz70Fbd/G+JE7+6
         l9AFy6fP/OW/oUvU/DBy1ZwahywyUWs1UnkaOq97GEJC3P8HQcgnPsByNWrbMv4xQTBP
         xwfUlfg5XTui03/gXbIWQY1cEo+vkEFuQc6L0SOj0K/Una4Ydc32jT9HuwH7qa3FDJUO
         qm8A==
X-Forwarded-Encrypted: i=1; AL+hErFkCaRM5jaMezaJATFoS8M2U1VZKT9tJWcHIMEXfORM7N+5kOkwA1V7kseKRf6z7WQe4BqzTXrfmhPKASHvJGZGAcB7@vger.kernel.org
X-Gm-Message-State: AB4q+uEIQ0pLcnCBdPxHXPTn/T7Inw6keDkBy0u9uO+rM4OfCqQqU9t6
	Wb+IdiXUGrrDYPmOygRoB9GGvNWw+/OJJcF6hHp54Gomp1v5GfzhfiA=
X-Gm-Gg: AZFdTZf/bRYAIneES5mhLKv2LsRO2csrlSmjH16Lp+0i6VGJ80shV42ZIaQdqwia7ry
	/Zsdc0dAYrrbpK7fSXtSneslp3SCsw0F/MYUzHGDpNG0WIz/z9Og9HzgFpDQWAGt5aNoigJro7e
	mlTA+t3Pzly6Ly6qk+RILg7QyeuUOJM7iV41BI7c+rJstYckkFp/IeE95QdHudQmQCZnTpYm/vS
	zZq09rf1Vrdy54W0f4XCR4GVPs8MRu1Akpjn/DgklSwVl1uQCiged/+w4P9YcGYiUpDqti28tF0
	k0GdXX6S4aMOHPTx++3fEqTooegJ/KWI7HteB3xuelY2AZiC+H4QFp4JoSX3v4llGCbwzjpXVba
	JTDSZiinmZHbRIVSN4Q+wdUW7QZfslT9COmOSdrferjsboa+qOjvzFWo00IWaX5TntxOEJ4sDYe
	RyxNsuRKncsEHfYVdQNshaxjKCHR3op8pSYj3TYRNrVXaEdPNboECo8qwUWWsk9vQz/F+waZZna
	RORqSDhcFK8gP7ib3eJVUlXYjF4btF6z45buRW4uCVKJG6smABYPztch+6UdsT+sWfXcJU09enL
	KjLmaU5HvEWYDg2f0Um0pZagYDffU4Jox/W8GGGQu9fuhc7OOvG5fZrTKw3VWA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
