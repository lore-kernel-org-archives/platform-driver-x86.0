Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485337;
	b=5SPcMF4BUCyljmS8FlVZfBrNTc9lY2XO6c0R87RUZM1G39jeUb1jkTcLHNNVZ+mWhS3v
	 5fZAFC4AWZm+XElxDWBjcmpEuUQFT+pUw042Asl7mx0I6lj4QN512n1ck6WJyoDg+MTKj
	 YcTQPc4fGCtYEN7J9jcGyQ9wjvaDSo8/rH2jg8jgWaIsgHVkD+gBc89Sg71wG6K6Xutju
	 Ze5PHJ2IOp86B93CEqsa8KAUkGEfsIo1cF0uml9ctW/Qv4yUms7x1UwydsDsCi03fnSKe
	 WcjnBxTsVTvNE1SdMHRFo2kiFcLkQgq9DVVIP3gsqfCLnecT/UIyHdxm6+0yPqb6HRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485337;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZCKBPYHIrDH3RQ29HxfxhbmqFS52nrAtNrT//DUEiyw=;
	b=zU8UrfJILj/dUJEzv8EvpquFG335wG66dNp0ZklYwoWvKaUKJerqYqInQmXInSrKOMgB
	 z3dNZMcIE/W254OCCQPoUszS0eSXenkUmiwaoRjOOLFGzEl7nxWeLz589BotG6DjAdXR+
	 ONrhqon83Ub7B4QdpmdDIerKyd2hj4KWzA2Js6pt3kWxsV1f7OaWyk+gk/WomuUhimSB0
	 6uYsYi/g2cRHvDDKPJwY/VrD8inuQs4sEIoyiIuq2z8awru8ZITAQVcI+NJ5V31r1nRCT
	 1+4cMSDCVqcDqu+GJHme4aQykXZ54eUCpSLGmIshMwPTu5bEwcRph0Pnof0Bp5nBKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nLF/XUVm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0D7606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 19:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLF/XUVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BAE81F000D9;
	Mon, 28 Dec 2026 19:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485336;
	bh=ZCKBPYHIrDH3RQ29HxfxhbmqFS52nrAtNrT//DUEiyw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nLF/XUVmRfQLg01URh1n1DHkQfKjZ7mt8DDOb7Uxrl8sx6qP/zesFC/I+iz9/CmNF
	 IHREY1lCh9cqRMMVsfyffFzTNtazLxL1pU71X2uZUDHLqYArkPjlcHGK9IdDr4FsBs
	 gaUb5Heb7jLkd2J3litHS8+vn/KcjS6KqMxX8Eo2TxU2vy8M/l4yVHaX+xdAz3Zp7r
	 okNBN7wrevMW+BYzZTWvFVcKdISHHNCzMAXy2+EVKiuhvNIhyTv2ZSUAKnH8LxMFU8
	 gxb23BByCtoupEbARzgJ5m5AaEYy99ML2xrxkazgGde0bpkpWXVe02iTSIkDeq6Gtu
	 hW3JmwcJXH2rw==
Message-ID: <b4efe583-d734-4bef-b162-06c3382c926e@kernel.org>
Date: Mon, 28 Dec 2026 20:15:33 +0100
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
Subject: Re: [PATCH] platform/surface: surfacepro3_button: Report a power
 press that woke the system
To: Mateus Seiboth <mateusseiboth@gmail.com>, Chen Yu <yu.c.chen@intel.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
 platform-driver-x86@vger.kernel.org
References: <20261228124906.2840826-1-mateusseiboth@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261228124906.2840826-1-mateusseiboth@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mateus,

On 28-Dec-26 13:49, Mateus Seiboth wrote:
> On a Surface Pro 3 (MSHW0028), one press of the power button after the
> screen timed out often leaves the screen dark, and it takes several
> presses to turn it on. While the driver is suspended,
> surface_button_notify() signals the PM core on a press and reports no
> key, and resume only clears the flag. The press wakes the system, or
> aborts a suspend still in progress ("Abort: Last active Wakeup Source:
> MSHW0028:00"), but userspace never sees a key, counts no user activity
> and suspends again about 200 ms later.
> 
> Remember a power press that came while suspended and report it on
> resume as one KEY_WAKEUP press and release, as the ACPI button driver
> does for the power button in acpi_button_resume(). Volume and Home
> presses still only wake the system.
> 
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>


Thank you for your patch.

Based on some other patches from you I see that you are working
on Android on x86:

https://github.com/mateusseiboth/android_device_pc_x86_64

First of all: great to see this happen!

I already suspected this was about Android because the behavior
of *userspace* immediately going back to suspend when there is
no wakeup or power-button press is Android specific.

Actually we (kernel-devs) have had discussions about the opposite
problem for regular Linux distros with e.g. GNOME immediately
suspending again when woken up through a GPIO power-button press
because most power-button drivers on x86 do NOT report a key
event when the power-button press woke up the system.

Back then Dmitry nacked adding a kernel work-around for this and
said that userspace just had to deal with this. So now GNOME
ignores KEY_POWER button events for the first second after resume,
to avoid immediately re-suspending which is GNOME's default
power button press behavior.

I'm tempted to say that the same goes for Android on x86_64 and
it should also find some way to deal with this in userspace.
But also see below for an option to simplify this patch instead.

Wakeups which should immediately re-suspend basically should
never happen on x86_64 (Linux does not really support connected
standby or something like that ATM).

My big question is what about the ACPI power button handling,
but I see that that already sends a KEY_WAKEUP on every
resume. Independent of a power-button press actually having
happend which is kinda bad.

I also see at:

https://github.com/mateusseiboth/android_device_pc_x86_64/tree/lineage-24.0/kernel/patches

That you've a bunch of patches to deal with this.

Getting off-topic, but I think your acpi power button patches
are too complicated for upstream and need to be re-engineered
to just only report a key WAKEUP when a power-button press
was the actual PC wakeup cause, more or less like you are doing
in this patch.

Anyways this is a long-standing problem so I'm curious to see
you tackle this and hopefully you will be able to fix this.

Regards,

Hans




> ---
> 
> Notes:
>     Tested on a Surface Pro 3 by a user of a downstream 7.2.15 based kernel
>     that carries this change: "Surface Pro 3/4 Buttons" now advertises
>     KEY_WAKEUP, and after an s2idle cycle one short power button press
>     turns the screen on, with no new suspend right after it. Volume
>     presses during sleep still do not turn the screen on.
>     
>     On linux-next itself the change was only compile checked.
> 
>  drivers/platform/surface/surfacepro3_button.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/surface/surfacepro3_button.c b/drivers/platform/surface/surfacepro3_button.c
> index b38aa0100..3ce2061b0 100644
> --- a/drivers/platform/surface/surfacepro3_button.c
> +++ b/drivers/platform/surface/surfacepro3_button.c
> @@ -70,6 +70,8 @@ struct surface_button {
>  	char phys[32];			/* for input device */
>  	unsigned long pushed;
>  	bool suspended;
> +	/* a power press woke the system, or aborted its suspend */
> +	bool wake_press;
>  };
>  
>  static void surface_button_notify(acpi_handle handle, u32 event, void *data)
> @@ -121,8 +123,16 @@ static void surface_button_notify(acpi_handle handle, u32 event, void *data)
>  		return;
>  	if (pressed)
>  		pm_wakeup_dev_event(dev, 0, button->suspended);
> -	if (button->suspended)
> +	if (button->suspended) {
> +		/*
> +		 * The press is not reported while suspended, so userspace
> +		 * would not know the power button woke the system and puts
> +		 * it back to sleep: resume reports it as KEY_WAKEUP.
> +		 */
> +		if (pressed && key_code == KEY_POWER)
> +			WRITE_ONCE(button->wake_press, true);

I believe that Android accepts KEY_POWER as wakeup event too,
right ?

So I think instead of all the extra code this adds you can just
remove the:

	if (button->suspended)
		return;

here, that was likely added to avoid reporting power-button
presses which woke-up the system to avoid the GNOME immediately
re-suspending problem mentioned above.

But that is handled in userspace now, so it should be fine to
just drop these 2 lines as a much simpler solution.

Alternatively I think just directly doing the:

		input_report_key(button->input, KEY_WAKEUP, 1);
		input_sync(button->input);
		input_report_key(button->input, KEY_WAKEUP, 0);
		input_sync(button->input);

here should also work.

Regards,

Hans







>  		return;
> +	}
>  	input_report_key(input, key_code, pressed?1:0);
>  	input_sync(input);
>  }
> @@ -141,6 +151,12 @@ static int surface_button_resume(struct device *dev)
>  	struct surface_button *button = dev_get_drvdata(dev);
>  
>  	button->suspended = false;
> +	if (xchg(&button->wake_press, false)) {
> +		input_report_key(button->input, KEY_WAKEUP, 1);
> +		input_sync(button->input);
> +		input_report_key(button->input, KEY_WAKEUP, 0);
> +		input_sync(button->input);
> +	}
>  	return 0;
>  }
>  #endif
> @@ -219,6 +235,7 @@ static int surface_button_probe(struct platform_device *pdev)
>  	input->id.bustype = BUS_HOST;
>  	input->dev.parent = &pdev->dev;
>  	input_set_capability(input, EV_KEY, KEY_POWER);
> +	input_set_capability(input, EV_KEY, KEY_WAKEUP);
>  	input_set_capability(input, EV_KEY, KEY_LEFTMETA);
>  	input_set_capability(input, EV_KEY, KEY_VOLUMEUP);
>  	input_set_capability(input, EV_KEY, KEY_VOLUMEDOWN);

