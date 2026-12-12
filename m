Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082790;
	b=O1lSa4RoJYGVeF9Y9RLF3hX1iMez76uhz3T9IRnM60jrdjdb+lxievmwM7uYzp+GZCMM
	 cnkap5O0byhoDTOZ2z4Rp1sSKaYRYgwagkC72jwiaYpR6vg4Kcnoe4Qlz/kN8GQg7TLss
	 7gfVS/Mgf/HQUWF1p8tH1UtlQtdoke8JoB6obk8T0SsrcKr7wJSPuPKYejKytBskdhEGp
	 gw3wMrHLa7Cvv/FwU3i6Y4iDsnYeZIjRE/x8XtkvpDvZP3E3MfJFRcApJaLT4LkSPHA0E
	 r+UxWavUoHOLceorG2aXjRnBsztS73UZJbcVVdHMkf38F1SlwwK085pB/828G1HK6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cIO50mgMv2YhChkOF4q+ml7HSaXF88KdaeeIGQFE6fI=;
	b=gQr+dt6+TM5SU3dRX9HP/f39p4r/KkA2/tHuRcQNTMGR7COkDH7L+4FbVx+e2PLG1FF5
	 D0BdAv6w8ocqE04t4r4QxsjeFQmCQHa0bRa3hf0FeZWAoMQG4MKfucPpFIwySv7CGvSaW
	 vGteiUtNCiZkSKydwEDtpHpC3/6gZ7hxChlOYCEvfARWXMS5TIdacdB2YT/4rSxpGthgq
	 MxtWET9pCtvl0dL4sLJDMkzdop/VLFEpnxU7HjssdT0Fr5+fHXCjX1/tttZa+XVP8NAvq
	 MgaGMEm9bDw0DxTyWrr7QHMb7RXg59oOuMZGt3bPnc2OX1cKmZuphvNzde6KRyanukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwAiSz9z;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309BF606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 13:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 309BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wwAiSz9z
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MCHSYCKZu5doMnFd1Hw40VWfjhFAXro4AdFWk6UFzpM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797082787; v=1; x=1797687587;
 b=wwAiSz9zOw4hY4Z8IVFumjxhE6wC+ciDd6Z3uvWTod4mV2KW34DAPJXR7jsIdTdcm0EahsEv
 pJLqhNLiC1kYa2uH6s1yS48Qw6DYze7z0vPlyXqioJwAbn8OUuvsmZZeZ91wFzffAXlpxChhwe+
 oVaLOoHrCdM1zE3KrwVdBeso=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e6a5daf2e064c51;
	Sat, 12 Dec 2026 13:39:47 +0000
X-Mizu-Trace-ID: 3e6a5daf2e064c51
X-Migadu-Flow: FLOW_OUT
Message-ID: <e11cd350-960c-4cd1-a545-e23b4e88c8ba@linux.dev>
Date: Sat, 12 Dec 2026 14:39:45 +0100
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
Subject: Re: [RFC PATCH] platform/x86: asus-wmi: Support 256-level EC PWM kbd
 backlight on P5440FA
To: Abdullah Aamir <abu378072@gmail.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
 "Luke D . Jones" <luke@ljones.dev>, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212021950.54526-1-abu378072@gmail.com>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212021950.54526-1-abu378072@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On 12/12/26 03:19, Abdullah Aamir wrote:
> On the ASUS ExpertBook P5440FA (BIOS P5440FA.317), the WMI keyboard
> backlight method (0x00050021 -> \_SB.PCI0.LPCB.EC0.SLKB) indexes a
> 4-byte lookup table (PWKB = {0x00, 0x55, 0xAA, 0xFF}) before writing
> the resulting 8-bit duty cycle to the Embedded Controller:
>
>     Method (SLKB, 1, NotSerialized) {
>         KBLV = (Arg0 & 0x7F)
>         If ((Arg0 & 0x80)) { Local0 = DerefOf (PWKB [KBLV]) }
>         Else { Local0 = Zero }
>         ST9E (0x1F, 0xFF, Local0)
>         Return (One)
>     }
>
> The EC also exposes \_SB.PCI0.LPCB.EC0.ST8E(0x1F, 0x00) (used by _Q80
> on lid close/open) to read back the exact 0..255 PWM duty cycle.
>
> Because PWKB[1] is already 0x55 (33% duty cycle), the dimmest WMI
> level is overly bright in dark environments and userspace cannot use
> the full 8-bit PWM range supported by the hardware.
>
> Add a kbd_led_ec_pwm quirk flag in struct quirk_entry and enable it
> for the ASUS ExpertBook P5440FA in asus-nb-wmi. When standard WMI
> keyboard backlight presence is detected and both ST9E/ST8E methods
> resolve and read cleanly:
> - Expose max_brightness = 255 on asus::kbd_backlight.
> - Read/write EC PWM directly via ST8E/ST9E serialized under
>   asus_wmi_eval_lock.
> - Clamp brightness writes to asus->kbd_led.max_brightness instead of
>   the fixed 3-level ASUS_EV_MAX_BRIGHTNESS.
> - Step Fn+F3 / Fn+F4 along a 16-level perceptual curve (gamma ~1.8):
>   because asus-wmi handles keyboard brightness hotkeys in-kernel
>   rather than emitting KEY_KBDILLUM* events, stepping by +/-1 over
>   0..255 would require 255 presses to span the range.
>
> Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): verified sysfs
> 0..255 read/write, Fn+F3/Fn+F4 hotkey stepping, and
> brightness_hw_changed notifications (backported to the running 7.3
> kernel; compile-tested against pdx86/for-next).

Hi, thanks for looking into this!

I am reviewing your patches and I am finding none apply cleanly and I can't even
easily figure out why or what I'm missing.

Please do the following:
1. use pdx86/for-next or review-for-ilpo as a base
2. collect them into a patch serie so that it's easy to understand what needs to be
    applied in what order

Since I can't verify the context my review will only be about syntax/code/rules.

> Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
> ---
>  drivers/platform/asus/asus-nb-wmi.c |  15 +++
>  drivers/platform/asus/asus-wmi.c    | 165 ++++++++++++++++++++++++++--
>  drivers/platform/asus/asus-wmi.h    |   1 +
>  3 files changed, 171 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
> index ef8d6bca5..cfc731cd6 100644
> --- a/drivers/platform/asus/asus-nb-wmi.c
> +++ b/drivers/platform/asus/asus-nb-wmi.c
> @@ -103,6 +103,12 @@ static struct quirk_entry quirk_asus_b9406caa = {
>  	.kbd_led_no_readback = true,
>  };
>  
> +/* P5440FA: EC supports 256-level keyboard backlight PWM via ST9E/ST8E */
> +static struct quirk_entry quirk_asus_p5440fa = {
> +	.wmi_backlight_set_devstate = true,
> +	.kbd_led_ec_pwm = true,
> +};
> +
>  static struct quirk_entry quirk_asus_q500a = {
>  	.filter_i8042_e1_extended_codes = true,
>  	.wmi_backlight_set_devstate = true,
> @@ -195,6 +201,15 @@ static const struct dmi_system_id asus_quirks[] = {
>  		},
>  		.driver_data = &quirk_asus_b9406caa,
>  	},
> +	{
> +		.callback = dmi_matched,
> +		.ident = "ASUS ExpertBook P5440FA",
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> +			DMI_MATCH(DMI_BOARD_NAME, "P5440FA"),
> +		},
> +		.driver_data = &quirk_asus_p5440fa,
> +	},
>  	{
>  		.callback = dmi_matched,
>  		.ident = "ASUSTeK COMPUTER INC. Q500A",
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..f3c386de5 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -150,6 +150,12 @@ module_param(fnlock_default, bool, 0444);
>  #define ASUS_USB0_PWR_EC0_CSEE_OFF	0xB7
>  #define ASUS_USB0_PWR_EC0_CSEE_ON	0xB8
>  
> +#define ASUS_KBD_PWM_MAX_BRIGHTNESS	255
> +#define ASUS_EC_METHOD_SET_PWM		"\\_SB.PCI0.LPCB.EC0.ST9E"
> +#define ASUS_EC_METHOD_GET_PWM		"\\_SB.PCI0.LPCB.EC0.ST8E"
> +#define ASUS_EC_REG_KBD_PWM		0x1F
> +#define ASUS_EC_KBD_PWM_MASK		0xFF
> +
>  static const char * const ashs_ids[] = { "ATK4001", "ATK4002", NULL };
>  
>  static int throttle_thermal_policy_write(struct asus_wmi *);
> @@ -259,7 +265,10 @@ struct asus_wmi {
>  	int kbd_led_wk;
>  	bool kbd_led_notify;
>  	bool kbd_led_avail;
> +	bool kbd_led_pwm;
>  	bool kbd_led_registered;
> +	acpi_handle kbd_pwm_set_handle;
> +	acpi_handle kbd_pwm_get_handle;
>  	struct led_classdev lightbar_led;
>  	int lightbar_led_wk;
>  	struct led_classdev micmute_led;
> @@ -1894,19 +1903,141 @@ static enum led_brightness tpd_led_get(struct led_classdev *led_cdev)
>  	return read_tpd_led_state(asus);
>  }
>  
> +/* Perceptual 16-step curve (gamma ~1.8) for EC PWM hotkey stepping */
> +static const u8 asus_kbd_pwm_steps[] = {
> +	0, 6, 10, 16, 25, 36, 49, 63, 76, 94, 113, 134, 156, 179, 204, 229, 255
> +};
> +
> +static void asus_kbd_pwm_set(struct asus_wmi *asus, int value)
> +{
> +	u8 pwm = clamp_val(value, 0, ASUS_KBD_PWM_MAX_BRIGHTNESS);

I don't see where pwm is changed... If it's not changed make it const.

> +	union acpi_object args[3] = {
> +		{ .integer = { .type = ACPI_TYPE_INTEGER,
> +			       .value = ASUS_EC_REG_KBD_PWM } },
> +		{ .integer = { .type = ACPI_TYPE_INTEGER,
> +			       .value = ASUS_EC_KBD_PWM_MASK } },
> +		{ .integer = { .type = ACPI_TYPE_INTEGER,
> +			       .value = pwm } },
> +	};

why [3]? There shouldn't be a reason to specify that.

> +	struct acpi_object_list arg_list = {
> +		.count = ARRAY_SIZE(args),
> +		.pointer = args,
> +	};
> +	acpi_status status;
> +
> +	guard(mutex)(&asus_wmi_eval_lock);

Here you use guard to protext acpi_evaluate_method including the dbg_print,
below you use scoped_guard: pick one.

> +	status = acpi_evaluate_object(asus->kbd_pwm_set_handle, NULL,
> +				      &arg_list, NULL);
> +	if (ACPI_FAILURE(status))
> +		dev_dbg(&asus->platform_device->dev,
> +			"Failed to set keyboard backlight PWM: %#x\n", status);
> +}
> +
> +static int asus_kbd_pwm_get(struct asus_wmi *asus, int *level)
> +{
> +	union acpi_object args[2] = {
> +		{ .integer = { .type = ACPI_TYPE_INTEGER,
> +			       .value = ASUS_EC_REG_KBD_PWM } },
> +		{ .integer = { .type = ACPI_TYPE_INTEGER,
> +			       .value = 0x00 } },
> +	};

As before: [2]

> +	struct acpi_object_list arg_list = {
> +		.count = ARRAY_SIZE(args),
> +		.pointer = args,
> +	};
> +	unsigned long long res;
> +	acpi_status status;
> +
> +	scoped_guard(mutex, &asus_wmi_eval_lock)
> +		status = acpi_evaluate_integer(asus->kbd_pwm_get_handle, NULL,
> +					       &arg_list, &res);

guard vs scoped_guard.

> +	if (ACPI_FAILURE(status))
> +		return -EIO;
> +
> +	if (level)
> +		*level = min_t(unsigned long long, res,
> +			       ASUS_KBD_PWM_MAX_BRIGHTNESS);

Empty line please

> +	return 0;
> +}
> +
> +static int asus_kbd_pwm_step_up(int current_val)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < ARRAY_SIZE(asus_kbd_pwm_steps); i++) {
> +		if (asus_kbd_pwm_steps[i] > current_val)
> +			return asus_kbd_pwm_steps[i];
> +	}

Empty line

> +	return ASUS_KBD_PWM_MAX_BRIGHTNESS;
> +}
> +
> +static int asus_kbd_pwm_step_down(int current_val)
> +{
> +	int i;
> +
> +	for (i = ARRAY_SIZE(asus_kbd_pwm_steps) - 1; i >= 0; i--) {
> +		if (asus_kbd_pwm_steps[i] < current_val)
> +			return asus_kbd_pwm_steps[i];
> +	}

Empty line

> +	return 0;
> +}
> +
> +static void asus_kbd_pwm_init(struct asus_wmi *asus, int *led_val)
> +{
> +	acpi_handle set_handle, get_handle;
> +	int val;
> +
> +	if (!asus->kbd_led_avail || !asus->driver->quirks->kbd_led_ec_pwm)
> +		return;
> +
> +	if (!acpi_has_method(NULL, ASUS_EC_METHOD_SET_PWM) ||
> +	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_SET_PWM,
> +					 &set_handle)) ||
> +	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_GET_PWM,
> +					 &get_handle)))
> +		return;
> +
> +	asus->kbd_pwm_set_handle = set_handle;
> +	asus->kbd_pwm_get_handle = get_handle;
> +	if (asus_kbd_pwm_get(asus, &val)) {
> +		asus->kbd_pwm_set_handle = NULL;
> +		asus->kbd_pwm_get_handle = NULL;
> +		return;
> +	}
> +
> +	asus->kbd_led_pwm = true;
> +	asus->kbd_led.max_brightness = ASUS_KBD_PWM_MAX_BRIGHTNESS;
> +	*led_val = val;
> +	dev_dbg(&asus->platform_device->dev,
> +		"Using 256-level EC PWM keyboard backlight control\n");
> +}
> +
>  static void kbd_led_update(struct asus_wmi *asus)
>  {
> -	int ctrl_param = 0;
> +	int value;
>  
>  	scoped_guard(spinlock_irqsave, &asus_ref.lock)
> -		ctrl_param = 0x80 | (asus->kbd_led_wk & 0x7F);
> -	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT, ctrl_param, NULL);
> +		value = asus->kbd_led_wk;
> +
> +	if (asus->kbd_led_pwm) {
> +		asus_kbd_pwm_set(asus, value);
> +		return;
> +	}
> +
> +	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT,
> +			      0x80 | (value & 0x7F), NULL);
>  }
>  
>  static int kbd_led_read(struct asus_wmi *asus, int *level, int *env)
>  {
>  	int retval;
>  
> +	if (asus->kbd_led_pwm) {
> +		if (env)
> +			*env = 0;
> +		return asus_kbd_pwm_get(asus, level);
> +	}
> +
>  	/*
>  	 * bits 0-2: level
>  	 * bit 7: light on/off
> @@ -1938,7 +2069,8 @@ static void do_kbd_led_set(struct led_classdev *led_cdev, int value)
>  	asus = container_of(led_cdev, struct asus_wmi, kbd_led);
>  
>  	scoped_guard(spinlock_irqsave, &asus_ref.lock)
> -		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
> +		asus->kbd_led_wk = clamp_val(value, 0,
> +					     asus->kbd_led.max_brightness);
>  
>  	if (asus->kbd_led_avail)
>  		kbd_led_update(asus);
> @@ -1962,7 +2094,8 @@ static int kbd_led_set(struct led_classdev *led_cdev, enum led_brightness value)
>  static void kbd_led_set_by_kbd(struct asus_wmi *asus, int value)
>  {
>  	scoped_guard(spinlock_irqsave, &asus_ref.lock) {
> -		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
> +		asus->kbd_led_wk = clamp_val(value, 0,
> +					     asus->kbd_led.max_brightness);

I don't think anyone will get mad for not splitting this line. Make it one line please.

>  		asus->kbd_led_notify = true;
>  	}
>  	queue_work(asus->led_workqueue, &asus->kbd_led_work);
> @@ -2188,6 +2321,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
>  	asus->kbd_led.max_brightness = ASUS_EV_MAX_BRIGHTNESS;
>  	asus->kbd_led_avail = !asus->driver->quirks->kbd_led_no_wmi &&
>  			      !kbd_led_read(asus, &led_val, NULL);
> +	asus_kbd_pwm_init(asus, &led_val);
>  	INIT_WORK(&asus->kbd_led_work, kbd_led_update_all);
>  
>  	if (asus->kbd_led_avail) {
> @@ -4737,18 +4871,29 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
>  		led_value = asus->kbd_led_wk;
>  
>  	if (code == NOTIFY_KBD_BRTUP) {
> -		kbd_led_set_by_kbd(asus, led_value + 1);
> +		int next = asus->kbd_led_pwm ?
> +			   asus_kbd_pwm_step_up(led_value) : led_value + 1;
> +

variable declarations goes on top of the function.

> +		kbd_led_set_by_kbd(asus, next);
>  		return;
>  	}
>  	if (code == NOTIFY_KBD_BRTDWN) {
> -		kbd_led_set_by_kbd(asus, led_value - 1);
> +		int next = asus->kbd_led_pwm ?
> +			   asus_kbd_pwm_step_down(led_value) : led_value - 1;
> +

Same here.

> +		kbd_led_set_by_kbd(asus, next);
>  		return;
>  	}
>  	if (code == NOTIFY_KBD_BRTTOGGLE) {
> -		if (led_value >= ASUS_EV_MAX_BRIGHTNESS)
> -			kbd_led_set_by_kbd(asus, 0);
> +		int next;
> +

Same here.

> +		if (led_value >= (int)asus->kbd_led.max_brightness)
> +			next = 0;
> +		else if (asus->kbd_led_pwm)
> +			next = asus_kbd_pwm_step_up(led_value);
>  		else
> -			kbd_led_set_by_kbd(asus, led_value + 1);
> +			next = led_value + 1;
> +		kbd_led_set_by_kbd(asus, next);
>  		return;
>  	}
>  
> diff --git a/drivers/platform/asus/asus-wmi.h b/drivers/platform/asus/asus-wmi.h
> index 14f2c6c8b..ea84733dc 100644
> --- a/drivers/platform/asus/asus-wmi.h
> +++ b/drivers/platform/asus/asus-wmi.h
> @@ -42,6 +42,7 @@ struct quirk_entry {
>  	bool wmi_ignore_fan;
>  	bool filter_i8042_e1_extended_codes;
>  	bool kbd_led_no_wmi;
> +	bool kbd_led_ec_pwm;
>  	int key_wlan_event;
>  	enum asus_wmi_tablet_switch_mode tablet_switch_mode;
>  	int wapf;
