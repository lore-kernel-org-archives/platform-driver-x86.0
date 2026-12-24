Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090017;
	b=rjS9jU9dp+q59ESCzLSb1Xd+eULmLySBFJK7o4XlpMZkxYvKoK5xLSOkDY+Mvi2kPZ+7
	 3Qqvb4w1h6adjOu0wM7JlgwnqAnWEF+bRn2ZWZoZfVJWLTefWgUyRE5xSGs5tXOQjeq4C
	 ZPq50LWBgaqIDeSRo0Mn5a0lPyekfOpYK7lHD44FBHWteG3E2SuiWT2GtbUIFO8bW2eQN
	 CgDcFabGhsY1CyzIqnkis7XDWCs9Psjrv1k4b4d2/eYLGfYTMCj0e/DdX+QjonlWWJCg6
	 aebeUnWypJFRy9J2PMzlR61D8dtNxNzsLEJnu7ne5dyad2khn4DEJXbdtINzZkID4sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
	b=QiRPZtr1Qq93CHoi1jdnGEYSB3CfHYtJmNwlWbmQWZivnMrZgg5hA1drZrCMvSLDyVbU
	 ZZxKwslixIPa5QkSQM2tnzw1DeyEuP1riwcOxZhBZ86kYF4c0KB+9hFBfAqSP873mqQzA
	 zxvPwkS011zSn1N6AMw0sd0Hv4NDbKr8ZXusgNCdUk0fLvVyRHWzE+mS/lm/BZPXXfR/V
	 i7Abf3xHpFpS/FuI73IDDz770qMHZgb9+95fK310lVec7nX3DUHZ2ePBGy8U1Rvvcudmp
	 G9ajRCR/MZbS1t38j/XnkLaBGz6KYJglgZI5EizxJp16qFgMBKyMl6BdBCdWPbHP/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171FC606A69E
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 05:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 171FC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2XHBtXj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso4172088eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 21:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798090016; x=1798694816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=R2XHBtXj5QAKGFa5mp8gaC15w6Nhp8AXixK8jrPeZOfnaBQ+24v2m85Q3QVvTKLmEJ
         BdtQsuaFT1nEk3VOl/mJDXj8v6pMCN3gvbZx89c5z2ySRZXsCP2GUn0kWvNghalGsnPG
         ilaEIcHDs3gP2y2Bh0fWNUqbweoqpV2sveM1ifrQ3LE/lBjI6rWIXy9B0QpijpRTJCze
         gUSufFH8bWbzragg24BInrk2vPJAOHInWmr6qgL+NTblPa3OBDOF3uuvIJuEx59WtE8o
         Z8Kg/2ABdjSwmjGC3l0AM+L/VOGjxD952nKLN1L2TXSAwsFtloe14EnbJAJvfHcw1K51
         CaoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090016; x=1798694816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BMh4+XrlJTtJvxrKptUZtgP2u8NG7GNIwc3SUWmPK9I=;
        b=W0FoFW6gtX4wJiWMHLQJUBWm4/OVFYRFQoXNjB4lefvkI8/MndU0wB7B8lF6q2usa9
         PwsweOSZwmGLqerQV3M0Uwew3Ry/lbNPkCnugFP3A1G6dHUcRmU3sXgC2YCrw5674AEe
         DjMfSxXHhuCcHu12Iisjw9gOQNoSppoUW2aQSsr2B/gzCfJYmEJRUcDv7xMTPOXL0WC0
         ZD6el7Xc7I4krw6sburFrbO0LD9GpHeC8hLPDTsO6/s0WrAYdJAdLWvef9E5U4yFB8cT
         fEGRx+u2dfvZZER38qOu750IR03d5Jp8qjfPREjqqfHgnpcB+ZFWdr/julyZLQP/gF8Q
         X7Uw==
X-Forwarded-Encrypted: i=1; AL+hErG02yUrPcYkOmdpytmVNq7tAKgjfXy142U16N7y0mWhE6ebbzAF5ZwLIWJepGY3CDl9cQoX39utZOsHbIYUcKVEp7WW@vger.kernel.org
X-Gm-Message-State: AB4q+uGaITKaaygax+ddA9e3DIvbdrDj5nHeAn6DTZ2nBMO+VOvmJIV5
	VDfx+DyrXeM4zLfWdf4ZUm0i2FTM+DlmeJ1CfxylC0+FJeV+Lerl4948HnIV2g==
X-Gm-Gg: AZFdTZcb8TFcXLUwygp2xwMybUkW3YMP27kWsHDY/8ibWW29E9dGl5H8Pw0ACS3Q75C
	DfbANMVKAf178NwVCd2tgbCXTOzDpHFZM8zxr7UVIk7r2WmOR7JINkIdTyjBoiwOcd57Qjj2pZJ
	W7/DXDD8kaGeQzjl3RX2B4RYDwzD6hLP9C/RKn4PN6f9DTeBzgzVX2Tji01znYzB+azdZe9j1tP
	D+haKMnlXA4IGee1H304INVbbdE2sL1Q8Foaz84n/7Hf0TeiwAnvQEZoxk23XqP/eUwYP/+CkSx
	2htFWuzWMOoNOjfYVlNvyPn/GC8QQa1qH69wHJEAdul5RRpgIvE4Gn8hOc4QVrGcgoapifr5eb1
	QIXwbg46ZV3+u3Q+fsmeDoDJ8LETxi7NJK9nOFWTKqFjiEqmI0QB6yKhhAZnSJF1nUU43/YGIpY
	BvUNrbrbX6QsTvftEuwyazZe9ca7HGknfpNxn2dTYkbZmaM8mr+/Qyi6/2XXc59CHd6QGOsTWYE
	eJUlJZPHc2omIFQcBQhOabnfmGXj12fJj/iDJX3H6fQzDvSTLC3soEYJZlv9zXVOnLGXcLkEYPV
	ttwsLL9F64eeuppTErov3CMPRD/P/XjlppZRbH34k4+5CANZ6f7EoWkaH/GRyCcPuhEg8HQOL90
	S7JbTJEc6OGsoztY=
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38b1487af36mr11679610eec.4.1798090016013;
        Wed, 23 Dec 2026 21:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50310071eec.26.2026.12.23.21.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:26:55 -0800 (PST)
Date: Wed, 23 Dec 2026 21:26:53 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: linux-input@vger.kernel.org, hansg@kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: drv260x - supply missing Yoga Book actuator
 properties at probe
Message-ID: <ayys1-Mdc1o_huii@google.com>
References: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224022339.1755098-1-mauriziocasciano7@gmail.com>

Hi Maurizio,

On Thu, Dec 24, 2026 at 03:23:39AM +0100, Maurizio Casciano wrote:
> YB1-X91F/L firmware enumerates both DRV2604 devices without mode,
> library or enable properties. Resolve the Cherryview GPIO provider
> for each actuator and use private properties only when firmware
> does not describe the mode.
> 
> Do this at client probe to cover late adapters and rebinding. Avoid
> modifying a live client or reprobe from the tablet driver. A missing
> GPIO provider cannot interfere with fuel gauge registration.
> 
> Sashiko identified the original registration and removal races.
> OpenAI Codex assisted with the code, tests and description.
> 
> Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
> ---
> This replaces the haptics portion of platform/x86 v4. The earlier
> approach needed to find and reprobe already enumerated devices.
> https://lore.kernel.org/r/20261223231945.1332841-1-mauriziocasciano7@gmail.com/
> 
> Both DRV2604 devices bound and registered input devices on a
> YB1-X91L running a local Linux 7.4 build. Both used the dummy
> vbat regulator. I did not test vibration or the X91F.

I would prefer not putting system level quirks in the driver and rather
contain them in the platform/board code.

Thanks.

-- 
Dmitry
