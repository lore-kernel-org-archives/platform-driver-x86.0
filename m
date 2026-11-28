Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872687;
	b=kE+Y6FFXwQ93FQwPoAxAW+xHNoartf7zxYVrPzLoIGR2vehwaiK2yVWO0i+lUkwEwVjV
	 sl5g3pp9pR1JiCHMeFmWV3uqzBxTvXeJ6c/0IgkSpK3Ys1jck1XH8Ri9RhXFUTIRMdEA/
	 7iHoF0CdRt/5EjpHSJHwOOlGlBnWSSIlapJafXZhKMTbRrbiG9iwKOBVmDuqKoLnNM396
	 oy8qUXG2KBazfaUed4IGoM893XO2bVruGxr6BghyT99Awyy8Umu6TYM/Swh2Vzr/Kj10h
	 Ya9bOIvPGju3R3BVHLiheFE5py7LTIiNAGir4TWQ4bW/7kDf6jDIS8x4eZDGdI51mDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6+D7ojb2oXDOZEL51IaokC8wnBnQPJ6hQBVyXoL6hYw=;
	b=QuQmieE2XBtuAMYADXMcSfDgh5J47vL0CJ45xSK4voInTdOZGiDlJW5ppDIooTE/A7RY
	 GyjMLDROQrNY+Yld0E43NAS4mkuJxRptTAs7BiYpo+lcBYqadKEbB0BOLpgl2BpTkHM7j
	 3U3ewbdrsW28AZS0fAbv5CilZc9DDTHnCUo//Uk3MUFwgYVYAJ6TI7+Pd7wP3HBKS6wTT
	 CAcmsnypEiDlvnvIeTMntVeTBoIRSGtp7PxvSiHnl9+hwy6O8BwD2OgvrcJt/gmOU3y1B
	 uGpXMuzwRY1y8GajfNHOmiFDQOTRpdOVWo0k1/Xx8w1QQ4/UtoRirSIYy4SJ4084pqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+HT08Em;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15435606A31C
	for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 13:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15435606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+HT08Em
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso5612570eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 28 Nov 2026 05:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795872685; x=1796477485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+D7ojb2oXDOZEL51IaokC8wnBnQPJ6hQBVyXoL6hYw=;
        b=T+HT08Em46PTn4En7T4YmTdV7dzjABlXfj4ekayVyaUHe2ONy57PHpD8cjuFQSsC+0
         sI9ynWUImMFr9WMFJl2FS2mJoH50G51Ul9Q+vXxL49PLg+OlmNaietTeI1S3iG4j8oFn
         xALSNeDlGF/b1C6cSxf6h+JoW+MYFGiTzAHwnz9iWmJTn1L9FJ2z+ybVNvN+4ixfmC5N
         qr0kar80xjZHFnujzCVowey2eHTOhlMVUx4z4BO9/Bl4H1MSaFXstnRNgGEGIW5Cboy+
         o1oNVqKRb80UzG8Vq8ZUdvbz0YHux3sc4yDKJMbaVjFQZni8hDnHftaMgNZnnhtLtKfO
         9Ncg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795872685; x=1796477485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+D7ojb2oXDOZEL51IaokC8wnBnQPJ6hQBVyXoL6hYw=;
        b=nVIL7qaSpWuGOH/21sBK0iTLIS/ygICQVpLloj+Ydm4mI0A/U3PWVX71vKWbtqRrzS
         ZWUeV7SnuUCOnbZzNqUXVIPzXjRnIlJzJiZVDXoWe8T7pqTXCiRbJoPnPiKd2jXVB+wW
         StjXpNbqMm7ebABJZRrjr9xCvCSPK7QX69k58zgerWZBr0feDYgwKVLIGvAYUL0//23g
         C98sAfX5lQ6M/dQssGM2frAbnt3HTaPomMrv/roNYhSQ+StQ1yDd1WaUxBVzoRqr1KB6
         1O9fCV1YQTsgv/GQZoZ515chwmZD9uzO5GVxr8HKTu9y1ShtpjvDeKZB014CDAyJN+rI
         kSgg==
X-Gm-Message-State: APuU4Z8CLd9s4ESpOpxutAdmslDZ47YF3jgBAZLiGb8/RZ0Hg6nN4yBG
	VF/awkBqvJ775VnmImNRZ6IoNzdKsrjClBRGk7iG23JrspyKCcKG3Q4dWgz/EP5FDRw=
X-Gm-Gg: AZFdTZfQIrcLJm8R3RbQyuTXm6pSMA9s3VONHfxSklq7WIairTyccNwWBsolStIVhqL
	MWNdpxbNWzXNYbazO82joscZmzD9MIaE0HsL9Om63hRUMYytQ8yHvD9g6SDmjAt0rkqJ9Wem3l+
	usyXc8NTHqrPwDb9q1/SjdgpcIJVa8KJJRthCSxbtCAsTCHWDnq8ghu0AKF4HV66UEBwvovNi2C
	0rV9VyzqUHC9wztTr8F2rwww2joD20Bp8oUOwS0oBFWOLpTgDjnTGsUUSyT588J9SLIre8pLUUb
	5oazm+MYjfkPuWmMLy4AH4FYFxwRE7zgBwr6G4BF+pGts+r9IK/i2y9UYofY3tmOFWaGp63me79
	9S32GdP1mC0OD3j4or9EsTTqMOADc+WG0tVaT4c6LCWGypeiVAEeEGarKCOu0c/Ktq+HwH3bpS3
	fbtbJljNZ3WGQhe3hSDc75+yBna/UZRG2MNzGTiMIYYTdTu7Sr9rrCPfqFNuJvtcpVw+ofR74MI
	uqQp0SYWJPANMxdMTP8KcPIskM0i3qYFzK0q00IPswscWDm6EVtFpJWVJL1WdlaSHLU1v9p5dgo
	EPvtkXNvWcsae3X4c5zsunwnvJgMxGGXvEDespmzUn4=
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr26530218eec.28.1795872685065;
        Sat, 28 Nov 2026 05:31:25 -0800 (PST)
Received: from [0.0.0.0] ([20.89.137.63])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm74962402eec.20.2026.11.28.05.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 05:31:24 -0800 (PST)
Message-ID: <935e17b4-6053-43f5-b384-c5c9952ecd14@gmail.com>
Date: Sat, 28 Nov 2026 21:31:21 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86: bitland-mifs-wmi: Add Xiaomi Redmi Book Pro
 14 2024
To: =?UTF-8?Q?Milo=C5=A1_Vlku?= <vlku.milos.fun@gmail.com>,
 ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 ilya.gladyshev@linux.dev, uselessfire@gmail.com
References: <20261128074912.20008-1-vlku.milos.fun@gmail.com>
Content-Language: en-US
From: Mingyou Chen <qby140326@gmail.com>
In-Reply-To: <20261128074912.20008-1-vlku.milos.fun@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/28/26 15:49, Miloš Vlku wrote:
> The Redmi Book Pro 14 2024 (board TM2307) uses the same WMAA method
> (SSDT with OEM Table ID XMCC1806) as the Redmi Book Pro 16 2024 (TM2309)
> and stores the WMI_FN_SYSTEM_PER_MODE value directly in the EC register
> QFAN. NTDP in the DSDT maps it onto the DPTF variable ODV1:
>
>    QFAN  mode        ODV1
>    1     balanced    0
>    2     quiet       2
>    3     Turbo       1
>    4     full speed  4
>
> Map these as low-power 2, balanced 1, performance 3 and max-power 4.
> Fn+K only cycles 1 -> 3 -> 2 and never offers full speed, and
> power-profiles-daemon maps its "performance" profile to platform_profile
> "performance", so full speed is exposed as max-power and is only used
> when chosen explicitly.
>
> GET returns QFAN for 1..4 and 0 for anything else, for example a 0 left
> by the default mapping, so read 0 back as balanced. Writing 0 is not
> useful: from the same 80 C start at the same power, the package cooled
> by 15.2 C in 150 s at QFAN 0 against 29.5 C at QFAN 1 (n=4 each, no
> overlap).
>
> The firmware also accepts Turbo on battery (QFAN 3 sticks with no
> charger connected), so add a battery entry for it. WMI_FN_SYSTEM_AC_TYPE
> is not implemented on this firmware, so skip the AC type check as for
> the other Xiaomi models.
>
> Values measured on BIOS RMAMT4B0P0B0B (bios_release and
> ec_firmware_release 1.11).
>
> This change was prepared with an AI coding assistant (Claude, by
> Anthropic), which read the ACPI tables and driver code and drafted the
> patch. The values and behaviour were measured on the hardware by the
> submitter.
>
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

Hi, please make sure the commits are signed by humans.

https://docs.kernel.org/process/coding-assistants.html

Replace with Assisted-by tag instead.

> Signed-off-by: Miloš Vlku <vlku.milos.fun@gmail.com>
> ---
>
> Notes:
>      Tested on the TM2307 on top of pdx86 for-next (61c0dac952b9), built for
>      7.3.6 for the hardware test: all four profiles apply and read back as
>      expected on AC and on battery, a stale QFAN of 0 reads back as balanced,
>      and power-profiles-daemon's power-saver/balanced/performance map to
>      QFAN 2/1/3. Builds cleanly in-tree with W=1.
>      
>      Anton: when we compared tables in October, the TM2309 matched these on
>      every point, so the same entry should fit with a second DMI match on
>      board_name TM2309. Happy to add it here if you can test it, or for you
>      to send it on top.
>
>   drivers/platform/x86/bitland-mifs-wmi.c | 23 +++++++++++++++++++++++
>   1 file changed, 23 insertions(+)
>
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index f71c93aff..9bf705d4e 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -139,6 +139,22 @@ static const struct bitland_mifs_quirks tm2135_quirks = {
>   	.skip_ac_type_check = true,
>   };
>   
> +/* GET reports 0 for an out-of-range QFAN value; treat it as balanced. */
Please remove the AI slop comment.
> +static const struct bitland_profile_entry tm2307_profile_entries[] = {
> +	{ PLATFORM_PROFILE_LOW_POWER,	0x02 },
> +	{ PLATFORM_PROFILE_BALANCED,	0x01 },
> +	{ PLATFORM_PROFILE_BALANCED,	0x00, .no_set = true },
> +	{ PLATFORM_PROFILE_PERFORMANCE,	0x03 },
> +	{ PLATFORM_PROFILE_PERFORMANCE,	0x03, .battery = true },
> +	{ PLATFORM_PROFILE_MAX_POWER,	0x04 },
> +};
> +
> +static const struct bitland_mifs_quirks tm2307_quirks = {
> +	.profile_entries = tm2307_profile_entries,
> +	.num_profile_entries = ARRAY_SIZE(tm2307_profile_entries),
> +	.skip_ac_type_check = true,
> +};
> +
>   static const struct bitland_profile_entry tm2424_profile_entries[] = {
>   	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
>   	{ PLATFORM_PROFILE_LOW_POWER,   0x0a, true },
> @@ -169,6 +185,13 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
>   		},
>   		.driver_data = (void *)&tm2135_quirks,
>   	},
> +	{
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "XIAOMI"),
> +			DMI_EXACT_MATCH(DMI_BOARD_NAME, "TM2307"),
> +		},
> +		.driver_data = (void *)&tm2307_quirks,
> +	},
>   	{
>   		.matches = {
>   			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "XIAOMI"),
