Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169760;
	b=ZeKBIS1JjXTe8ycNP0FVkxoiP7dtVOsfcRwg9b9mZTAwRYEQmbwOzpcB8YHx/NXvW4yz
	 2do8obwUY8FotnsqZ8TojJN3+NrqYDcZ/32gwoMkE6MOnGhVjIPV5zex0BK/cvG4jglQU
	 mh9WoxIKcEwKduLZQqzF3GWGgXFdbnIB2KYU6e7T0QZtXgqxuWTbSCxQ7F5/WRBKp/cv/
	 eFUUIaXwKVywgT9WkSM2l3ublfR7Q+w7bA8sgNxXvw6lZ4/nZFRmMxd1ag1Bw51PP2D84
	 oS2EAKC4gx0O8eF96+fJvaWSAKfB1M8iZNMMxHZ5tYkAAyvF97Df68CZgu5zca54nEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169760;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=y7/PUMKq7YHYPWf84jAq34X2CV2vuT+ViktPvRuimLI=;
	b=JsI/wBDddvpfbdjmdGDNBGHGy/KMIBoKM29jwqaBpJlbZFxTFjO+ii7c8y0Lm0eq3q0j
	 KNBy4HoJvJuNMpvgCPlDuxUghCbevhoEOkZYZQvuK/WrVtatc/4NAty12rUFi7BA4iOoE
	 9tOqFelWdylkdMHRXsH1N3ad7472ANAqNCvWLIAHfShkbspuwhP8abX1Gkwg1A/IYTO3e
	 2CGEodwITusYu/RGkNxQ035QCFrce9tn2Whp/HkViGBUGhspKjqtyxfkLByK/+iEtcY7Q
	 kPL/ITqcXDDk1mUEXnuv1EvbS/U5WztFVx/zmqw/iG/x1G1ZF83D2iE4+BhCtP2M8yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LOwv0A66;
	arc=none smtp.remote-ip=91.218.175.62
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F6F606A33F
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 13:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F6F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LOwv0A66
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qGksXOb+gGeRjS8+V7qKz6VEUAhM+6fnQfaannpWsfo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797169756; v=1; x=1797774556;
 b=LOwv0A66LVCjCZMwuMvCk3V1FMYzpbf4UvRl3CpgnRZFgdf1sXt94oD7ih44PQUxqCb35M8d
 T5OLv1YssvSJ1DRBLsVNhCLEGblNMyMEI0mHCIa3MgrndpoUJp4eT58kJCIF/1BtsxZ7wfJCUYF
 MDXKbyfTxHPNKFInu3cWFUaE=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a89c5c66d1ddebe7;
	Sun, 13 Dec 2026 13:49:16 +0000
X-Mizu-Trace-ID: a89c5c66d1ddebe7
X-Migadu-Flow: FLOW_OUT
Message-ID: <e9918830-b07f-43a6-8d8b-45d502211240@linux.dev>
Date: Sun, 13 Dec 2026 14:49:04 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore battery charge threshold
 after hibernation
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v1-1-97a4be2a8d94@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/13/26 01:17, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA, the firmware resets the battery charge
> control threshold (ASUS_WMI_DEVID_RSOC) when the system is powered off
> during hibernation. After resuming from hibernation, the sysfs attribute
> charge_control_end_threshold still reports the cached value, but the
> battery resumes charging past that threshold until userspace writes the
> value again.
>
> Initialize charge_end_threshold to -1 (matching the existing >= 0 check
> in charge_control_end_threshold_show()) and re-apply it to
> ASUS_WMI_DEVID_RSOC in asus_hotk_restore() when battery_rsoc_available
> is set and a valid threshold has been configured.
>
> Tested on an ASUS Vivobook 15 M1502YA: with charge_control_end_threshold
> set to 60 at 68% battery on AC power, the battery now remains
> "Not charging" after resuming from hibernation instead of switching back
> to "Charging".

Hi Slava,

I had no idea some models did this.

Do you also know if the limit is reset on poweroff?

Are you sure placing that into a function called 'asus_hotk_restore'
is the right thing to do?


> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
>  drivers/platform/asus/asus-wmi.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index c57908e6c..3cfcc12e1 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -1596,7 +1596,7 @@ static DEVICE_ATTR_RW(mcu_powersave);
>  /* Battery ********************************************************************/
>  
>  /* The battery maximum charging percentage */
> -static int charge_end_threshold;
> +static int charge_end_threshold = -1;
>  
>  static ssize_t charge_control_end_threshold_store(struct device *dev,
>  						  struct device_attribute *attr,
> @@ -5482,6 +5482,11 @@ static int asus_hotk_restore(struct device *device)
>  	if (asus_wmi_has_fnlock_key(asus))
>  		asus_wmi_fnlock_update(asus);
>  
> +	if (asus->battery_rsoc_available &&
> +	    charge_end_threshold >= 0 && charge_end_threshold <= 100)
> +		asus_wmi_set_devstate(ASUS_WMI_DEVID_RSOC,
> +				      charge_end_threshold, NULL);
> +
>  	asus_wmi_tablet_mode_get_state(asus);
>  	return 0;
>  }
>
> ---
> base-commit: efc310878106a5fa976603093814b63d6ac26fb9
> change-id: 20261213-asus-wmi-restore-charge-threshold-a2d0bcc81d9b
>
> Best regards,
> --  
> Slava Birin <slavabirin1@yandex.ru>
>
>
