Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465954;
	b=GW5h56Dd0+ahlRW2YyENJLygt3MUzwjvczr7WLINsL+ZzL/h/n14cTHLFmJ3Bx/F+Cvb
	 vjrDgEJE3dnFJBAOSzkF6VvaoLmzmaTZeyrTLadMj2gLSPrrfh8CK8uekHpHep77mSw1S
	 zfSa9Uqfc+Bl0BjSvR1W+rgndGF9gqyc4pfEdSIvaZGDNEwGlvrGu2E2+UDXBeLvn/W1r
	 p7xZ24m8HJ4EB2YpZ5He8qgV+ZjYQLhRJwVeEYEv+eFM8ATNjXtm0uMmnkpC8Ma8SrdjA
	 p0ujmihnBPrAixzy5K8mkFvKc+Qht6DNq1OSt2CVz5MthXMypJAiEsEUJO0FGF0NNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1hx3OZ3ILh/VhO/M2xhqc56qko5W+7x18B6guuUM9zE=;
	b=fYRqDAL9wRz5kXvfYnRsyZ8lxwZpHhuX9F/ksnPjrqBXL/+Mvqup7WFI9lSaW4MeQl4n
	 TGNSjPHIPV27uMnRifdWLkwsSFlG/1D8D3iMOsGocGSFuSYJq+T9qiY9vyShEqTmkiTJz
	 pDH6jAZSrFgYa+/ywzkgawIj8AIbwAo1XF+8rAF3JlQKOWply4k734Ot2A8JogTUSbDSI
	 PI+qI6RT3+lUL1QpkM2pvjpdZ0OjJTodXpw+xDJHknF3zX8/YW5fRHs/W3YEiSdmUFYG8
	 PrijpeBUPHhZeEwOMQi8eiMW2AOrzzjehClhit38gNY+WguFq8GxWYoBr431FfGRcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdKuxL/r";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B413606A687
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 13:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B413606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdKuxL/r
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so2325122b3a.2
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 05:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798465954; x=1799070754; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1hx3OZ3ILh/VhO/M2xhqc56qko5W+7x18B6guuUM9zE=;
        b=QdKuxL/r0ocqFDeCbVYORGe9Ap/Lvv6Q7qmD7yNMFpbZmbzoKqGV9DlPo6rVDXKsxm
         K3V3Xv/vy6vG89aUWq5RX/hnu8RzmH6o9J++NFfghKukDibDFi95acuj9odRGTeCp3+z
         HgRmxR41uqQlbAw5dH50z8MYYV3NUvdBDTQUfNS09xJsOHLZJoet0FL0kDoG7pFfErlm
         UNRD2PlvW3uye+3ZA/zNG45XmtHw10srZHvZZKbqAj3hqR8wKMhLsZkMGJBNOx99YIOc
         KeN5+bgYrXNTNk1E4awRyp1qx0YPJ0uXyQKiX7ovjDXnjV0IdhjoDtpzGuISoJTKfJl1
         vPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465954; x=1799070754;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hx3OZ3ILh/VhO/M2xhqc56qko5W+7x18B6guuUM9zE=;
        b=av1Y8IIZkSIfhXhdTn9mBXCUjIh4pUnVlzcxBgz21XG172ST5O+rSnix1SrSzwUItq
         cMyHx36ReEEu5M0WhrBgucg41zwY9tHvvdgPB7eF8qKqG/aj/3Kjk7sVC0xfObl2WY4q
         empmpVkbM5FhKIIwHcZIZdp5Qks969t4H8Y03acj+hI0FXt4KQioSK5C158urEhWjeKO
         CnbhFu3eKG1JxvjfTThuPRWfqVbFEDZ4665FJjCj/e9b0/6Y4h3tjCEkVgXjcH0ELmBu
         mgyYIv+UXfGQmgLtkNmvmspCPJroX+Dz7uf7OgdjV3VCf7ddy/kBPEfIYsVLeQAKpY0X
         IoVw==
X-Forwarded-Encrypted: i=1; AL+hErGFHL80ljsvoptr7nV7khgZ6UOPrJyVqIyDaB11h9BFTxFlhpznIR9N+eC79XjIXCOaL+C3ixc3vU18GAL9fzpfKLHi@vger.kernel.org
X-Gm-Message-State: AB4q+uHNW5bnm8SMMCHWtZcVRgZVxYqptslAXOwPfdXhUD/GKgIDhKA0
	h9V2YwsqkODo3NsJw6Yu/55wKZm6fULXwGNr6LMGk7Oz8qJt5A0qRqrZ
X-Gm-Gg: AZFdTZeyBih+qNqdvy4tNWP+QW1hHzloml9CZsYUObxTNTvq5XsVdX3x8BdlwND3D74
	ECS8eHPZPZAtJW4GpybrKeB12sox1DnOR7NcJZc0BbjPgPu20hVwKUq4v5FUWXtoiZQ0pr+7z0m
	99zfPIpLWJuuILqURdtAVADiAndbLHpXMhNfMxNmYxd7kcS9o1g8/YEbL+5azeRow1e3SfZVP9C
	y4rLXKoNabNJSMW9yG++JhqdTN5tqlyRMktGaDa7dTYM/gGYVkx6eLY40lmjEv7OnkgGu51I3x6
	EveCXFJWGai3gUs7xYs6HOg8TLhXDCllcMP1AHiyKs+V2Vf5ffOZHOjBxjik6U6wmCroK7nqxsg
	S6RPtlFsPcerYKrfP63Jr3yJ+d4AlozCJzY+Pq2Ah5wjN06vPDaaFKm5MPiUzInbYFIj+1E62A5
	KsJ+clTPA2DPFCO2okxeIC3dAuE8Z99SCw7V843yoHmEXX2+bSQJGyi8m1phSsRO6/DcJmVUHmc
	CpDiN1s0X5Yjf1+3yy9DWqmhwYx8eO0yW32WxzTNUNHWia1rukpTgKNN6ihKiJ2nCMN4qK3DXT0
	XBdSO4xOQt28Xr+SAEFCVwo=
X-Received: by 2002:a05:6a00:189a:b0:8e0:c5fa:cd1 with SMTP id d2e1a72fcca58-8f274de8185mr14367366b3a.57.1798465953689;
        Mon, 28 Dec 2026 05:52:33 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm20315873b3a.1.2026.12.28.05.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:52:33 -0800 (PST)
Date: Mon, 28 Dec 2026 21:52:29 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: qianywu@gmail.com
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, Chris <chris@miget.com>, 
	bozhenpeng93@gmail.com
Subject: Re: [PATCH v3 0/3] platform/x86: bitland-mifs-wmi: Add Xiaomi TM2424
 feature support
Message-ID: <azJnOtPezhqsccjW@qby-laptop>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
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
In-Reply-To: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>

On 26/12/28 08:09PM, Qianyou Wu via B4 Relay wrote:
> On the Xiaomi Book Pro 14 2026 (board TM2424, BIOS XMAPT4B0P0A0A),
> several Bitland MIFS WMI functions (GPU mode, fan speeds, keyboard
> backlight brightness, max fan switch, CPU temperature) are unimplemented
> (0xE000 / -EOPNOTSUPP), while function 0x1000 sub-command 0x02 manages
> battery charging end thresholds and 0x0A00 sub-command 0x05 controls the
> microphone mute LED.
> 
> This 3-patch series adds full TM2424 support on top of pdx86/for-next
> without altering existing models:
> 
> 1. Replace unconditional legacy feature registration with a
>    supported_features bitmask in struct bitland_mifs_quirks (keeping all
>    existing features enabled on legacy models while disabling them on
>    tm2424_quirks), hide control sysfs attributes on the event WMI device,
>    mark CapsLock events as KE_IGNORE, and let WMI_EVENT_KBD_BRIGHTNESS
>    reach the keymap when BITLAND_FEATURE_KBD_LED is unset.
> 2. Add native battery charge_control_end_threshold support (40%..100%)
>    via devm_acpi_battery_hook_register() and
>    power_supply_register_extension(), plus depends on ACPI_BATTERY in
>    Kconfig.
> 3. Add native "platform::micmute" LED support with default_trigger set to
>    "audio-micmute", suppressing the synthetic 0x21 echo emitted ~150 ms
>    after WMAA updates.
> 
> Changes in v3 (addressing review feedback from Mingyou Chen):
> - Drop "MIFS v1" / "MIFS v2" naming throughout commit messages and
>   comments since TM2424 shares the same WMI GUID and data structure.
> - Patch 1-3: Replace individual bool capability fields in struct
>   bitland_mifs_quirks with a u32 supported_features bitmask matching the
>   BITLAND_FEATURE_* convention (keeping BIT(0)..BIT(2) aligned with the
>   WUJIE15 PRO HPT series).
> - Patch 1: Drop the unnecessary !data NULL check in
>   laptop_attr_is_visible() (keeping !data->pp_dev to hide control
>   attributes on the event WMI device).
> - Patch 2: Update devm_battery_hook_register() to
>   devm_acpi_battery_hook_register() for current pdx86/for-next.
> - Patch 3: Sort added #include directives alphabetically.
> 
> Changes in v2:
> - Patch 2: Serialize bitland_charge_limit_get() under data->battery_lock
>   across the 80 ms threshold latch sleep in bitland_charge_limit_set().
> - Patch 2: Round valid 0..100 percentages to the nearest supported
>   threshold (40%..100% in 10% steps) per sysfs-class-power ABI instead of
>   returning -EINVAL on intermediate values.
> - Patch 3: Replace jiffies with a 64-bit monotonic ktime_get_ns()
>   deadline stored in atomic64_t (0 = inactive) and gate echo suppression
>   on the mic-mute LED feature flag to eliminate 32-bit INITIAL_JIFFIES /
>   wraparound issues.
> - Patch 3: Arm the echo suppression deadline inside data->lock right
>   before wmidev_invoke_method() and clear it on WMI call failure.
> 
> Link: https://lore.kernel.org/r/20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com [v2]
> ---
> Qianyou Wu (3):
>       platform/x86: bitland-mifs-wmi: Describe optional features with bitflags
>       platform/x86: bitland-mifs-wmi: Support battery charge end threshold
>       platform/x86: bitland-mifs-wmi: Support mic-mute LED
> 
>  drivers/platform/x86/Kconfig            |   1 +
>  drivers/platform/x86/bitland-mifs-wmi.c | 410 +++++++++++++++++++++++++++++---
>  2 files changed, 379 insertions(+), 32 deletions(-)
> ---
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
> change-id: 20261228-b4-bitland-mifs-tm2424-6f35d9c76168
> 
> Best regards,
> --  
> Qianyou Wu <qianywu@gmail.com>
> 
> 
Looks mostly good!

One potential conflict with recent patches:
Bozhen Peng has also proposed a bitflag feature system, so there might be merge conflicts depending on which one lands first.

My preference is to merge Bozhen's patch first and then add the remaining feature flags on top of it.
Ultimately I'll leave the decision on the merge order to the platform/x86 maintainers.

Feel free to add
Reviewed-by: Mingyou Chen <qby140326@gmail.com>
