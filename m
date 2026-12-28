Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427618;
	b=W6sz1NdKTPcZsXXm1ZOfNlr7noJE4km/rDcl/LTVLx+ha4qhSR/1zP4ompnRT5p+q7mb
	 EnmKtRw594gYAX/1DQoS+HDh+xGQ2JtcJvEWacuh9XI5vxyyddvkN3sF8SuC15eDJitYw
	 xlconmYCASa6d4KHrsYwMWSWiwuHVHD6xrBSzPscVGcsOIsLzqCmQznuoXJvmlAroTkA0
	 gtLbnBrNrYOk+2odLa3TiEgGLO+svqRmCdmwml6LVM377BmcTtVBzyutRFEo5XPFzC5G+
	 5MlxqmPUtL/oldpRAFegwMql+O4wf7BLA5w9LjLQm4JClyXmrhLgKeIatw/wemdXuZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4MwXAS+wYBOJ/0HudvzGx1d3VhemQxuCAwied14VIdA=;
	b=QfA8y+bU73a0a2ZHuqS2Csz8C3vZ9ESKPBBdgniCw4x3ryyLUKNDgf2m8RbYrF+ZDRhL
	 jsPena3tCgHORStvF/nRHutY6ba4Amv/nCo7OBB0ICFW5xJRYkeDtiXqZU2HBLF0kFNu4
	 IHAe074KhC6BdF9++wMDSUAczDImd6u6vqCZu94jfdru1e/wsgwAnoubiLLgE+AaNtFPt
	 qY4bAMZ8o7IAKD8WrWOB5vyG/aSASIMFbiYDS3apD0o1BVVMSCTc8FDmbSBoqOTdW9PXm
	 re0IBcXqIQkyhyOgVZDxo27WWQPQvcVOakoJkYbPjXrljD0M2qLSB5dkcyFdwNsbCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjSgH706;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9ED606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 03:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjSgH706
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1765960b3a.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 19:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798427617; x=1799032417; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4MwXAS+wYBOJ/0HudvzGx1d3VhemQxuCAwied14VIdA=;
        b=pjSgH706pdWVmSCOBqc0ouvBdY/V80n/bin/uRfRCmrEv+mlpNk95dg+aE9h0J6t4r
         6/bSty0Mi3CJkors3F6ZTDL75Cy5nFjIvWVlj+NfToxZtOnYDH69ohNB1XOGgWmpUiad
         XdTBWYVnKxTnb4VdxnAk3TfjfC1OvOTkfxgl9wuAW7qE9cNajZVtuwKQvZRgPwBK2SNr
         AnjfJEscZW0IV/5aHXYhST81rkSOFP2UPt+83le1N/lXhFEBzngHcf7jlen8TESmAr1b
         Z8UjXi9CqJzUTUKAVIzv0wwUy7kjdzgMlPNpY8fF25t2pA52ONmPsGmFZJg4ij1Ebuia
         x2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427617; x=1799032417;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MwXAS+wYBOJ/0HudvzGx1d3VhemQxuCAwied14VIdA=;
        b=DH6GzxAwcY5+uPDc2JtgybyIy9/uYDEF4jBzt8qU8cqUnuDvIIII8zDaQMl4y2oo2b
         UCo9RCzIfFmlP6ZVyayyqxS/RnlNKLEiqprveycV9xuoa65sBMy9A8wJIX3wMteC2Yb/
         H7zHRYffVH3CnLmE6Phmt/WhBt72XzOirzZH9PBEfqRJdyppnUe3eLCRo0QbHECElgwf
         XlIevTlm3F8wOmp8ToHgG3LLA6QhVUIN8Hbt+d9jsQ+nmYU+dqto3e2hkOjAR35itYvM
         gIWyFomMYS7ACOBm7vqIENQ5aieWin0OpHi66Eie63/DxfzJsylLiRRhCCdinVTI1l4f
         TluQ==
X-Gm-Message-State: AB4q+uHF36XgyFrLcidMveDUeOO+0Gb2jwYtVibt4+ycRbDjo6Mn33vJ
	Sxi5vdI+RP/Ox2Iq9QRzxPciqfUp9b4vDhmsWKpkUA4aeT8USKDlhEJf
X-Gm-Gg: AZFdTZd7Fat2+vMPMcTpmSWQSRcV3kyBVWcKkU6d551wrm82CI+EMsVQnUULWuChKP2
	/bXImyoe12L1Gzf/cDgObtdlcdc9o5hEV+WCL6bICpT11Fij7F7UuT2IA6dMy/Rf37fIpziut5I
	9+HkFva1wAcoMwZ4f909qDKj0EXjcCO6of1dE+IKC3WZM8I1CXaxflFvHJrR+FKtHe3TrF2C/Xp
	2ZYKNjHzQjGTxgaIyPKOI1zUzSmEkNlOuNJ4KmyMUBpBUJ90Wl43oo+iUthtH4KbcaRZe/1wejn
	OVGZOwOX8gkSFdaKBpzSeHUTuHsBP34EDMfYUIdm8xPgM30iAWNABm2nZ3FnJVVqMBMdbeQcngL
	d4Ci25CnCf/YaeJWnnlGZEffn7GH3KW2lZSM+CXBun04YQOarF91+lb7BS7fuQ6HGjdJZfWPMDH
	tEkYGzWrHS1JYuuJbc8F9KfUVqEuTT2MSZtrg1+yNlFlOBoNgFQVoK9SjxytLcrLAY2NkRCCPWy
	qMyan9Ro3Xpj80beIh7BrQFnCIeIxGjk1KiEijuNaVJwwrcp91eIDKndatplTz9doXF6ttXGpCE
	5rJqYjkWRYo5z+CLBDQpPimgMT8woVJOrBi7pmhuRA==
X-Received: by 2002:a05:6a00:1704:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f274e081f5mr14184394b3a.37.1798427617010;
        Sun, 27 Dec 2026 19:13:37 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm19137003b3a.52.2026.12.27.19.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:13:36 -0800 (PST)
Date: Mon, 28 Dec 2026 11:13:34 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Alexander Afanasenko <aomiki.iki@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, 7z0423arsenova@proton.me, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Subject: Re: [PATCH] platform/x86: bitland-mifs-wmi: Support Full Speed Mode
 on TM2135
Message-ID: <azHS3UC6yy3ir-fc@qby-laptop>
References: <20261227224340.412940-1-aomiki.iki@gmail.com>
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
In-Reply-To: <20261227224340.412940-1-aomiki.iki@gmail.com>

On 26/12/28 02:43AM, Alexander Afanasenko wrote:
> Commit 003dccb94a84 ("platform/x86: bitland-mifs-wmi: Add Redmi G
> 2022 (TM2135) quirk") introduced a three-profile mapping for TM2135.
> 
> However, some variants of this board support a fourth profile, called
> Full Speed Mode in the BIOS. Selecting this profile using Fn+K causes
> reading platform_profile to fail with -EINVAL, as the firmware returns
> an unmapped SystemPerMode value of 0x04.
> 
> Inspection of the ACPI tables on my Redmi G Pro 2022 Intel edition
> (BIOS RMGAD6T0P1313) shows that the firmware distinguishes between
> hardware variants using the GPUT ACPI object.
> 
> Both the Fn+K handler (_Q0D) and the WMI method (WMAA) implement
> Full Speed Mode for GPUT values 1 and 3 when the firmware reports an
> AC adapter rated at least 330 W. My laptop has GPUT=3 and comes with
> a 330 W AC adapter.
> 
> Read GPUT at probe time and select a four-profile mapping for these
> variants. Retain the existing three-profile mapping for other GPUT values
> or if evaluating GPUT fails.
> 
> On battery, the firmware silently ignores requests to enter Full
> Speed Mode while reporting success. Mark max-power as ac_only on
> TM2135 to reject such requests. Applying this restriction to
> max-power unconditionally would also affect the Xiaomi Redmi Book
> Pro 16 2024 (TM2309).
> 
> Signed-off-by: Alexander Afanasenko <aomiki.iki@gmail.com>
> ---
> 
> The driver object was built against pdx86/for-next with W=1
> without compiler warnings.
> 
> Runtime testing was performed on Linux 7.3.11 (with minor compatibility adjustments):
> 
> - Fn+K cycles through all four profiles.
> - Selecting Full Speed generates WMI event 0x16 with value 0x04.
> - All four profiles can be selected and read back through sysfs.
> - Selecting max-power on battery or USB-C returns -EOPNOTSUPP.
> - nvtop shows dGPU power limit changing on different profiles.
> 
> Codex (Astra GPT-6.3) helped a lot with analyzing ACPI tables,
> understanding the codebase, its history and conventions,
> brainstorming ideas and drafting the commit message.
> 
> I made the implementation decisions and tested everything manually
> on my laptop.
> 
>  drivers/platform/x86/bitland-mifs-wmi.c | 31 ++++++++++++++++++++++++-
>  1 file changed, 30 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faadd..ba7845b73926 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -92,6 +92,7 @@ struct bitland_profile_entry {
>  	u8 wmi_val;
>  	bool no_set;
>  	bool battery;	/* Set in place of the AC entry while on battery */
> +	bool ac_only;
>  };
>  
>  struct bitland_mifs_quirks {
> @@ -139,6 +140,30 @@ static const struct bitland_mifs_quirks tm2135_quirks = {
>  	.skip_ac_type_check = true,
>  };
>  
> +static bool tm2135_has_max_power(void)
> +{
> +	unsigned long long gput;
> +	acpi_status status;
> +
> +	/* Firmware exposes Full Speed Mode only for GPUT values 1 and 3. */
> +	status = acpi_evaluate_integer(NULL, "\\GPUT", NULL, &gput);
> +
> +	return ACPI_SUCCESS(status) && (gput == 1 || gput == 3);
> +}
> +
> +static const struct bitland_profile_entry tm2135_max_power_profile_entries[] = {
> +	{ PLATFORM_PROFILE_LOW_POWER,		0x02 },
> +	{ PLATFORM_PROFILE_BALANCED,		0x01 },
> +	{ PLATFORM_PROFILE_PERFORMANCE,		0x03 },
> +	{ PLATFORM_PROFILE_MAX_POWER,		0x04, .ac_only = true },
Hi,
This is equivalent to `.battery = false`.
> +};
> +
> +static const struct bitland_mifs_quirks tm2135_max_power_quirks = {
> +	.profile_entries = tm2135_max_power_profile_entries,
> +	.num_profile_entries = ARRAY_SIZE(tm2135_max_power_profile_entries),
> +	.skip_ac_type_check = true,
> +};
> +
>  /* Xiaomi Redmi Book Pro 16 2024 (TM2309) */
>  static const struct bitland_profile_entry tm2309_profile_entries[] = {
>  	{ PLATFORM_PROFILE_LOW_POWER, 2 },
> @@ -458,7 +483,8 @@ static int bitland_profile_set(struct bitland_mifs_wmi_data *data,
>  
>  	if (!entry->battery &&
>  	    (profile == PLATFORM_PROFILE_PERFORMANCE ||
> -	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE)) {
> +	     profile == PLATFORM_PROFILE_BALANCED_PERFORMANCE ||
> +	     entry->ac_only)) {
>  		ret = bitland_pp_check_capability(data);
>  		if (ret)
>  			return ret;
> @@ -976,6 +1002,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	if (dmi_id)
>  		drv_data->quirks = dmi_id->driver_data;
>  
> +	if (drv_data->quirks == &tm2135_quirks && tm2135_has_max_power())
> +		drv_data->quirks = &tm2135_max_power_quirks;
> +
This is not recommended, please add new quirk items instead.
For example, we add the is_visible attribute to bitland_profile_entry.
>  	if (dev_type == BITLAND_WMI_EVENT) {
>  		/* Register input device for hotkeys */
>  		drv_data->input_dev = devm_input_allocate_device(&wdev->dev);
> 
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
> -- 
> 2.98.0
> 
