Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722973;
	b=kyttS/rglV8JnM1KYUclIjch2qPAdNelnPEIbWIl0BfAD6qDgD944UL0pvfieLS0lQgY
	 QP03C9vBwtOC9jysOqSlVFX5UgWfjw69lGdzD8RpSrByf+ra3wn5dHYJQmD4RV+m9MYRP
	 T9ctHBZhbZGR39AfG59lHHbMJgfgVTrsGGcNdWcjvCNppx2EYQSfy21qNIcaFIqr+DrdZ
	 QN1T84A6wVef2p7wyjTbT6O9rAE2Vviu5+AuJIakQD9Ex0o79bN5DybgJWawJxULQbW1y
	 Nh194+p7iuzoGOUxYhmLFBJ0QzMOqE+21Hly2eplkZuJkBRwzMo7AzcWk7DGnOPPQpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722973;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oe1DL4irMrDAUdIGxc4b2qQpOYUAUZeD5h/lj7KaBf4=;
	b=O/hcSBScVCb0Tl6YRFXo9HVhlQmZbkBX4LVZSb2j1aBMWTfT7vUDcScotOITPaNDCyyY
	 OKIgba/dReOMqc2P6ng4+D/wdNa70+B1qka1XJbqpJUHq7miQ2q8vMAqPZ6SNkTk/amel
	 unYlc8c0j6b5l4lZoFFOCr2WVEqAoWiIWmoQhtDSqTFDVLLKROR4fI3YX90NdwXO8BwoG
	 kRLMmlMavXzz8GpNTVID0lwQwbBzOkFQtZgZi63ALoaJ0RUcU7r7ovtp2+EUCavHZ8yNL
	 F0CAJGy852qq/PfQjsQ/aFJbSKlISwmB4eHI5Ddk/HV2B4wPf9a9WMhm1V23pkYyhFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVgK9tvu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB19606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 13:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVgK9tvu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5EF61F000DA;
	Thu, 31 Dec 2026 13:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722972;
	bh=oe1DL4irMrDAUdIGxc4b2qQpOYUAUZeD5h/lj7KaBf4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UVgK9tvuljgCqSZSigqbECeMomOK/rzRdKV9IB6K3dyj6hSYdj0traeOT9RjYqcPi
	 Iwg32IdHXW82sXrBcfvCawLooIT6HUgmhePrc7uJ5/mFVNjU4gUi8atyFr/9lgSfxg
	 7LLQHXX2M7VDeBylhmvsEPSHS1BdVP+zbsYyyJiw+ko/fLuOkubjHelPqsEVwUcgdE
	 doe6ZylmpcRLBTGpAWGDTGB8vdzwaGyss7/kbR+JTmQr2j+T/Evl9jYqMTL6gQudyF
	 bh2zh7lr/teWe0vS4BOex/op2/jbugLtDYYMRA2FPouuivwY20QNb09sfXbsOzrtI5
	 8iB0CmDrtu/Ig==
Message-ID: <30322743-3520-4841-8be6-0591d0f053a7@kernel.org>
Date: Thu, 31 Dec 2026 14:16:09 +0100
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
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Accept unknown mode for type
 4 multi mode
To: Ramon Zumstein <ramon.zumstein@gmail.com>, mpearson-lenovo@squebb.ca,
 derekjohn.clark@gmail.com, i@rong.moe, hmh@hmh.eng.br,
 ilpo.jarvinen@linux.intel.com
Cc: bberg@redhat.com, platform-driver-x86@vger.kernel.org,
 ibm-acpi-devel@lists.sourceforge.net
References: <20261231122639.61581-1-ramon.zumstein@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261231122639.61581-1-ramon.zumstein@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 31-Dec-26 13:26, Ramon Zumstein wrote:
> On a ThinkPad E14 Gen 2 (20TA, BIOS R1EET67W), the driver logs the
> following error at boot, on every resume and on every read of the
> hotkey_tablet_mode sysfs attribute:
> 
>   thinkpad_acpi: Unknown/reserved multi mode value 0x0000 for type 4, please report this to ibm-acpi-devel@lists.sourceforge.net
> 
> The same msg has been reported on other models, including the E15 Gen 2.
> 
> According to the ACPI tables of the E14 Gen 2, the firmware reads the
> current mode from the EC at boot and on resume, and stores 0 if the EC
> value is outside of the range 1-6. GMMS then returns type 4 with value 0.
> The firmware itself handles this case like laptop mode in another variable,
> and does not send a mode change event for it. So 0 means that no valid mode
> is available, and is not an unexpected value.
> 
> Map value 0 of type 4 to the so far unused TP_ACPI_MULTI_MODE_UNKNOWN and
> accept it as valid. The reported mode does not change, as the error path
> already falls back to laptop mode. Other types still log the error.
> 
> This does not fix tablet mode detection on convertibles where the firmware
> always reports 0.
> 
> Tested on the E14 Gen 2 with this change applied to the 7.3.11 driver: the
> error is gone on module load, sysfs reads and s2idle resume. On the current
> tree the change was only compile-tested.
> 
> An AI assistant was used to find the problem, analyze the ACPI tables,
> write the change and changelog, and run the tests.
> 
> Fixes: dda3ec0aa631 ("platform/x86: thinkpad_acpi: Implement tablet mode using GMMS method")
> Link: https://www.spinics.net/lists/ibm-acpi-devel/msg04411.html
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Ramon Zumstein <ramon.zumstein@gmail.com>

I think it would be better in this case to just not report a SW_TABLET_MODE
switch as part of the thinkpad_acpi input-device at all.

Having a SW_TABLET_MODE capable input-device makes userspace think it
is dealing with a convertable and changes some userspace behavior.

Regards,

Hans



> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index f9231a2f9707..9fd66376c651 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -1937,7 +1937,8 @@ static int hotkey_gmms_get_tablet_mode(int s, int *has_tablet_mode)
>  		/* In mode 4, FLAT is not specified as a valid mode. However,
>  		 * it can be seen at least on the X1 Yoga 2nd Generation.
>  		 */
> -		valid_modes = TP_ACPI_MULTI_MODE_LAPTOP |
> +		valid_modes = TP_ACPI_MULTI_MODE_UNKNOWN |
> +			      TP_ACPI_MULTI_MODE_LAPTOP |
>  			      TP_ACPI_MULTI_MODE_FLAT |
>  			      TP_ACPI_MULTI_MODE_TABLET |
>  			      TP_ACPI_MULTI_MODE_STAND |
> @@ -1953,6 +1954,11 @@ static int hotkey_gmms_get_tablet_mode(int s, int *has_tablet_mode)
>  		*has_tablet_mode = 1;
>  
>  	switch (value) {
> +	case 0:
> +		/* Type 4 firmware reports 0 if the EC provides no valid mode. */
> +		if (type == 4)
> +			mode = TP_ACPI_MULTI_MODE_UNKNOWN;
> +		break;
>  	case 1:
>  		mode = TP_ACPI_MULTI_MODE_LAPTOP;
>  		break;
> 
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7

