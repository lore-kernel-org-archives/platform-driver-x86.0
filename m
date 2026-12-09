Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835791;
	b=s6ehuA5cnnn72T8CNnYBfD6Cfuli5MCbtr4axGKGRiF02Zd2/7UMuRelr8jtfVgySOA+
	 qcSv0iIP+tySb28GfqBKpowqaKQU/HuozGZ4iGyK09gCq//KhrFi6zbfmZkh7St58WtrJ
	 XC1ztHNNtIPn5LieaZvfLTtiBcZXYiC/9NirISlqyMNtF346vgf0wREhUOVKlbkuM7I5D
	 ykiLCi5yqwC2iOp24bj7O22qETQJ8V8SzoRfPQK5DccHSt/Mde8OUa5IDqCFkJpeK5oZg
	 AwEanrIWvymkXQ/zL+C8BNJVB98pHtwSQgeJo2tZWNuWBnK+X2XcZs5YkGRTXfBn7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
	b=gOB2y9kqUFPHxveqJG9fnKfjhjJwJKYATC+KRZL7S5SP/emzO0Ukwi2zLWvB2dBEvXQ8
	 QB4DI5xdsGb2vOxBLnWMGfTxHfx6SegfK+96+Pe8Gzts4nwxAV94g5zrXT1B8ZYOeoHT6
	 TltJVbCPbFerJ5Ljj3wdWjEn2gTTkbQRIy2KrOqDBX7C0EklYXEzRCsDNlGGeSqZ/Giff
	 df9DgBUinMbZZcrvPa30Lp/Z85aI39KHvAcTWJzoUmHEmf7aezNbD1kels9NSiU4buV5f
	 yX/5USU14MPD0dKCXEWxqEUt9o8QUqBX3cb5jQXgTsLEOBMlbPcwCEWW0i8blAtOD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTotTu17;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DC3606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 17:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DC3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTotTu17
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2159712c88.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 09:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835790; x=1797440590; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
        b=VTotTu17GX5opOHf7s7nKuamo+NALoICDzpLA8w+jZh/IdtabTyeZhLScGtH2KmYJ0
         UBV07CsWmBGMjMZxSdm74OlM5movP0eZomaaFSbi7fi36/QLccGXG5RBVIU+d4Shcekf
         +VBM2dF9ylRsDUlzmcDm/D9W4AHNtg3bXDW6smfr1JYKWRZCNvsGKUHGns1yTL9OBGt2
         9f+nMxUFBU4G0VYPFQlmGGZ53UVFFePtiusv75TambCMAa2dWZJtoUmF4NDy4OFFYRz8
         Y9eu9JxfIxsokN8AH13E9nGOk435fNdwbUV3LZUd5pFUVdn0/usoGLbt+FoZM5RUR6fa
         Cxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835790; x=1797440590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnzYOyyaHx0pTCEUOOu0ca5MAIUlIUPR+Dv5ulx5gjU=;
        b=wdtJ3EqQMiBJCmibqFBzQBQrz7Wy9+hlgfFj1SHfsrorFdFJvk3q/M4Au5mvjj/I+9
         0r8tI1rF79VMiWjOyFrO7BlJoNeZZTYlTfa24ImIpGGDkVW/ijqeeQV+6zNz/UmIFYG1
         6TIwG7HhjZMZDquoJNAqZjsBnxP6emIJ6COnNkcDai0y5Q6pG/rv8P8weGcfqTePwDH4
         n3M79hYYhue36oggvKqQ7dvnK5yJKunIX/X4z+bHcnAAJhM9/x5mSNfOzgzoCEOUNr3q
         NZsuCI3ARsp+RK3vlWhDR6UXw6jOfzg2Bx0QLXFwWnLiCeAqDqrvFotiEzt9oSctOYJz
         B6BA==
X-Forwarded-Encrypted: i=1; AL+hErGFgwqRlED8LlXLnF7GvXOonP8f+VKnyCxv3PSpYrP/y6DkalPzSMPcNezgw5D8SgyeGzga2jDyffm5jgrLc0GmyHqg@vger.kernel.org
X-Gm-Message-State: APuU4Z8CroQV8fbWqjpIIAftymrQDjn9ijjkWPNFgpAXhIw6wzJjah6s
	KzXiR07KdHrr5YUIA+hFnmASoRnyEiAYbKfa9fLRg/sg52MR7/CdOSjhu2+kow==
X-Gm-Gg: AZFdTZdpOU2btiRFta8pmdl5OVoPLsu1LQ3ONks/ka9EQPQ0j5f/JWsp5RNOrE9GJiW
	wRm4WMKYvMex1Y1efKyWnvxjhjQLhWNWVGCqmO7ShMQyjHQ4UFzGYL1I6qvFJEID0FG4M+WFspc
	iLlml5wM3pKZv0ft2qR+l5E8mE8W7Otmn1fhzxMITrqVT++QJpMUvc1CQDjQNNxLvqVYJb9RYRJ
	ZIDerSwXZdC6ycOlxd7p+fF5ylNy0SMU0IRTw/eApNjpph13q9M0Uikiz23gInNI6Fd74OL9UOZ
	LRMS/c0RXNHqwpgAKmwIkvF3EW4zB/ylry6o78hhrlaCh6t7NPWAznZVtdLH3WJp5N2QbaPkXiZ
	wCL5iaYMtq6eM5P4uUMQSgUCpGnhKmAtDSoeB92gH7wTL2x3vDDX9ghgmqYdt7cL8baYXqrniAK
	rQXU2tP7T1J8ma4k7CVdowh3lCt8+Xz0LngFvOWVFcbrzArtzL+1y1OsJf8QVVx3tMP8s98CXfr
	4G58N+oMDQG/po75IeDvoC1p1GT1tViaPue3cZunW2hb1AyD6P4HBLMb/M3h6CbVuWLjFKL5A1t
	1fGj6B269kQlPobM80f7IdKFqESe0IqTxAkPIidroixGj279iN8SGbVvMSHX9Qcg6ebiaSRZWGD
	1S7pD+pjBH0ETmFD3AlDu4A==
X-Received: by 2002:a05:7022:b04b:10b0:1b5:dd7e:40b5 with SMTP id a92af1059eb24-1b5fe846258mr2715026c88.27.1796835790267;
        Wed, 09 Dec 2026 09:03:10 -0800 (PST)
Received: from archlinux ([2405:201:1b:2287:ed28:7c0b:d858:e8d3])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe4b3f9csm9844743c88.0.2026.12.09.09.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:03:09 -0800 (PST)
Date: Wed, 9 Dec 2026 22:33:04 +0530
From: Krishna Chomal <krishna.chomal108@gmail.com>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] platform/x86: hp-wmi: Add thermal profile support for
 OMEN MAX 16-ah1xxx (8E9A)
Message-ID: <axmIMb4GDtMBYlLx@archlinux>
References: <20261209111747.564-1-yogeshgaur.83@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <20261209111747.564-1-yogeshgaur.83@gmail.com>

On Wed, Dec 09, 2026 at 04:47:46PM +0530, Yogesh Gaur wrote:
> Board 8E9A is missing from hp_wmi_feature_boards, so no platform_profile
> is registered and the GPU stays capped at about 110 W.
>
> Add it with the OMEN v1 no-EC thermal profile, like 8D41 and 8D87. Leave
> the fan profile unset, as this board's fan table layout is not supported.

Hi Yogesh,

Thanks for sending the patch. From what I can find, it looks like fan
control is supported on this board, can you share your acpidump? I am
curious to know why it is blocked.

Thanks

> Closes: https://bugs.launchpad.net/bugs/2190872
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 0069af86800e..2a91fff91f1c 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -183,6 +183,11 @@ static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
>  	.fan_profile		= &victus_s_fan_profile_params,
>  };
>
> +/* Thermal profile only: the fan table layout is not supported yet */
> +static const struct hp_wmi_board_params omen_v1_no_ec_no_fan_board_params = {
> +	.thermal_profile	= &omen_v1_no_ec_thermal_params,
> +};
> +
>  static const struct hp_wmi_board_params *active_board_params;
>
>  static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
> @@ -373,6 +378,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E41") },
>  		.driver_data = (void *)&omen_v1_legacy_board_params,
>  	},
> +	{
> +		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E9A") },
> +		.driver_data = (void *)&omen_v1_no_ec_no_fan_board_params,
> +	},
>  	{
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
>  		.driver_data = (void *)&omen_v1_legacy_board_params,
> -- 
> 2.53.0
>
