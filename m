Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797866270;
	b=j2RHoRGTyPvWiSYAsTUJqpcwx6DxSYm/4hO7cyhX/Rlh9+a0YOv7pipwsVbpz9jBO1xg
	 e2rB/tCwMMGk4g1JAZjwMJBQM9fggk94O2BdrfZ0v9rib9JwxJiRiiZxpMmwA2dEhmm64
	 oamrHSYEsEbjHbGFkojBAgknFo0jQIU2ziw9BpHiFecSnLc6vwzOrCfpOTJrpkWp8Q/gq
	 +fubNgc1tOTK6jMtavMYToxjfhrW/2rOJQuwAYug3o5xzITUJ1JbvLlHKy2Nv9DWKPDFN
	 uj8Px34RICYxYqUg+1NMfzMRxxMze0S6rVZKsoLoj0mQZY5bzkQ6n78S4nF+w3lPHKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866270;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=qbQ7ZXA+cCYQCVfK4MAbqaOcH3AJrT1RKTB+3DRC39E=;
	b=ywXLshVL1Q5/DcWf9jX2oXTlnuE/9k921HbYS/hYwSHgcmGGRO6R92AN9k1AjxBwu837
	 ZNktX8GYh2JEHYeJ/eFDfXsI8fIvD4CMlxNoy/ANuBYrVBBGejTcRuCGpwXoOhhJVIFU8
	 aHkSiocWWxOQDtxBrFbgpNtDwvKtIuZjPCsSGJyTtZWK+TVLlCN4YFGHtSpPnyWVUPQAy
	 Q7hzQeQ4v7rc7Pr9ns//rmPce9yl3yuwqO1L4I6VPZtIPYGaMmB+njKwQq7Qw3JYKjZJq
	 ozP9s8bFW8HDusjg/tzS37tS0uHuZ07/aIY0rhdr9xMlSigh3GZWVJYQlcDDyKK4eQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=J5IXujOe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1B7606A31A;
	Mon, 21 Dec 2026 15:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=J5IXujOe
ARC-Seal: i=1; a=rsa-sha256; t=1797866253; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ROaeskxjWkB9iIF8HYSkAU+V7SiSZoMEGNu3MCcsmzoUI6Wo3pxffOm3BLV8EvAb3rq/HZanmMzWDk5dvyF0w60POivIn9yTq5ZmgWPiZVT/XPBb6cW9ze2Qr4YLcdzYcdr1foNQmD4nvMBLxmA7RU2g2DxCrmXK6kx3LTXL6wI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797866253; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=qbQ7ZXA+cCYQCVfK4MAbqaOcH3AJrT1RKTB+3DRC39E=; 
	b=nd8tZJbH9oVjNOfbSkBg3034m1FmH32Wi+k85OLxnp6LriYMPgpUxdX7zg1v+y6JowKBIOaliaPNJHN72qifR/8+UcFOgE/bnYtozoxhNKCYFcOMimsO6sj8zIGQ3+tYzwHQsl1YCLpadVhAECfauH0DKxSgw2UGABsTTbDNUsc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=J5IXujOeXoo6sAsrPnevomlYMIaIEtCrfwV4dJMLgTNsmQpxsUpM5JGku91ySx36y9sqls1t32ASsCUpPPExJHeXcO938uVZvRbqA2yyhRHYdMJpuQOtbdkEAuVZ9oMFsyi23dntk1feMlDqaqkixhb1ec/JKIDxPePo4NHDItxIFYdO/3IBR4iqD9Lfdnv4dftSGp7yqlazmJaKpOQkZl6V3XmYBqGUacFy61LaNfkb/924q0sXkL4Z9ZpN1khBaNg4X14ENXO7kIm9gACLcVMY9c23l9ia/CiAZ9OloH5PiRaNjA7201ddxajhs+4GFhXQX3z6VHX8D5BXL/y7vw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=qbQ7ZXA+cCYQCVfK4MAbqaOcH3AJrT1RKTB+3DRC39E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797866249595734.2407289459903;
	Mon, 21 Dec 2026 07:17:29 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: lenovo-wmi-hotkey-utilities: Add quirk
 for 83AY mic-mute LED
From: Rong Zhang <i@rong.moe>
To: Kristian <kristianism@pm.me>
Cc: Jackie Dong <xy-jackie@139.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-yoga-13irp8-micmute-led-v1-1-e1994feb72f2@pm.me>
References: <20261218-yoga-13irp8-micmute-led-v1-1-e1994feb72f2@pm.me>
Date: Mon, 21 Dec 2026 23:17:11 +0800
Message-Id: <179786623128.245535.10447347464146749280.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Kristian,

Thanks for working on this.

On Fri, 18 Dec 2026 17:47:17 +0800, Kristian wrote:
> The Lenovo Yoga Slim 7 Carbon 13IRP8 (DMI product name 83AY) has a

You forgot to add the maintainers of LENOVO drivers to the To/Cc list.

> microphone mute LED controlled through the Lenovo Utility Data WMI
> SET_FEATURE command. The ACPI WMSK method implements SET_FEATURE ids
> 1 and 2 as SGOV(0x09070015, 0) and SGOV(0x09070015, 1), which drive
> PCH GPIO line 661 (pin IMGCLKOUT_2, active low).
> 
> However, the firmware's GET_SUPPORT response for the mic-mute LED
> version query (20) is 0, so the driver treats the LED as unsupported
> and does not register platform::micmute. Toggling the GPIO directly
> confirms that it drives the mic-mute LED.
> 
> Add a DMI quirk for 83AY to register the mic-mute LED despite the
> zero version response. The existing SET_FEATURE path then lets the
> audio-micmute LED trigger control the hardware.
> 
> Signed-off-by: Kristian <kristianism@pm.me>

Please include your surname.

> ---
> Add a DMI quirk for the Lenovo Yoga Slim 7 Carbon 13IRP8 (83AY) so the
> mic-mute LED is registered even though the firmware returns 0 from the
> mic-mute LED version GET_SUPPORT query.
> 
> Testing notes:
> - Verified on Lenovo Yoga Slim 7 Carbon 13IRP8, BIOS LDCN22WW,
>   Linux 7.0.0-44-generic.
> - The LED is on PCH GPIO 661 (pin IMGCLKOUT_2). Exporting gpio661 and
>   writing 0 lit the LED; writing 1 turned it off. The pin was restored
>   to value 1.
> - PipeWire source mute toggles ALSA numid 42 (Dmic0 Capture Switch),
>   which /sys/class/sound/ctl-led/mic/card0/list binds to the
>   audio-micmute trigger.
> - The patched module path was not executed in-kernel because Secure
>   Boot lockdown rejects unsigned modules on this machine. The change
>   was compile-tested against the running 7.0 headers and passes
>   checkpatch.

Only an introverted LLM agent does so. A human will disable SB or use
MOK to test the module.

> ---
>  drivers/platform/x86/lenovo/wmi-hotkey-utilities.c | 36 ++++++++++++++++++++--
>  1 file changed, 33 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
> index b3a254970810..2967eb0cd022 100644
> --- a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
> +++ b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
> @@ -8,6 +8,7 @@
>  #include <linux/cleanup.h>
>  #include <linux/dev_printk.h>
>  #include <linux/device.h>
> +#include <linux/dmi.h>
>  #include <linux/leds.h>
>  #include <linux/module.h>
>  #include <linux/wmi.h>
> @@ -42,9 +43,29 @@ enum hotkey_set_feature {
>  
>  #define LSH_ACPI_LED_MAX 2
>  
> +/*
> + * Firmware on some Ideapad models implements the mic-mute LED through the
> + * WMI SET_FEATURE command, but returns 0 from GET_SUPPORT for the mic-mute
> + * LED version query.
> + */
> +#define LSH_QUIRK_MICMUTE_LED	BIT(0)

sashiko.dev said:

    [Severity: Low]
    Should this file include linux/bits.h directly for BIT()?  It currently
    relies on transitive inclusion from other headers, which could break if
    those includes change.

> +
> +static const struct dmi_system_id lsh_wmi_dmi_quirks[] = {
> +	{
> +		/* Lenovo Yoga Slim 7 Carbon 13IRP8 */
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "83AY"),
> +		},
> +		.driver_data = (void *)LSH_QUIRK_MICMUTE_LED,
> +	},
> +	{}
> +};

sashiko.dev said:

    [Severity: Low]
    Can this DMI quirk be runtime-tested in-kernel on the 83AY hardware before
    merging?

    The testing notes mention that the patched module was not loaded due to
    Secure Boot lockdown and only direct GPIO 661 toggling was verified.  That
    confirms the LED wiring, but leaves DMI matching, WMI_LUD_SET_FEATURE in
    lsh_wmi_micmute_led_set(), and suspend/resume unverified on the firmware.

    If the WMSK method rejects the driver's buffer or has extra preconditions,
    mute toggling or suspend/resume could fail with -EIO or ACPI errors at
    runtime.  Testing with a MOK-signed module or Secure Boot temporarily
    disabled would verify the full path.

> +
>  struct lenovo_super_hotkey_wmi_private {
>  	struct led_classdev cdev[LSH_ACPI_LED_MAX];
>  	struct wmi_device *led_wdev;
> +	unsigned long quirks;
>  };
>  
>  enum mute_led_type {
> @@ -102,6 +123,7 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
>  	struct acpi_buffer input;
>  	int led_version, err = 0;
>  	unsigned int wmiarg;
> +	bool force_micmute_led;
>  	acpi_status status;

Reverse xmas tree.

>  
>  	switch (led_type) {
> @@ -131,13 +153,16 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
>  	 * Output parameters define: 0 means mute LED is not supported, Non-zero means
>  	 * mute LED can be supported.
>  	 */
> -	if (led_version == 0)
> -		return 0;
> +	force_micmute_led = led_type == MIC_MUTE && led_version == 0 &&
> +			    (wpriv->quirks & LSH_QUIRK_MICMUTE_LED);

You don't need to check `led_version == 0' here.

I'd suggest you rename the variable `force_led_version' and move the
assignment to the previous switch statement to make it tidier:

	[...]
	int force_led_version = 0;
	int led_version, err = 0;
	unsigned int wmiarg;
	acpi_status status;

	switch (led_type) {
	case MIC_MUTE:
		wmiarg = WMI_LUD_GET_MICMUTE_LED_VER;
		if (wpriv->quirks & LSH_QUIRK_MICMUTE_LED)
			force_led_version = WMI_LUD_SUPPORT_MICMUTE_LED_VER;
		break;
	case AUDIO_MUTE:
		wmiarg = WMI_LUD_GET_AUDIOMUTE_LED_VER;
		break;
	default:
		return -EINVAL;
	}

	[...]

	/*
	 * Output parameters define: 0 means mute LED is not supported, Non-zero means
	 * mute LED can be supported.
	 */
	if (led_version == 0)
		led_version = force_led_version;
	if (led_version == 0)
		return 0;

Feel free to add

    Co-developed-by: Rong Zhang <i@rong.moe>

if you adopt this approach.

-- 
Thanks,
Rong

