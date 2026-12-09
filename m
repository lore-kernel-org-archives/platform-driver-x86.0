Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784305;
	b=U6DKJF31tfEjsMQFdtrKVVkIYLuIIBUXv3mQUwteMNG8+m+1QAzEnS4Y6QNc8/VQUwFh
	 Vfi11jqlMbBnl1EfpdAJ7fqqhJULrhS3nwkqZQntWzPvvVBwdVUrz1RLQOb4Fyr6TlNWO
	 RtoO0tJTaPyX/f1hvCHeNyjSd9Z2+uNOkbtdh+emR/9Kp3KALbNlvVLXbcJ95AwtYHi97
	 IM3XVe+NIWhSXh9WeS+Nilm6Mcja9/JXQES5vAYtIj66dlHRqBn0SdpSrnMcMhjXWdas3
	 gyjpNTeDkzS1Hv6mupCbe9Tt7oCI4MpAm+bVG5ONww2nehXIWGGuig282q56kdkQG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
	b=C83bQMdiYjAJPx6/EYmSYYNHCyxpSQzZwy1OpOGKcfYjy+ftzmn+hNsl9H75BGix87/v
	 Nx24Qlk0jefPcQCRdMtmIean5XlZer175OemyHMlKkZPPudTuDT+Kvcd6BUSXaAOBdnnn
	 Y+6ba7kScdsxeL1YvTxBK3sRA1bM9vpwRE3p2Dbv8TjgQG37jHTO6CxdDGFDQl01g/Xr2
	 6T10d9eh4YqqJtmYnMMjOP+wSduHT14JkOUciVVpKIO48U74/c9l3mnpXsO2gYvarHfIR
	 kNDGMl4/V5cSdqkgNNciWshvlhJjqfXSIRHx9cc2PJPkNt69i5VE0R+GdIf8I0rMXvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5m1goYM;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB15606A336
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 02:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB15606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5m1goYM
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so974702eec.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 18:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784303; x=1797389103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
        b=s5m1goYMXGjD6k2LCCgNGFwSwGrPExd9PcacO3eDJbs1SxQNzICqOqCPa6jHhoNsQY
         GhGYqDvRGrUzB1enkulZ7Z43oiHOM3Mkgw+mB/lpbh8ROtUs4ZF8AR9DSgOVjaatJD5X
         Ul1j63PtMMEf78tZnDBxYi1JTy8Cnah81hcZb+uoeeCtWschW9HIRWuGusxoe16jh4SY
         AQbD+QdARacNmyl8SqugFdIkCwbJZaF/5q0Yxk3gY2RBkN9ARGf+o9jfl8ZlWoqXgnDw
         b4cYD6DI470t3kAD3NZk5NcsYnuWemuNPy0RuM1fcJJBIelxkaa1WEqzZSwcN5/zXfNk
         4JXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784303; x=1797389103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVyDDWRz1+2mfPKOwOTrzJhYC81b1O6KdcRv9RklqEo=;
        b=syJMoWtMNDuG0JC2DQJjKrSIiD+pb9QN55icNuqdEeJff38WUBQRsIh+SSCZqCO4PH
         7HqbFTDF6iVdGV5xImjG3yE6haDx+f2VcY/JTlz7KkUx7FT8aCVwETqCurdUpzJ5eFm+
         SMr8W9Vrj2Dmmfpc0mrLyup1citGc/9w+xdBlBdpnJWSrIacO58CbkdTL3O3/OezMBhZ
         axIysLxZ4ZTDos1RFfnqA8cYJax4ZWa92fImt1CaGZj7X/IRGzcLwh4TTPH/Xwl4w4Ne
         nNdbkYhcXo1jLIuzCLbxxdyc0V65uTlBMxh5Akj23Vql8ty+iqYCSN0RVRuCZryX8Gxu
         92mw==
X-Forwarded-Encrypted: i=1; AL+hErEF+O/ilupCGpsZzOI06pMvbD0LX5laNYPXPqzsInFhoTYQZXSA57bW5wpdPjX9HMCiD9QBUGx1upLpoQq3hfJltyPk@vger.kernel.org
X-Gm-Message-State: AB4q+uH2+yrP9K5ErmE/OjyNhuVNmEb0KieF/So89ozscn6rrW70I1iJ
	JnfP4iroZPJKGMksTEXXF7JIEMv4g4v0yoUAXvWJRq2lHqGSPZKHrifI
X-Gm-Gg: AZFdTZfXswl4kqZHp7tQEb60qHlSvZy/TdXzb8rQppMSQUh8/4xABAYttPDVG1a6y/u
	O5TR4mJ/0VRW9M81uP/kdhWYA2XLa6WUngA0x+vK3kwrBauvEedZau8U2gAKWGwsrBOe10yLMQG
	/zBS/EbwUTeXJxtnByDn9CWILzqj1Ozmd3FqKcc4gXXsNVinVJw4oeBXil+fbFouLROPWaaESwQ
	rmk1/nSY8ce14J3X4JUkK26Fd3UknO2LY8afyU+XUI1+wssUkzYvPPs9HZOdleMzTYNZ2Fw6P6N
	Wee8oGwVzyyp7Ma/jRjign5qvYIyzL9sSYvrXYvWfC8ZtNAxLL1j3R1gLg4ZgPRltOLn0cBhVAr
	hNTOJBOhD6mCCaTQpQCaYHdb3Irq5DPSzqPbeKGsMiAtnJ1fBo/q9H7JODzHoO3cKaG0pz4yAS8
	PFvLoeIIn/fcodWdlg7qTYka4VbKNK5/5k9eJh+5kOuj5vxzS571NOh6nIkPGJGGJuKTxMhba/z
	CmTMzVGL6qm3tJyrJdMjQAlxKJjO8JS7PivolqvWvf+r46NE7q++BXwy5z/+lcaPbiln0DSy5WD
X-Received: by 2002:a05:693c:87c5:10b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389bc3195a2mr1305164eec.11.1796784303142;
        Tue, 08 Dec 2026 18:45:03 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2400294eec.16.2026.12.08.18.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:02 -0800 (PST)
Date: Wed, 9 Dec 2026 10:45:00 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/4] platform/x86: bitland-mifs-wmi: Describe optional
 controls with feature flags
Message-ID: <axi_MRwAnuspxi8H@qby-laptop>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
 <179667650886.19611.4088135354660396764.wujie-hpt-v6-2@gmail.com>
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
In-Reply-To: <179667650886.19611.4088135354660396764.wujie-hpt-v6-2@gmail.com>

On 26/12/07 08:00PM, Bozhen Peng wrote:
> I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
> on HPT. Use a separate feature bit for each control so models can
> expose the controls they support. I enabled all three bits for the
> existing models to keep their attributes and permissions unchanged.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 41 ++++++++++++++++++++++++-
>  1 file changed, 40 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 2194eaa1268219e56c47d9fb1ffb7cc475b3ce39..50369251a8c3039b2f41fece34647b8b20d646a5 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -102,9 +102,18 @@ struct bitland_hwmon_config {
>  
>  static const struct bitland_hwmon_config default_hwmon_config;
>  
> +#define BITLAND_FEATURE_GPU_MODE BIT(0)
> +#define BITLAND_FEATURE_RGB_MODE BIT(1)
> +#define BITLAND_FEATURE_FAN_BOOST BIT(2)
> +
> +#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
> +				  BITLAND_FEATURE_RGB_MODE | \
> +				  BITLAND_FEATURE_FAN_BOOST)
> +
>  struct bitland_mifs_quirks {
>  	const struct bitland_profile_entry *profile_entries;
>  	size_t num_profile_entries;
> +	u32 supported_features;
>  	const struct bitland_hwmon_config *hwmon;
>  
>  	bool return_code_at_end;
> @@ -121,6 +130,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
>  static const struct bitland_mifs_quirks default_quirks = {
>  	.profile_entries = default_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  };
>  
>  static const struct bitland_profile_entry tm2107_profile_entries[] = {
> @@ -132,6 +142,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2107_quirks = {
>  	.profile_entries = tm2107_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.return_code_at_end = true,
>  	.skip_ac_type_check = true,
>  };
> @@ -145,6 +156,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2135_quirks = {
>  	.profile_entries = tm2135_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -161,6 +173,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2309_quirks = {
>  	.profile_entries = tm2309_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -175,6 +188,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.profile_entries = tm2424_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -876,7 +890,32 @@ static const struct attribute *const laptop_attrs[] = {
>  	&dev_attr_fan_boost.attr,
>  	NULL,
>  };
> -ATTRIBUTE_GROUPS(laptop);
> +
> +static umode_t laptop_attr_is_visible(struct kobject *kobj,
> +				      const struct attribute *attr, int n)
> +{
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
> +	u32 features = data->quirks->supported_features;
> +
> +	if (attr == &dev_attr_gpu_mode.attr && !(features & BITLAND_FEATURE_GPU_MODE))
> +		return 0;
> +	if (attr == &dev_attr_kb_mode.attr && !(features & BITLAND_FEATURE_RGB_MODE))
> +		return 0;
> +	if (attr == &dev_attr_fan_boost.attr && !(features & BITLAND_FEATURE_FAN_BOOST))
> +		return 0;
> +
> +	return attr->mode;
> +}
> +
> +static const struct attribute_group laptop_group = {
> +	.attrs_const = laptop_attrs,
> +	.is_visible_const = laptop_attr_is_visible,
> +};
> +
> +static const struct attribute_group *laptop_groups[] = {
> +	&laptop_group,
> +	NULL
> +};
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },

Looks great to me.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
