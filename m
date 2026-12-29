Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526326;
	b=aBQWYrVw7Npp4UWlCgIEoIRb97iibJfwBEpRv7p9FLaH7ix1MoIoLxBGfcmzfQ1CDl7x
	 EI1e3s6ts/ee2z+T1/dPFL/tLwr+TRn12op3wvsQnx1cyjkgmILWCDqVv7yypTDqj/GqO
	 VMTQfwVtpsatBSGDDCz7H3/2eSajo7ipYMiL/+b0ttN6QMkqPEr7fSoz60w1FDbLmpKOI
	 istGzzoX7kvEFOxdzJa6Xx6RYZuprCEHq8kAX/5rdHNAL6Fv7qWJ4vipoFqdawVX1hYRh
	 +GiZY0kmWGQvvu4lj9R+Q9jn1AQfaXPLr4IH93EUcqQ+9IpgCXPZEMd362qB5pRlufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Ehu1OVe4Uea9KFoTh1jfIaNhEwpeGjqzm59PZre4VyE=;
	b=BDt6batsYdAkJIgdR9aB5x2K3MGmf5sOmg4hm5i6jbg0vLZ4UsKFLLtaY+MdbgXRB+Dr
	 BwZPeybOv6gzaqsGj8ylByIxdwjbVgsHFX3vkzS4dauFLgCllWsWcE8Bc4HT1tPPEn+iJ
	 DhpfVleo5OFFwn48N/Wunk66NUqWDgfpSDcm3b+/FrusUWrPffGP3+DkrBf9IKevhfCsv
	 tjBZgB8lOkiYI6v/GPXINNlYbDMYQ4IoDU6ojsKtFfpMJCleJ7Vxw3zgzjoQ2W17g9Ylq
	 IvdAPosVgug4BNvtPx8JVxDE6hTQim4xf7B+UH+D4RyKEAx1+itf6lRM0mkc5vj85yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgufTgb9;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ECC10606A685
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 06:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC10606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgufTgb9
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so14204112eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 22:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526325; x=1799131125; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ehu1OVe4Uea9KFoTh1jfIaNhEwpeGjqzm59PZre4VyE=;
        b=CgufTgb9ARtYkxN2Yv0sTPm5AVJDkQthebiXP1/knc1FKGNXWQ0Y9HxOK7875Ghbmg
         3ixYS57cQcS4f8ZERlhUzBN181GnHqX0H2a4x03Ly1LOPQNBQJabsk5Dz5RX4dHKhOfA
         nwgEELS062oXmSLqfbkJ1Cild62NlKK0NcmZgrJTgRCLW7ShTZo0N7z/fUbofffvRKWM
         qASnZI0EZoHbSOtPcUQrUd8qp8qPDqRWTszul65QVWkB1Z2wVGz/BkOwkuW99YWJ1/VJ
         trxegu1STalDjsRQ7FQssw0rPjM2zsth54bwHDmfe2O4atg3wc3sxQROqxSSpnzhXF3k
         1Ibw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526325; x=1799131125;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ehu1OVe4Uea9KFoTh1jfIaNhEwpeGjqzm59PZre4VyE=;
        b=CxlBKYftF/+nE5MVw/qHpN7jraXdYs78w6hiialmOsWvXgEexjE827WqnB6gjwy6qS
         rDD+ks5GhZPIbptKp/uUsgmlr/SoQH8kZhHmB4XDIYYwA5+qQr8ORKuDQegvP3qeU09Z
         XA7X+UTCOA2Onr6xvrmO3Bybyl6bS5zgH1Qq+W/B9hTtfdNf8jvHsTbTNdqhF49A+5gm
         CGK6sfSBcf9e5J4hqhQ9aDs9IQVo9fkWwgUuBzuhWeDAVayjORSQYVeKu1i/uqOlUUvi
         ck3tci4dJOYJx4HMG6DYZ712qaq7OnK1NkonwbNwqmpANJWXG3VupH8VVczhr6IR2Fi0
         BHfQ==
X-Forwarded-Encrypted: i=1; AL+hErG//UaeWw8P/Y9cPXYmEOM3rNjXjUA5JbUCqt+r8G60/C5d5HRQtazvuOcRN4CMVW/almkANkqP83BPnLwJz2NMzcu2@vger.kernel.org
X-Gm-Message-State: AB4q+uEfioZQXRa9fjzQhIH0is3TgEg9Sr6EfstlZYICYPinUjZI+b5k
	wkfpHR/Ij9nmEAnxt8BgLVzlYJvz2iDJ271Eztl20qp3GdyfiCpqWApd
X-Gm-Gg: AZFdTZftDrJBCEwDWC3lCME5Sd/W2akZFcoJzvHEA33U9akIMGCK+Lf33Ru3NWRDuJQ
	hI6g8EjU+ToYw9h3/3UM9YfHQYrdD1XBhMDCq5jlf61JA9NhwJI8e5UQJfO/OJ2/RCd2mxXnDjX
	vF4XsRT8FSqr2BJE8Fp9aKnHjaYz6L0+tE34n5YHVNohMyUcYJFLgcWnzDcya/1Ny4hz6g4fcAq
	dRXm6Ne7TzvLAJDPiC8i7F2sXRGY4hyiGtXpxGIYlyroNYsUK1YvqUxggqX23Dn/3m5NFt2TK+b
	qT+WTFiDgDrnC92QJYDKRyLxaa8E4n4l91xrDt+mlUEd9C/vSKYAJp6xK6qx/vmZ7Jlcj1+V7C9
	CAzUigWE8vC+SlRsnb4x+T2dZPODCkO2WU+IRAzFAUGEri6cV5C7Gz8XjEFZ78fXu90JGkS1WaE
	JN8edrxgQMueInXhsXOiDjHa6iEKBHdSTKMfU+T248qofSOn5L+WwF3gDlPH2geE0ZMuJjlHW/m
	hiOqLt+V/m8ApyNYwlG/Nj301zZya1LrWXYuf7lRcqrjoUaOf9FCkxvFXpHDOLO/Qm+iNNtOnOG
	6d1AsZjviUadX5HoCh26ATisUDmks4rQJF0olUZDWn3kdQKeynWFXo+jKo0XUUDxiGe7V05dy5E
	PweHlepdDs+M+DSQ=
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id 5a478bee46e88-38b27905224mr30509857eec.18.1798526324673;
        Mon, 28 Dec 2026 22:38:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm17864861eec.5.2026.12.28.22.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:38:44 -0800 (PST)
Date: Mon, 28 Dec 2026 22:38:43 -0800
Message-ID: <5e63089a117ac3a86df6aca335fa93a2@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Mateus Seiboth <mateusseiboth@gmail.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/surface: surfacepro3_button: Report a power press that woke the system
In-Reply-To: <b4efe583-d734-4bef-b162-06c3382c926e@kernel.org>
References: <20261228124906.2840826-1-mateusseiboth@gmail.com> <b4efe583-d734-4bef-b162-06c3382c926e@kernel.org>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Hans,

On Mon, Dec 28, 2026 at 08:15:33PM +0100, Hans de Goede wrote:
> Hi Mateus,
>
> On 28-Dec-26 13:49, Mateus Seiboth wrote:
> > On a Surface Pro 3 (MSHW0028), one press of the power button after the
> > screen timed out often leaves the screen dark, and it takes several
> > presses to turn it on. While the driver is suspended,
> > surface_button_notify() signals the PM core on a press and reports no
> > key, and resume only clears the flag. The press wakes the system, or
> > aborts a suspend still in progress ("Abort: Last active Wakeup Source:
> > MSHW0028:00"), but userspace never sees a key, counts no user activity
> > and suspends again about 200 ms later.
...
> I'm tempted to say that the same goes for Android on x86_64 and
> it should also find some way to deal with this in userspace.
> But also see below for an option to simplify this patch instead.
>
> Wakeups which should immediately re-suspend basically should
> never happen on x86_64 (Linux does not really support connected
> standby or something like that ATM).
>
> My big question is what about the ACPI power button handling,
> but I see that that already sends a KEY_WAKEUP on every
> resume. Independent of a power-button press actually having
> happend which is kinda bad.

Agreed, acpi_button_resume() unconditionally sending KEY_WAKEUP on every
resume is bad and not something other drivers should copy. Non-user
wakeups like RTC or charger events do happen on x86 laptops and need to
stay in dark resume instead of turning on the screen.

On x86 Googlebooks, userspace handles this using kernel PM wakeup
counters instead of kernel KEY_WAKEUP hacks, and Android can follow the
same approach. AOSP's InputFlinger already reads each input device's
sysfs wakeup event_count via EventHub::getKernelWakeupEventCount() and
exposes it through InputManagerInternal.getKernelWakeupEventCount().
Userspace snapshots the counts before suspend and diffs them on resume;
if an allowed input device's event_count went up, it calls
PowerManager.wakeUp() to turn on the screen, while non-input wakeups go
right back to sleep. That covers atkbd, USB HID, and button drivers that
wake the kernel without delivering an EV_KEY. Googlebooks also exclude
the ACPI "Power Button" input device in userspace and rely on
cros_ec_buttons or the built-in keyboard for real KEY_POWER events, so
acpi_button_resume()'s unconditional KEY_WAKEUP does not break dark
resume.

...
> > +	if (button->suspended) {
> > +		/*
> > +		 * The press is not reported while suspended, so userspace
> > +		 * would not know the power button woke the system and puts
> > +		 * it back to sleep: resume reports it as KEY_WAKEUP.
> > +		 */
> > +		if (pressed && key_code == KEY_POWER)
> > +			WRITE_ONCE(button->wake_press, true);
>
> I believe that Android accepts KEY_POWER as wakeup event too,
> right ?
>
> So I think instead of all the extra code this adds you can just
> remove the:
>
> 	if (button->suspended)
> 		return;
>
> here, that was likely added to avoid reporting power-button
> presses which woke-up the system to avoid the GNOME immediately
> re-suspending problem mentioned above.
>
> But that is handled in userspace now, so it should be fine to
> just drop these 2 lines as a much simpler solution.
>
> Alternatively I think just directly doing the:
>
> 		input_report_key(button->input, KEY_WAKEUP, 1);
> 		input_sync(button->input);
> 		input_report_key(button->input, KEY_WAKEUP, 0);
> 		input_sync(button->input);
>
> here should also work.

I'd rather not add KEY_WAKEUP mangling to surfacepro3_button. Drivers
should report the actual hardware event or signal PM wakeup, not
fabricate KEY_WAKEUP press/release pairs that lose press duration.

surface_button_notify() already calls pm_wakeup_dev_event() on press, so
userspace can handle this via getKernelWakeupEventCount() without kernel
changes. One catch is that surface_button_notify() currently calls
pm_wakeup_dev_event() for Volume and Home as well as Power, so if Volume
should not wake the screen, the driver can either restrict wakeup
signaling or drop the suspended check and report real KEY_POWER instead.
Reporting real KEY_POWER would match gpio_keys and cros_ec_keyb, though
changing surfacepro3_button's behavior after all these years might
surprise non-GNOME Linux users running systemd-logind.

Thanks.

-- 
Dmitry
