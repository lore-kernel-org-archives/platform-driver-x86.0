Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344611;
	b=fngzfOiEkyF36V1LN9mhvsPGMjSrJzNSQkDIiPFf/Idp3YEhxhQhDiZS5+T4xoBf4NH2
	 zIuv+2FeTzhzLQ6A3ZhnMY26EtDXVLeQ0llyM5Kn/OCI3H5ZzJqFiw0LprXq6If8uhkAq
	 jUu6Y1P4h2U3E2SVqagoQHs+VLd9nHFdWDoBriWhKdhqh2HM8rLtGGZ65cVAXJHw9zyT2
	 cYLg13Y5NKFrHmCN4+UUC1BOBWktKXYxA/GY6Okr9Ovu1eMAhnDymoJmNsveKiNbOFfd4
	 ktALiCzZAsNHWGz/OqUpbMizrSKRLvF/zyWS9Wr4BLf8s58qYFOyplMgBq0pCai1ldg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
	b=Rmp67vLTsJt9sxhKlozrB/0AKZGhLadOyskUtYYciAlzIP7s0xkki+wRMptKbIeMkRes
	 hDcJVCg1VHmhA5Lx5Zo4yi2l4NLGN7rNeIFmuLfi8ijhXOhJ14fXI3NzpVVeeBgLt6atc
	 y6WPFdaKRWhLSI0pF4dkpucOW1rVZjNoIj9h4cWn6fk5rgg/cTSNUYZcDlHL18Pstowl+
	 y21XBDDUxgGVNzYPV/+qCaFTiHusvm/QHeCuqcC1XqK/PIuARs70/hM64ruFZQRSsx3JQ
	 wE8E7Yy0OIiIv+zxh1euIt70fhW3ADBYz5Hl/WzCV2uAZLDKbsX2BvsmrH5JSOPb0Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt97p+13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A65606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt97p+13
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-847ac7ccd85so726776a34.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 06:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344610; cv=none;
        d=google.com; s=arc-20260327;
        b=KmU1WTc2M/O94Nly9K5ILxg0q9a3MPRqr7GCZlETzL+kNlR8jaAOHJhFX/AYETJ2N0
         L8g+V1dj4EJLtxUJIXal+Dq/bH89aUHpj8bjSZLsCWxuFt0ghqTEki/9ToAua1yZfSQj
         5/GvUvPxBGXJtHB6OuLE8Hb/SanGy58AFryA/E+9Vt3gBG+sHNSeUCACFTZNl8IT6Djn
         L+ksSxiTv5l7a1Hv4boE3w/faC/dGnP3jK51krMH1P5O2MMuT1CCQ8O6SjYSz7licX6h
         YsG9omO4F7oKqmqV4JFZPHUQ/CVcd0xivotHY1AVz25EXxTYHh0ZtC1/2Sd1361gR3Qo
         9+PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        fh=vAwgPxKcjurjSJ2KPPXkbXVBzPvuoFjWfimFaax8U0Y=;
        b=btyPB7NaTnrBCKiqOOmf8nzMnHxA/2FSDuIoodpf/ggqX+jvbU/cPuFk7VOTIc5jJC
         JyrNpCODPm9sEzixwqjX75QlfOUIVxAo7Gue5ZT/ySD+RNE0LDjSAIbQOetQuWbKdqQ7
         85OeP23H4mqUfP99Qv1PsC0kRSMryJCWciJHWFdZ/iY4p0sRSYWmAtyzt3/6MNwaYHso
         ifkL3DlXrLbI+HPb10F07LV8SBZWvUMP1pcYg+yk/0LW15A+J5DInwiUlbgd5iFJSKoG
         PKQqcxYkRvHpbBiaN1WdbUGgBOkikAOprVjM37oY/R/k3iC0r4lw6rWMaMpLTuKckeqU
         WDPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344610; x=1797949410; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        b=zt97p+13INrXeJJbesehp2xZepLnxpl4CbwlpFSRZ4a3v2T6Rm3PTue6u0DIH2Sh4i
         BZ8c97QuY8GSiE+YHwrQ9niQyMLv+o/i1B8myXq6KwMwuto9KAK5URdfRUz7DVG+qwvy
         sWqsIIKvigh4UHpOz9IyEjr8AeSAJodmQmk0wT7KubvwRg7BZUAAW0W2XDtIO2kyEq+/
         FCj7kOevDVVR3fRDiS/RjuJYH/PfZmWnMEpTzB/9Xe5GMp/6dy+g/vRo4WRsCwlFaheb
         SSqVUSAc6xMLn0eYbapDp9mxiXxOyGiOUAnTQV0UCKu7gJlttHWU2KjfmvPLGfQBVuuq
         Rs9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344610; x=1797949410;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C+UKLNQUEzeJfjCEj3yURyntiFiwH3o9eIWBx7hO5po=;
        b=XSFIjihSIWhe5MgB/ct7a25wdN5bf3+FrEyIwcwIwlKVKN3AzYaqrNijmJoqZ0EuK/
         1QUVqabN3HscLKJwmj5IXY74EpwJhESTiTfwwlWADVGV3vL68NaGkd8PFvhlstH21mx7
         UMBIpC6IhrgqQrYhB/LmMLDjPrMSA01l9g/wSC/oOTt8a5PbY+CeTMkC/E2H/4KYu+Fl
         qGpFp7aZqgL/W4gFp/bpZQJAKpw9F0gjs+uIR8lyRqcJWTOgpVBDuqDnEC8XHlVc6EBd
         q45ciIfXxm11pEscWvJfxXkaTbtwq/bGKztre3jXTnMh5AK4bL5QVqy8RZm/tu9DV0TU
         XqeA==
X-Forwarded-Encrypted: i=1; AL+hErGAKSh/Mn4PXbOId06LtNWqlk7PIsUVDEGzrXp6fpwIfIptNFv4z0MQ0+35dqQxE/pBElcvSQLedrTz56c/NjYY6UOh@vger.kernel.org
X-Gm-Message-State: APuU4Z8z7QiWRVprzrpGgWS6bAJYYaMRW4l9jYUr8gPoqhezQQ9XTY8U
	B5B3/iLDBns3SJoqFZzTWiHHoA16v72sSNho7+bsW2Xx4D+AGJhITpJfmwuiUgq79NmQQq2CK5q
	90KyESEW3hnaScGbHPzgWOt2bmDRk5uA=
X-Gm-Gg: AZFdTZf95k6EMe9KvLX95CGhK+ehO/nXvF+V9LCMbKNkBEDtRNhEk6VyjW1UyncicTI
	/6DICM0oGbz27CEWcH3Zzyfp6ur3eFZnt6URXeDmLDIVIokD66fMBW03mi+40VxTigfI2hSMgjj
	NrhIYtmX+2vv+cTM+G7FRGVy1iuV4Tj3eCblrIgw07DQ5/eiEqqCoFeIzJ+ISlq2AJl3KcB/6m2
	qJWY+ivW7i5G8aqZLEOFRfOEfW5BVJOVbl3BDhjIlb4qFYuQSCO/Rjdyf0CmyTonSrV8UG+H698
	aZhHkZJs3Ev9LzTlWyiI9JaM2C00rhYdQnDpF4GqETjCfzi3TpZp+/wls2nr4DXb+xQax7+jtYn
	b8PuEvNTHabcYcK8vVQphQs7eXy0Kg8IMjXTkTbcKv3xVgQF+YXXn7XThDDq7nQOFKA8yQgacWi
	rboMuqGS1Ea0ACDK91tzUi
X-Received: by 2002:a05:6820:708c:20b0:71b:3f10:c4ce with SMTP id
 006d021491bc7-71dfa176d5fmr1244375eaf.41.1797344610022; Tue, 15 Dec 2026
 06:23:30 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214191639.58031-1-shriwand@gmail.com> <44f92269-fc38-44d7-91f2-045e72852953@kernel.org>
 <ayCE2-MasvOopBgL@ddadap-lakeline.nvidia.com>
In-Reply-To: <ayCE2-MasvOopBgL@ddadap-lakeline.nvidia.com>
From: i sh <shriwand@gmail.com>
Date: Tue, 15 Dec 2026 15:23:19 +0100
X-Gm-Features: Aa3M54oBD8c_TRCYfNrEf2bXsmKu_q8pC5Trm8Sbn669cPXqUF3PsTljtT89G_I
Message-ID: <CAPe849hKxgdu=WC8zXeRtLS0uqGESQUuWBLDtbXU2HtLAq1oag@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] platform/x86: nvidia-wmi-ec-backlight: Support HP
 OMEN hybrid backlight via CBL1 quirk
To: Daniel Dadap <ddadap@nvidia.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel, Hans,

On Tue, Dec 15, 2026 at 12:07:55AM +0000, Daniel Dadap wrote:
> So if I am understanding the description of the problem correctly, this is
> distinct from our usual "the WMI interface reports the wrong device, which
> causes Linux to register the wrong backlight handler" problem addressed by
> the current quirks to override handler detection. It sounds to me like what
> is happening here is that:
>
> * The backlight driver is /supposed/ to be the EC backlight driver, and the
>   WMI/ACPI method is correctly reporting this.
> * The implementation of the WMI method has a bug which makes it completely
>   ignore what's getting passed in the WMI method buffer and instead gets
>   brightness levels from a mailbox in the Intel OpRegion.

Yes, that's right.

> Ivan, I assume you had already done an experiment to establish that forcing
> the backlight handler to "native" doesn't work around this issue? If it is
> enough to just force "native", maybe the CBL1 issue is a red herring, and
> this is just an ordinary "detect" bug.

Yes, I tested booting with acpi_backlight=native in Hybrid (MSHybrid)
mode. Both intel_backlight and nvidia_0 are exposed under
/sys/class/backlight/, and writing to either one has no visual effect on
the panel. In Hybrid mode, panel PWM is controlled by the EC via the WMI
path (unlike UMA and Discrete modes, where intel_backlight and nvidia_0
work natively).

> So it's possible that the "backlight proxy" we've been talking about might
> help, but that depends on facts we have not established yet, and we might
> need to enforce an order (native first for set operations, assuming the
> Intel iGPU driver updates CBL1 indirectly somehow). If it happens to work on
> Windows e.g. because the Windows driver for Intel iGPUs updates CBL1, but
> the Linux one doesn't, we'd need to update the Linux driver accordingly.

I checked this on the machine (Arrow Lake-S [8086:7d67] running i915)
and in the driver code. Even after adjusting brightness via
/sys/class/backlight/intel_backlight/brightness, OpRegion offset 0x208
(CBL1) remained at its BIOS boot default of 0x80000064 (100%).

In drivers/gpu/drm/i915/display/intel_opregion.c, i915 only updates
asle->cblv (Mailbox 3) in asle_set_backlight(), and doesn't touch
Mailbox 2 CBL1 on normal sysfs brightness writes.

So with the current Intel driver, calling native before
nvidia-wmi-ec-backlight in a proxy wouldn't update CBL1 yet -- we'd
either need i915/xe to sync CBL1 on brightness updates as well, or
handle it another way.

On Mon, Dec 14, 2026 at 08:25:23PM +0100, Hans de Goede wrote:
> Please coordinate with Daniel to see what you can do to help with
> implementing the solution which I outlined in the second email
> linked above.

Makes sense -- I'm ready to help implement or test another approach on
my hardware if so.

Best regards,
Ivan
