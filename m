Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609412;
	b=SV5p5m8FYWJ1ROgHaGKiXOtjQIoYfOUh/IB5D+WRFa2tbkefc9hn39FAAPQ1o9Tl8glQ
	 XBj/Ywp/lxQ8cn2SgUSF3d7Lmj+P0skrzm/dbhcDUi/Ah2KWkf8IYASoBD+xISJHP7AQG
	 YSHLQVTw+7HB5txf/YJ7w9HkVHKWlePVia171eCI2MSgOv1iX7Ze2YD6dZFuKZccwj4dM
	 Np72il2Kp+nFgVMWI3k5t9Jg9rvKODJp16h5GIwhoepqtG0MVlLHDgTpZGxnOCL+F3t1m
	 WB23UBWqKk3tglLYFAnN35FIqdsWKIZCakeK3MfIFDaqAOBKKKxCJNd2PPyCAqtVX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
	b=yTIOSVDaGjEAV7BCd1AwrSAF1VTKeUs/mNaVibnGdEPjuGemokeR2Ia9AkMq9l2NU8cT
	 Nubrjf39IaPyi1eFQ06mh7nPIN0t9vMAhISPjVE7fDPe3fGW8HLEp5119uI31arxHX23/
	 EjK/EGRY56XZ4ro6uN3k8yCQPKzDlzj90KIuIFCU4o1zt8qjqyU/Z4rq2H8uQzmYQ9J81
	 dLxYA5+El8Sjyxnm7nkAOpltrKsi2fxmhSDQGZLbJZoIFNViVc0KWLIMEwA/OVtij+kvh
	 mvwj+uADUCswEC+nV4/lVkY/eSpgsna6nrL6PAtKBjLXHMbeIdSadfuaD2Kf3hbePZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LifScKIU;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA07606A337
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 02:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA07606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LifScKIU
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo28039695ad.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 18:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609411; x=1797214211; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
        b=LifScKIU9xmvjbHLhsW7M9t0l5qbPKXV9mS7qGaYS5L7R8ZYHCRHz/9k1+Q4BL5cej
         URgfPB20gwdzz/2lI2aD7VEJ4mOw7VeSwXykdHOkVW+uXSws1yIFs67TGLQlo5XC1tZ5
         goNLoT27DU6MlWWTJt1ydGOi7/Lm9RSD0pY+Vq/5NPmzfx+925ZxgNlH+QskPsNarj/w
         j/QJz+UEKzS/yU85k7ifHFnFcFyluUJ7QtBKtLzj5JINylKKVSioPt4/iwUZU9tiMhZB
         he8BCc0NAcZmeP1zy5RDqoxAZXjVx2BPVMvih7fSteFl6aFOzmBQqz/AW4KPu7YJfPo3
         oL7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609411; x=1797214211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73fasVNBZ/sNlPtfnSx70PDGa1X/Pj1cCU8ZlgfwUSo=;
        b=1J98tN5s0O7ojbA7MRQHGne3zYnSSUaAmK9P5Fm88qYJfPajaXYfzEAy6LKgP6d3y3
         qGjfENeMuTRASCU0T6qSUkV8ihG44UjqgnAplaWngtho+hTTBCcqx6VOIo4uZHOFNrFy
         jpfNt1jT93GQc3SAncb9197l5FyqiFjN9xVITRh9geQRG/HCytgyIr/6vRucr5ktALSu
         FY92RVZURdS1Hwl+HL+DTwWOBgqZ+jmPvxARWpgIn5IfzrvlIqHcnZXadJfYn1HStwRv
         oeEWAHPYUrZCgzEqypyybI35Hhm//856bXLcK019jQ36x04Zt+IwFNwNa/MySCccpbRl
         V4Jw==
X-Forwarded-Encrypted: i=1; AL+hErGYDzz2wTrI70puxnvKvPs24ZK/smt7kQQPUiRwPNpiktL1PgnGn52VD51DEoqHV9mkJ2paGTGITapTHArfEX1wDC+G@vger.kernel.org
X-Gm-Message-State: APuU4Z9YuHaOCo+O/xOZP1CurNLrM1zaqIHGCIOGSXbcmllRgde+hdgn
	OU3dMOuI/viuLvfFZBVS3Kn0zySScisP6uIINO2oiPUucrzW7eTpZPsJ/aZzaytZ
X-Gm-Gg: AZFdTZeJrH0SX9IqaDFSCbyJdvaxcaYJ1nPKQv2hIrDlVaOQW6HI6J3DtPyelA/QHfK
	tea89ux29yoiiuuZe/SU7lzB6Izr6egQjIGJVqZyE2xKzxbMiY/0hPQ5QwSHg3YuDqp9ktsyfCI
	JNk01uyyEhT33UB2d79Fze0ioHEIynRZCz50LNWx64zl5c5m32YDJrNkYPmP6DSVaOAobme/4Fs
	LxkbOGnGtuhzb96YD/hqt4pi638oFpbO1xincK/0LZB35PtG7XM79BrsBogr88ZxZPi2jNvx3zG
	gmk9ZSaYTPByf8ZdPlUAD5JZbcHyq2+ZlVVhghb1uGuxcbfyq80jo7WWBtM0dF68ZOruUh0ksv2
	iIXV6AjTODyPNmbemPzBUIV/RvwLqyvwRQxBqTo5IyGN3qTPfa8tgyaEc7PEZnNO68cSfgq15Kc
	oJ/2E6bl2vWr9p9mR1G/UQT7zdG18pVxjXWMZHsF9wzxV7oTDA34bjVrSK/XwRLVd7O2cY9Ugk5
	1FEUofIA2ZiQ26LZ3PEA3dFO5AtZx4v8vx4MOiT8dMovJw8Z1Luq0aoso0AfWWi9CFZy0BLPX6T
	BZB2l2JNDIycg2tHwGo=
X-Received: by 2002:a17:903:37cf:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f1ba174bf7mr88949285ad.26.1796609411217;
        Sun, 06 Dec 2026 18:10:11 -0800 (PST)
Received: from localhost ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm40167935ad.37.2026.12.06.18.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:10:10 -0800 (PST)
Date: Mon, 7 Dec 2026 10:10:07 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/4] platform/x86: bitland-mifs-wmi: Describe optional
 controls with feature flags
Message-ID: <axYVFqVj-hVQenTQ@qby-laptop>
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
 <21917de9-b641-43ba-aa49-5bb0e66d0792@gmail.com>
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
In-Reply-To: <21917de9-b641-43ba-aa49-5bb0e66d0792@gmail.com>

On 26/12/06 02:35PM, Bozhen Peng wrote:
> I need to hide the GPU mode, RGB keyboard mode and fan-boost controls
> on HPT. Use a separate feature bit for each control so models can
> expose the controls they support. I enabled all three bits for the
> existing models to keep their attributes and permissions unchanged.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 43 ++++++++++++++++++++++++-
>  1 file changed, 42 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 417574b39bb66119678c2eb322bc19bd0dff0878..a0665b6b224725f9400b7c2847f33dcf564b78da 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -102,9 +102,20 @@ struct bitland_hwmon_config {
>  
>  static const struct bitland_hwmon_config default_hwmon_config;
>  
> +enum bitland_feature {
> +	BITLAND_FEATURE_GPU_MODE = BIT(0),
> +	BITLAND_FEATURE_RGB_MODE = BIT(1),
> +	BITLAND_FEATURE_FAN_BOOST = BIT(2),
> +};
Please define with macro instead:

#define BITLAND_FEATURE_GPU_MODE  BIT(0)
#define BITLAND_FEATURE_RGB_MODE  BIT(1)
#define BITLAND_FEATURE_FAN_BOOST BIT(2)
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
> @@ -121,6 +132,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
>  static const struct bitland_mifs_quirks default_quirks = {
>  	.profile_entries = default_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  };
>  
>  static const struct bitland_profile_entry tm2107_profile_entries[] = {
> @@ -132,6 +144,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2107_quirks = {
>  	.profile_entries = tm2107_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.return_code_at_end = true,
>  	.skip_ac_type_check = true,
>  };
> @@ -145,6 +158,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2135_quirks = {
>  	.profile_entries = tm2135_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -161,6 +175,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2309_quirks = {
>  	.profile_entries = tm2309_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -175,6 +190,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
>  static const struct bitland_mifs_quirks tm2424_quirks = {
>  	.profile_entries = tm2424_profile_entries,
>  	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
> +	.supported_features = BITLAND_DEFAULT_FEATURES,
>  	.skip_ac_type_check = true,
>  };
>  
> @@ -876,7 +892,32 @@ static const struct attribute *const laptop_attrs[] = {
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
