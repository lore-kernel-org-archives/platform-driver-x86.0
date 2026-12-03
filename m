Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331017;
	b=GQBRQ2uwqknFAPsR6SXT7mK1Yd5iUupJPzlE69QdkC6qzggTz5Sl5oMOeszvYEOfp1ro
	 HlV4F2HwcjArQGzRLGM6X7JXVCwL3eg31xrCEDIEvnbcZ4IEdWi6Rw4dw/5kv+9TWghkZ
	 Twgv7fDQ+aMbPHX0ayyccjw/gIWh6NJCLKNl80fSIznp35kYmwDX9hhLqOTDSWXP2iBTM
	 kNNdBcN0ooGITWX4/KQMY/KY2Zzk31KCPny7KJ52h0zn2t7vSf1AMLAmIKOTIIr9mumaf
	 2ACxJSgRMnD1pwyrrX80GQU2iDvdInhemsdZi3YQNnghGrjed/Pzy5SGlxQc2b9HOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331017;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cRPKiqC0HvBQ7mz7wiZEGR47UQhwo/uVOuVdZsX0eA=;
	b=4T15Ab+IwWIxej9eWg8YLHCtLQpzMLbNF22QPAvTaGBAUPJ12xB6A04PhCKmePupcdB+
	 sKsy4qa+tIFXHcipGWHbyx+Y4jaHmvpbuXWD24u8vOUUSn4VAf007b8zn0Q1NJlRMXYKI
	 /NbLAskX6XbxhHReyDVe4DVOdaDkjwnRkWTgR+zngRLZ5x511YT5KkVm7uHsnLk3k6Sy4
	 95yFOJpanXZjL92F2zYmAkz27WqVwxV4WX1uaiXgQJGG7wHvd/rqM+FZHrKLgLPy9AjpC
	 bWbJykZ0aMielc/wmGufUjbIw83zLOTVT0mCWMUsd61s/ToRPpeg0waxrHwEzOBQROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpzMDosV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C128606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 20:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpzMDosV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AD51F000C2;
	Thu,  3 Dec 2026 20:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331017;
	bh=8cRPKiqC0HvBQ7mz7wiZEGR47UQhwo/uVOuVdZsX0eA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kpzMDosV9UeSkMnYg9SfHwF5J5zot882/+aBtb3FChcAjZk3M63RgmSF6U1ZdSy50
	 c6Uy2mvs2Ja5YDEQ984sYBVGj6/i5ITHy3U8PakubodJ0Y/Ga7XR/72smC616J65fr
	 Uh8Tm4cFaRXqvAHuANx6yvP0Xow+vaFYKbUWytTTrkyNbOH8mCsjvknMwflv7Tg84M
	 LzYnGlTsirj1ynAKnyemgw736ONtwQu5Xvq5Wy+Yyzz2B26GP34jb3VSovZptoaxec
	 fmZs1mIdZuRetQ2+ERSVgRcOTRCxo+Ctu/AiAxTmGsJ8BWHTs7PPRC0eVFXud1DgKU
	 XyuY/xJAhP8BA==
Message-ID: <fa0f49ef-6bbe-4642-8a35-bb632a634892@kernel.org>
Date: Thu, 3 Dec 2026 21:50:10 +0100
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
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event for
 TrackPoint double-tap
To: =?UTF-8?Q?Moritz_Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>,
 ilpo.jarvinen@linux.intel.com
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 hmh@hmh.eng.br, vishnuocv@gmail.com, platform-driver-x86@vger.kernel.org,
 ibm-acpi-devel@lists.sourceforge.net, inbox@maxbrandtner.com
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 3-Dec-26 21:47, Moritz Fröhlich wrote:
> A previous commit dropped the tpacpi_input_send_key() call. Now,
> with double-tap enabled (the default), no KEY_PROG4 is reported. The
> event is only emitted as an ACPI netlink event, which is suppressed.
> 
> Call tpacpi_input_send_key() again when double-tap is enabled. This
> also stops the netlink event. When double-tap is disabled, the event
> is still dropped.
> 
> Tested on a ThinkPad E14 Gen 8
> 
> Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for TrackPoint double-tap")
> Signed-off-by: Moritz Fröhlich <moritz-froehlich@posteo.de>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..923031ff1cfc 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey, bool *send_acpi_ev)
>  	switch (hkey) {
>  	case TP_HKEY_EV_TRACK_DOUBLETAP:
>  		/* Only send event if doubletap is enabled */
> -		if (!tp_features.trackpoint_doubletap_enable)
> +		if (tp_features.trackpoint_doubletap_enable)
> +			tpacpi_input_send_key(hkey, send_acpi_ev);
> +		else
>  			*send_acpi_ev = false;
>  		return true;
>  	default:

