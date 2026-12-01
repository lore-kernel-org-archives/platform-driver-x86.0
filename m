Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167928;
	b=Mr5DyycpNGllTVGyh44uub7DTtFBr7YFe22Wled5+cdmhDZQ2ikpB9VaotYMlpb+kng9
	 SFk0m0jtHtrmi70JPOLkdLeD686zRxujiWmzuXdaNCAKXUdV6Y5Ddl4o6Ry4eliEv45Pk
	 VluB2Xg7ZvpnXwJn7i52c164RmtvjB/uYxQ4p3DpLdOFvw1cGsbrSB/mHmbKG/65vYFR9
	 fDnTeKlAZsDm7HZj1pjwdpKrUKb2k/WYkJYeyEtNtNVP7PkOO1ArDD8uXP74R9ce7S0eF
	 YAGzIbE45XiTwNgGtazepymFWwvqCaIxESFhwfXZjfCVU5X5ctLlFcqH7Qv5njQqOjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vLp6jJuLfg8SdmXDfPAhTPX5VSgo/1XMDQH2Lx2fWyw=;
	b=KFm5zal1Okp3H7sbM57Q64GeP2zwb1sX90GJZWrJSYoc1zGPkWzd49y3/g5/OGPOiW7A
	 FmB1PVM/kG5LYUlLc1NBABIh7DONFBQA+F5QDoO1BQnRwh9h9L5rwvQXl6xnxLwgjPxCf
	 8I10Q4O96RPcCnjQCrvL4RjAb9Xo07ILW/g8m4w6PgdwI6rC8zdi/erMn9dC3GM+uRywM
	 EUa6pIvHaPxknD9qUtv4DLUQopLKQluWNzJU6ObfmLmmRGNl/OQMOY+B/W1E8rq8t5FZK
	 6VvSdE88tnXllcC4BIOrLy/x/WGUNWsdgj2F6Eq7ECe5o423TDqF8lcT9o8UC11Wpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQOGADfC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8AF606A320
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 23:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8AF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQOGADfC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso10845966f8f.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 01 Dec 2026 15:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796167927; x=1796772727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vLp6jJuLfg8SdmXDfPAhTPX5VSgo/1XMDQH2Lx2fWyw=;
        b=JQOGADfCtnDBxMai4CC3OGKiyDsOYNKkwJgmih+l3E1AExSoS0GyALHoOIfZWvccgM
         0Lpy8p3rhWdT3Z9BOJ0T7jIVVESs+61gyWL24aZJWR1MSBNLfTlwXp/zKWCAvNx0OYEe
         uCquEMvzsLW/kMtoW8ViN36faQWJSYzxfKEGo7i52Uzy56fUDA+00zp02xeYFFrfvOsG
         tPoTJNG/Vy3FMkck6xtRel4e9VBokTLs8TNnatpP+OosgxCFCyBtVNLeljMnweVQL6bg
         EHg3QZEfdhWfwxVbwEk18s7MBg+w/AH5pXzPCt6MaAIarrEW5QXe/ecfNsc2xU/r4IAV
         C+gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167927; x=1796772727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLp6jJuLfg8SdmXDfPAhTPX5VSgo/1XMDQH2Lx2fWyw=;
        b=stQ6Be9+HmxkUlH0uMPmom9Vd3eQj2YOHML7CO6SbwQJONQ65f2aD3zPKWLDEt2F8E
         EUSyeOx6ijCQ1bZ9ryBvKMa15/Sd9GGFUM7cPklOU3diW0VP2itT7dgo1MA3MAkMiOan
         MchUnVDyD/s9znE/DsI+BW5PgYor/Kpcq+SI1JOw1xGIuohsq3V0LPaZW8TyYnT0Ck9Q
         BBPEDzmCh4YyvNMwCoNJ3IZeVvRQUcjRIUq0UxfZrgI161Iy4XdTXzCcWJ73kDhAffdE
         ZgNfQ2MkpUZcivWN71O1yud0UvfSqr4SgaOW1P/Sr94KgkVmCZ4/TM+VEfRCc4hW5I0D
         irWQ==
X-Gm-Message-State: APuU4Z/kg50PTFlTVyoHtPWoedaiKNAQ4hq13fNaKxByudYJ/lfMn0nB
	qudpiFtjkIPlGwlSGgbvfWGssj5auC5+9r3pMI5bI3sWJpQPTHTrASoE
X-Gm-Gg: AZFdTZfu9dTH7KaMQoO4MpzMpsqdRRq5Zt/4xAYRV4hoj67xh600ayF5ukD+wgtkRlq
	PkCw6n7OWI+b635wPvA7duOmqlD0N/V7nSGJu1IXztJrwy8NlmL4PSR3/+jV26vKVUfLT2l7xi5
	tyvGFFev5YyupmJDLg68/OByPe0B6474lLqVaD8tJyjCo9HYchs/BXHoh8vh5BMP7wqO65O+JkA
	z7AvwC6aDUPxFSqeF+L5kP9b8OB/fQw3yzzO09IbmxXcV5+doKO9mjRalJltBZYHT1ZhN7kERVu
	wvacqtj7SOLH9Sl5WeiDaSDPcEQxtZQazcIG/tF2FTk79S6p61S5lbeFVZaQ2NPC4emPmuKUegf
	ji/9SXidAKxJ73FaiLcHvKwh3PrWczBpHx3nFqGKBRBcS+RZyhMONtUY1lriivEbSr9QODWaDew
	zg9YZG7xCF8TxjVrH82+PXAKVF/idOBUJKn3pEy1HIHRxOxtOI5iuAg3CJZtW+KriGFUUPGRBXD
	gMvwP1RcKrSbznut4wtPFeBNnYwSXI8vCTWkTbogAAMflos2sA5teY6/wN/LTF/GhkW8hGYMIhx
	Dz40wFGpcSP6eLP2F1jKwbwTYYg=
X-Received: by 2002:a05:600c:5308:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bb887ca192mr761375765e9.2.1796167926534;
        Tue, 01 Dec 2026 15:32:06 -0800 (PST)
Received: from [127.0.1.1] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a680483sm73983323f8f.28.2026.12.01.15.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:32:05 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Wed, 02 Dec 2026 02:31:44 +0300
Subject: [PATCH 3/3] platform/asus: asus-wmi: Document
 asus_wmi_evaluate_method_buf()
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
Message-Id: <20261202-asus-wmi-eval-buf-v1-3-640c12d437dc@gmail.com>
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
In-Reply-To: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

Add kernel-doc for the helper: its parameters, the fact that only
obj->buffer.length bytes are copied and the tail of ret_buffer is left
untouched on short replies, and the meaning of every error return, i.e.
-EIO when the evaluation fails, -ENODEV for the 0xfffffffe and 0xffffffff
sentinels, -ENOSPC when the reply does not fit and -ENODATA for any other
integer, a missing object or an unexpected type. The return values are
listed as a ReST list as Documentation/doc-guide/kernel-doc.rst asks.

Suggested-by: Denis Benato <denis.benato@linux.dev>
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
 drivers/platform/asus/asus-wmi.c | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 015e207e840e6..4627ef0cad0c4 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -462,9 +462,32 @@ static int asus_wmi_evaluate_method5(u32 method_id,
 	return 0;
 }
 
-/*
- * Returns as an error if the method output is not a buffer. Typically this
- * means that the method called is unsupported.
+/**
+ * asus_wmi_evaluate_method_buf() - Evaluate a WMI method returning a buffer
+ * @method_id: WMI method ID to evaluate, such as ASUS_WMI_METHODID_DSTS
+ * @arg0: First method argument, usually the device ID
+ * @arg1: Second method argument
+ * @ret_buffer: Buffer to copy the reply into
+ * @size: Size of @ret_buffer
+ *
+ * Evaluate the method and copy the reply into @ret_buffer. The reply must
+ * be a non-empty ACPI buffer; only obj->buffer.length bytes are copied and
+ * the rest of @ret_buffer is left untouched, so callers that need the
+ * whole buffer must initialise it themselves. Anything other than a
+ * buffer is reported as an error. The firmware answers with an integer
+ * instead, %ASUS_WMI_UNSUPPORTED_METHOD (0xfffffffe) when it does not
+ * implement the device or method. That value and 0xffffffff, which
+ * asus_wmi_get_devstate() treats the same way, are reported as -ENODEV.
+ * No object at all, an empty buffer, an unexpected object type and any
+ * other integer, including the 0 some methods return when called without
+ * an argument, are reported as -ENODATA.
+ *
+ * Return:
+ * * %0		- reply copied into @ret_buffer
+ * * %-EIO	- the WMI evaluation failed
+ * * %-ENODEV	- the firmware does not implement the device or method
+ * * %-ENOSPC	- the reply does not fit into @ret_buffer
+ * * %-ENODATA	- no object, an empty buffer, an unexpected type or another integer
  */
 static int asus_wmi_evaluate_method_buf(u32 method_id,
 		u32 arg0, u32 arg1, u8 *ret_buffer, size_t size)

-- 
2.56.1

