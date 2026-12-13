Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180670;
	b=NkQt87wa7HDIz1oLIHKLFBT/IH1jReahx+EGOo4/H9jhJnzAuL5UhY6rrSmkRjRIXvWM
	 jt21eQK05mPqWVsxYuun0v5wRWRyX6wdVeSKqelgQ6rAXJk2giNjZ/Ft6IC338Xn3pslt
	 z/KPlKEBR372ggVN9tdwAoq3n1SC3daHWi46MFfIY+EWaVRgqMSxfu7ajKuJfFMNP7cW6
	 ZzF/hq9aIrTQ0YJ8sH8YsBxB2qzHMyLH0r3iIEyMFlyUAt3FGJkvPWY8znxgdojue6TTi
	 DVMGbC+1PXXVEF7cvJo/38Ce4dJiAWkqqGybQqJ+UrJJtkJ7F8qRIFNCdvjquyZA9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180670;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xx43rQiCIhMct7wOjvq33s2gQNVgd17BnH9LKtnYiJM=;
	b=M1fN1+sjm9Nkz5tHXIFli+ZO1aa6o1Y+69bRcRf/MsW0fKjNVDO2bI0hXSiAri4vW9Jt
	 Y+A2uw5akmE2T0QxFXec22TxX4u9Kfy6T7yboRftX/H3Ma8NnSBe81R/qaRteAwwpoUrI
	 1T/0tN18ldyv6Qgy8+HraVYIT1hy7XRvhkBfzgixw5sWzh5372I5n70M4/w7t3NTHXU74
	 ZMt4v6zANDmCbLG/dfVLp2IW441MEsllIHLqw+1+cF3/FWZCQz8+WzK1P5wELWIY2NiF7
	 pnkRTOH0uXCHzfMkJZoECcm83AxOY3BW9mjZt6qQJ7dBwgPJMcanXdTMI0gb3Uw4ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UeXHyW1N;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21228606A699
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 16:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21228606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UeXHyW1N
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nBgeK81USW3kBECNTUndegjrFNPgj5ZHfpcSkEtDdLA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797180666; v=1; x=1797785466;
 b=UeXHyW1NeU/puNADlEhoY5QazuZq8vCkFCsPu4BWmVY/N+fvQIiSovaqfmtYCdazC9E/jYlc
 vlsqOqNLH55BmsctnvyG+qT77KHS7OVC15Sbsfdr8moOYdWZ2K+AnfDwEvEUe3+y3Ej8alARVGB
 iOe6HF6bjIfAxwo8op7ZZbVg=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d9e0ed9a7160964;
	Sun, 13 Dec 2026 16:51:05 +0000
X-Mizu-Trace-ID: 6d9e0ed9a7160964
X-Migadu-Flow: FLOW_OUT
Message-ID: <d6818f89-89a2-4fb4-8dc8-cd31994d6819@linux.dev>
Date: Sun, 13 Dec 2026 17:51:01 +0100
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
Subject: Re: [PATCH v2 2/2] platform/asus: asus-wmi: Restore battery charge
 threshold after hibernation
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-asus-wmi-restore-charge-threshold-v2-0-0d87da032862@yandex.ru>
 <20261213-asus-wmi-restore-charge-threshold-v2-2-0d87da032862@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261213-asus-wmi-restore-charge-threshold-v2-2-0d87da032862@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/13/26 17:49, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA, the firmware resets the battery charge
> control threshold (ASUS_WMI_DEVID_RSOC) across a hibernation (S4) cycle
> (normal suspend and poweroff retain it). After resuming from hibernation,
> the sysfs attribute charge_control_end_threshold still reports the cached
> value, but the battery resumes charging past that threshold until
> userspace writes the value again.
>
> Initialize charge_end_threshold to -1 (matching the existing >= 0 check
> in charge_control_end_threshold_show()) and re-apply it to
> ASUS_WMI_DEVID_RSOC in asus_wmi_restore() when battery_rsoc_available
> is set and a valid threshold has been configured.
>
> Tested on an ASUS Vivobook 15 M1502YA: with charge_control_end_threshold
> set to 60 at 68% battery on AC power, the battery now remains
> "Not charging" after resuming from hibernation instead of switching back
> to "Charging".

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
>  drivers/platform/asus/asus-wmi.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index f5b6d4927..5b7f3e54d 100644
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
> @@ -5482,6 +5482,11 @@ static int asus_wmi_restore(struct device *device)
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
