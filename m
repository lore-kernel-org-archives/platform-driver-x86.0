Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148055;
	b=nh5U2HVrXtbZrOmLRrIKtfQCIXrHgBukEtdVsCuV9TR7+YfH83VeflWvssFS79j2Hmtf
	 PC5kanneARZUskxHg6/B6JC2M67qlMhkdMoWWmIIzH7d/Q7iyyp5QlMTmAmQZKiKisjyw
	 SZbVQV/nHn6OOUAHMeQHHGWmOh+CUkd92jpkhN0hwSWO/Gm/TXGGH3G6dFZ2W1ZtHkEoC
	 uAI+evzgK8TyV4Fg4dhg6g2kUJbwumQ5vlF7mm456bUXRf7EZFOBVCLlBBddlwN6rWXeW
	 iTH99nMNl1TQD+NxbDi2l0jVzHHAS6jPAsBiNrCbIADzv1dHNLnT/7WuA+ZzW19YUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
	b=DFXw9Lg43CoS5fZqaaUJRKxbFyPkK/iH4B8rSgK5kQ5z2Tt2TdFRl/oQ+ccS/H1eJnHd
	 hKabclWIldChBxJORQhbOZj4wy2vky2/Ig0EC9gcTeK7pkZm70gA8zBu+mv0SdyDraBZL
	 w6ulJ7J4qfRFayHDgVLn9fwZYt2ecRKT8BLjj5aZiGHEXME6PG1vv1hcjUy/Iywt2h8sX
	 TZLs/h26GLwAByzsvK4/iNxaO/rkCtVfx8xkB1hroIMQrX5DKgnLbdZCTEAl+APf7Tfaj
	 WhEZZWi3D4whUL3cyNP7MJmOMLEM0malabrVlYptuwKYhKimYXN18nfse4NvGUukTiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733EE606A691
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 21:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733EE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vmz21qn2
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1388904f8f.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 13:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148054; x=1798752854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=Vmz21qn24Cmuh7QUa3uh01JQbRmtEIaddD7gtlPCk/CKQ0ompjGdZN/46JD/+BSZzc
         yW4u4aSM1kbUvAW1UPocB4BQgIkjqvZLlKfsh37zCOVvXIJbRDrKtE21g7azZ+QvRG0k
         1PQbk7KBLxAP0fEpF8T9J9sOuxs+o+zmMrq6Cc7s2xx85MCrSlILhxKN6GtD6DkWychi
         o6XtWx+k5ahR+n79aZhpt5zQScK14VvckP+ApdL99cZVKCDK4fq0/06F1xRZlO9XGta+
         pYHBrGHJ16I3ydPEVV4LAijtVWNPxmP5HXO4SdVbt32TMpbFoVcbH28/q5qOKpAuD003
         t/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148054; x=1798752854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eCPInD04SUYbG0+mShI+EP27JkQGBVxBJUWAResOJA=;
        b=i+lWQQsHrM5DCsJScArAzRVqnOKVrSYMBZfAgIFD11C3lXBhBHllLZfQdTnzEQFZqz
         J5sknS9iQdV6dS3aKvSIiDnmaXw8c+b+6jzPGZwprl9CDwjo5ZFW4bRfHoxxXU9f1uY4
         p22DEefH+28Uw+L5Y51N9gw+mwXYrzWGLKgVqte7UGzF0TbYJfum9cezULamxwhMH2QO
         sM3NaG3xYclTxv9bYoxErKI2DM9kC7vpcBGZnXr4G712s6Zdg5EvobSSWjv1VlmIrOlL
         IQjQb7OPQfexRL3sqesV0W7n+iWzphqa/xYM14R+ZvlAepIHSVdfy6X1DLRF2yvATQkZ
         Ju3A==
X-Forwarded-Encrypted: i=1; AL+hErFieq3gTfxniMw64ukEiaXra94j3c0e+Qwg8CpP2Z/D3aij5eSUI7pxksMPKIe44K62sB9qIOGN/V8XHkpkrgB0ma9q@vger.kernel.org
X-Gm-Message-State: AB4q+uHGbUUEwkx6JqyggLHrTSSP4+H88O8+jXd+Hm/iXZfK8P4+ofLH
	R8SRvDSMA1d5VTwaf74Lwle+pCVfwOf+ghNcbnTH5JEkOyfx2zFAxcI0
X-Gm-Gg: AZFdTZe4Z0tMjbP424c7JW01uMn4+wczodeD58dDqx3SLxAdEKyqiKNfNC+BgCs7rbo
	oEzk2/3FO9PByb7IxA+CK/xLnn+UlCYeRS5ITQ4Z4nyKib88CGflbI8TmHQOdMsf/yn9zlUhb9u
	ss0SOjvG+6TeQzZH9EzGbLOis89GiL9LLxetmaO8XlDN8htwAFRU70++KpyxynkNcBunsBe6aUQ
	7N9A9nHw8dtmB47XSe0HbKLsCleneTrGM4i3fv3V6F5k5c3ovjZZwBrkUm1XTPkwloS/7hawzZk
	TJxRjfk/GDs0uF87kYvneKHD+ogQTwiffwdXvy/TRuqOGgDjmiFsZmpk8vWd1sCvBPfweN4GA/A
	bpWYXVXGwfYcJRymtnTJLnRgQa0IVb74q9uC1XiTu2ZZlCuXZsAWY/KdMXR/Lj7pQLqzy06XBco
	F+D4+ZWjp6s+UOM3oBBPYYCWecaC0N1HHDykEZ3iuBUgcp0lvbSqNW2PnpZZqqMQQUyZ4fuloBX
	uXk66ACJ9MSoBv7FPPjnFTMTpAjYYPiCedCqdYdDPuMqbczfeALXX5dc47WpG/YU61lkVwMt7pn
	beGR1bcyUSwHH89S+rhV4OWnnsgnc5JFxaD4us7LZX9xw1ulyazqTx3oaSABoHFwtLiCOC6SCKi
	AmYcW5ECoqqeTrHQaZXbu+wOuv6Iun4jkQFE=
X-Received: by 2002:a05:6000:4283:b0:4f1:5210:8d0a with SMTP id ffacd0b85a97d-4f152108ea2mr3865646f8f.2.1798148053678;
        Thu, 24 Dec 2026 13:34:13 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm32158359f8f.25.2026.12.24.13.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:12 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator properties at probe
Date: Thu, 24 Dec 2026 22:34:07 +0100
Message-ID: <20261224213407.404758-1-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com> <ayys1-Mdc1o_huii@google.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

> I would prefer not putting system level quirks in the driver and rather
> contain them in the platform/board code.

Agreed. I'm withdrawing this drv260x patch.

I've moved the missing actuator properties into the Yoga Book
platform code locally. With the default voltage settings I felt
both Shift keys vibrate, but both DRV2604L devices reported a
calibration failure.

With the rated voltage set in the board code, both devices
calibrated successfully on my YB1-X91L with the unmodified
drv260x driver. Both retained their calibration through s2idle,
and I verified force-feedback playback on each side before and
after suspend. I also felt vibration on both Shift keys.

I'll include the change in the next platform/x86 revision.

With Best Regards,
Maurizio Casciano
