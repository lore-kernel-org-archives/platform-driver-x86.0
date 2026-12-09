Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858824;
	b=TgSSKJ0GRVah5564hq2bE4JuJqxJoLuHRCk7qvAQ12K67z30Fd6cCsacZUJLXm1Bq7RT
	 A/hS1mwWELfRSlQyOo6x9uTQSin4QIcY2STm+u7uNJxG/DKWNenLah3u4QX9n4gcpiPOo
	 nl2X1ZNRjCf3K1iDMMcyluH4WGefL1xHxiNK8zkHocOnqYVDtR1oTwa7sx4WiMWhqWpzt
	 bG/yHBm/1kbcY8S4H+hyHTZDj/XmLjYF1swok+xVRXQusRwHvgjg+gYSrpSQknsolq4Gk
	 QKcOUwy/SGP3ynffmEuvK9nfI+PZN8f+KefHk8CYp0KtPqmG1qh6O698LKAtOq4yCCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858824;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+NXY4gBnuWG8k1vQNP2iQFcUHenXIbjKgvZTc9VuYgQ=;
	b=V4odZo0JDDnA4f3LNb6F6T5OxJWF/xZhvX5pS7fcT2yuRHCnI7TmXKDph4wRMyZr3Ks6
	 B3vVbzWmlPsLf4cjn5HvnhPDiOsVrYR/yR2+lPGHNcnQj0AGwjpDiikBuY3vYS367JNzo
	 8d2CrXxIJ+JsBr0jWPhvi/GjS+DfT2Vg4rj9AemgmjxYBIldsLpTmhrmaKI7tMjkpFAAP
	 FcAUHELCfXjsTH/kqLWYD1PZTHEFwE4g4Ari+XZ4TGWXbiskHEhHXqUlXiPZm5amTlZys
	 Ouz0LN4xDOXElnlhJwQdmgfQ3eW9Z34oX2T+pyK435c1yvfwJXQEukhSf+kIZuLn7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WCcxw+hL;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED8D606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 23:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WCcxw+hL
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9UKbSwQTWQmXt6mwBxqhYrK7aPHieyLlTeSN4Z+0gtw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796858821; v=1; x=1797463621;
 b=WCcxw+hLq08FA7fWn6MnGtPa9BQzuwrYPTZAmdH3+uVaak2Ja0//huTSd7QUY0ngaoZ7/67F
 0Pbo5p4/PEluzYqKSSyYh0Q0xzfwN/lPhimVGmzqCqfLUE274H+PWLbz1fRsvex7znP9MC/FYeY
 tlRMYqpjJFoC9nNEKqwKbCqU=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c93a1d489d16d057;
	Wed, 09 Dec 2026 23:27:01 +0000
X-Mizu-Trace-ID: c93a1d489d16d057
X-Migadu-Flow: FLOW_OUT
Message-ID: <8fbcbd0e-2728-442f-b76f-5e09be320ffa@linux.dev>
Date: Thu, 10 Dec 2026 00:27:01 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore mic-mute LED state after
 resume
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
References: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/8/26 09:14, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA the firmware turns the mic-mute LED off
> across hibernation. After resume the microphone is still muted and the
> LED class device still reports brightness 1, but the physical LED stays
> off until the mute state is toggled again, so it no longer reflects the
> actual mute state.
>
> Set LED_CORE_SUSPENDRESUME on the mic-mute LED so the LED core turns it
> off on suspend and re-applies the cached brightness through
> micmute_led_set() on resume. The Lenovo WMI hotkey utilities driver
> does the same for its audio-micmute LED.
>
> Tested on an ASUS Vivobook 15 M1502YA: with the microphone muted, the
> LED is lit again after resume from hibernation.
>
> The problem was diagnosed and the change drafted with the help of an AI
> coding assistant (Claude); I reviewed and tested the result.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: b644c95598ad ("platform/x86: asus-wmi: Add mic-mute LED classdev support")
> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
> platform/asus: asus-wmi: Restore mic-mute LED state after resume
> ---
>  drivers/platform/asus/asus-wmi.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..c57908e6c 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -2239,6 +2239,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
>  		asus->micmute_led.max_brightness = 1;
>  		asus->micmute_led.brightness_set_blocking = micmute_led_set;
>  		asus->micmute_led.default_trigger = "audio-micmute";
> +		asus->micmute_led.flags = LED_CORE_SUSPENDRESUME;
>  
>  		rv = led_classdev_register(&asus->platform_device->dev,
>  					   &asus->micmute_led);
>
> ---
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> change-id: 20261208-for-next-185327782f30
>
> Best regards,
> --  
> Slava Birin <slavabirin1@yandex.ru>
>
>
