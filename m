Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602331;
	b=CCFtjdH1CZkU8OKGPeW/R3N4aRBGVQjun7E8Yg5gsiqTVGUhQUuTZCGctQQYAsmeZju3
	 jATEO1jqZerpqXODNgNCWzzG9WXNgpd6u9oNKAnhFRbiJUW1XMgXh/HYPPBaQZ477v85A
	 y0yii/LeQxqfi0vTEQw3xDVbuw6vhsYjADxIUE7NKVzdmgF0aLwIhnUpiuY9EPgUiWXZd
	 5Ul8oQh3oLOOrF8BpxqXDn8kRaxVPcFsG5xOs5TEDezO31fvjsYdf6HOhVoRKWfOL+4x3
	 UNR2hv8ZH564EmaCvVNuucMM6+rXISII5iaBr17MBVXFNjlBbwfycEo4vvqpk786PNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
	b=FDBmSIsln+9y1nwgNGcRhLhnrtzWJ9ntS9TC+HM3nmB0B/F49obet0hur7nkdw0Qcb8u
	 hnXv5E6kaJNiE2fVOi0gnOEXonKZQMXmwl/hrQDgg/6cfMT5V21YKGCswZttnFmRi1H44
	 55b6QXJmqWBAzOV7OcPeqnV+uwRWmy6wLdpYWikFnOgjmYETXsQKHkulCDxPuBHkHAgJ7
	 wHZ1fquWjK6+gQSdEzaLRcXDbYHc0k1nSFuneSkJixgVBHF/OVMzPGDZHP5yQDwFv3r3d
	 n0JCxMCUTVHGW+xNZOfZoD/qFDwoDnv0swZq75fDPGoUk6OnKH1fTtk6U0FSOI7PLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOZF89O4;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D33606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 13:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOZF89O4
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso887635a91.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602330; x=1798207130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
        b=XOZF89O4MXWwyBuWYsU2woVDPrU779nri+Ean+mab2uTQzTbV4E1CfHJ5yj2pKbRE8
         NThhoElNFbAIhj+y+8DADohw+rBUqHUZe2updd0S8X+ZZFTjYkqaTEer5na2jM+XepA6
         ImIHNCWNeP8n8aKP0v8TMqgC36wBlF+wDbVrL5+BfobJewkMcqnGivzP5K6vk9DaxKCO
         VZrXKTzlVjbeU+uKzIjC2uTqldo1BK15pJU4eEtjO6a3V7vTGBtwLDaButyj0A32QalT
         MweLgXNXhlepzz/i2pTebC22YMlHknpbRCXiHf3RzlX2gnDqQyf9CY0pdmhdj+sfbELW
         KOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602330; x=1798207130;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUAIZ3oE4KNFkGHLgNjaoIWG6p31oNFHffPOVtlIfvo=;
        b=zzwhgyMI17ZGhGqAW2bMNKWCuahQSV7Ny9ywNetYr4s8VnSGoQd+BkDOncgmdvg59X
         z8oiyunMajhVQEfG0hQbl8JNvafBYSLDmy3dinsl7o5dAiHHIBMijntX9p5tk3uELLXR
         nFdK4H64p9/SwIo5ZEjF1AM4nNLpHrI3hZRXECWzJmOmSdWGIpiDfsdZ3AfGSZa6tY03
         2ysUHJ0OWmQZV9iDtXmZ6rFiThHnj0Uo952Jdt6ZqSGCHMiX9Sk6E6FcSPaZ5ZRTerqQ
         7MoqmIZHltT/geo7cArDk+MTWACBMx+1QfZKnn7/AAJ7M4xe5JTMZ8627cTyOVxMPeJx
         lWsA==
X-Forwarded-Encrypted: i=1; AL+hErEIgVZito7m8rdTu+tffC0YT9dGelLp7iE3rRsF/Qu1im6TApJeebD9J2yKhWWP0IAjmnhgMNY4zOas0vxnvsQ7OZDG@vger.kernel.org
X-Gm-Message-State: AB4q+uHclrkZDxKir3yVltqcE7j+hrdPPsoB6qeu7rFZ5bG5LDwNLZF/
	1uD/pZGqUUyAABVuUkmUye2TV9/OFCAi6dnWEhHN/YCbn1fnwazYIAkI
X-Gm-Gg: AZFdTZdq02tdoQ5yP8Cg1rpNaPwEZbWfCEcUw/JfPmMlTwc56i9Xf7MMCDw8Wgw1OUt
	HeWUHYthJjvcznEVpUppblSB3AqxSwlFdW17uyk7Pyk5INevLccwf7f8ACttJvNbXBUMslauHGm
	wTgnQfdGmeT9PGMqyzKXbeTDH+4s9nvBoQXOwYwV/2FOiqbLreNePysNNkKVxx8YVXoAYJrrJo+
	IgxFthpilLyK/JNeZwB6zWa+PlnySdDzs7rnSpFGdhrqo2MGBYfU176LFVriF7rOXGZ1goS6sPW
	cxDLtYTd6AQfejOrKGS6h8/DKOzZzLvZgGioLLByru/omC39rd7PuiOJWoAkPsVodXTtUc0S+5r
	rcaMfh5wiRIo1cGDpXLlQF+xiLTjugkMMmwPOvYH3wko+GUHeT7GpRncgokWsIUsol5uNiefRwL
	jqIqIKRrrlizMhWpWIlxKbVI8owmEDbSpOCaf0cfDUC4YxAv7cazuyVDkAdZy24JjomJsyA06HD
	Wpoe/jhVASnRTSXyLA104dAdBEOR7bEUiRleL6hpjpgwRcZZrgayX/044EY+s9DXtTgXGyWSf1+
	Vhpc/tTsfD28KVqNz59XsuG4PyIxTrOQ/aXZ1Ap45nlYhxm2b65qxUraBRuXKNV4sxa+PG9F3FC
	pLJZto0FfDOtdVOmC
X-Received: by 2002:a17:90b:5886:b0:3b9:4d63:6c12 with SMTP id 98e67ed59e1d1-3b97016cd4emr4275895a91.29.1797602329857;
        Fri, 18 Dec 2026 05:58:49 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:832e:fb63:f8f5:763d:2867])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm11435659b3a.21.2026.12.18.05.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:58:49 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: ston.jia@outlook.com
Cc: derekjohn.clark@gmail.com,
	hansg@kernel.org,
	i@rong.moe,
	ilpo.jarvinen@linux.intel.com,
	linux-hwmon@vger.kernel.org,
	mpearson-lenovo@squebb.ca,
	platform-driver-x86@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Fri, 18 Dec 2026 19:28:23 +0530
Message-ID: <20261218135823.1832099-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179757393008.187073.10858116710642468145@outlook.com>
References: <179757393008.187073.10858116710642468145@outlook.com>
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

Hi Ston,

Thanks for researching. Moving LenovoLegionLinux onto the
mainline drivers would be great.

Rong answered a very similar design question on 16 December, in
reply to my mail:

  https://lore.kernel.org/all/0cc77016c10761c7c007507eaf996df4b8a6a669.camel@rong.moe/

I'm working on that series now, read-only first, on top of Rong's
PWM series:

  https://lore.kernel.org/all/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe/

For fan full speed, Vladyslav has a patch that exposes it through
pwm1_enable, the same way you describe:

 https://lore.kernel.org/all/20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com/

On the write path, this is what I found in the BMOF of R3CN44WW and
the AML of R3CN44WW and LZCN32WW. Method 5 and 6 are the other way
round from your mail, so it may be worth checking on your firmware:

- method 5 is Fan_Get_Table (read) and method 6 is Fan_Set_Table
  (write). Method 5 also writes a default table to the EC if none
  is stored yet;
- the mode is byte 0 of the payload. SFAN accepts 1, 2, 3, 0xFF
  (custom) and 0xE0 (extreme), and has no branch for any other
  value.

Thanks also for the warning about level indices. That will matter
when write support comes.

Thanks,
Punnay
