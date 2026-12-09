Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855263;
	b=xFPgWtRMnvvgvCXILNdsD05qATX6DvlqrmsHjm57ketOh85lSSG74BIibVgU3+1HLuew
	 O6aVX5G7AVQqywO46MOJu/gWC0d6U5ux0usx8u22mTdPcOgcqVqax0adDAEdfN0rDrSPM
	 Cd7H8wOnl40bZqSXhUX0c52ArR21djIfKOaR0bMdL/cCMBmeqn0ImEtOXwROkQ92zkdA7
	 jaZ3CLg4WfbIDa0+Bg2CcHoIlqgzdg0kOP8M4Byc0wOzL+3cgGgPjMbjs8ELlsJwwxida
	 ho7vjQn8XslOi+FgkK8W/tA3Xx4lc7zlLu7SyL6TQCED3fEcB8ohdBk7Z2dDkIvp4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855263;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=J9Mj5hbDCY/Zb9XBoEVnzKtw9zTaXxKPtQHOE4Dnh/E=;
	b=KHl3G+ZPtMos+8MqsFKR9M9wXi83nfi2pX/VqT0Pe3I3DMNNGWeqxUnT8pHCFAxWbp7e
	 9ka3DIBQ+1Mq9WfNBMPi2BfmuP9vQcRqXfrOfErecd/IIWyRolfGWUIgybw/0R6oJvXPe
	 SAs0/ZDLNFwQYF1hMDdLzhG6UA54r4QjRZ9r2zMx6iIjdLBuCMlWTeWaOSWHSLlGUXzzP
	 aOCGoqAu1FYE6lr/LYYex/wSxwHrCXomrf4WIqLHR17JXIyVQ9lY3ORFfm8GgcFcfbuP7
	 AzAcjf7YWQ43NhgFvoULhLpxOY9UEGELei35CbQaEQfz01tA1w3jSateDhwbDPUvTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JG5PH+j3;
	arc=none smtp.remote-ip=95.215.58.181
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9723F606A32D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 22:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9723F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JG5PH+j3
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rrWV8uGE8d7E+vDkO63on8Lu56db/0Nevm1SACW21eY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796855261; v=1; x=1797460061;
 b=JG5PH+j31XnV8C0L/+eWimEkJNxb/IkmM14dMdaBk22v2wSPjphD+Eht6lQFrwsVQJ+U/jIU
 51zgkhNr5pKPRO3Qnoxt841OuUudNfeRbpJmhSfR6DtF6/fPjkQHhl58RlLobKG9X+AfDxyPRJD
 380znjktY7x1eIe+0NusS7Z0=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 912e3c08ae6d872d;
	Wed, 09 Dec 2026 22:27:40 +0000
X-Mizu-Trace-ID: 912e3c08ae6d872d
X-Migadu-Flow: FLOW_OUT
Message-ID: <45d72384-94e4-426d-ad68-0a1428b55ae6@linux.dev>
Date: Wed, 9 Dec 2026 23:27:38 +0100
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
Subject: Re: [PATCH 2/2] platform/asus: asus-wmi: Fix rfkill hotplug workqueue
 lifetime
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, corentin.chary@gmail.com,
 luke@ljones.dev
Cc: ilpo.jarvinen@linux.intel.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
 <20261206015613.3417733-3-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261206015613.3417733-3-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/6/26 02:56, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> If PCI hotplug slot registration fails, asus_setup_pci_hotplug()
> destroys the workqueue while its pointer is still published. The caller
> then registers ACPI notifiers that can use it, and error cleanup can
> destroy it again.
>
> Publish the queue only when setup succeeds or another driver owns
> the PCI slot. In the latter case, retain ACPI notifications to refresh
> the WLAN rfkill state without managing the PCI slot. Skip notifier
> registration on other setup errors.
>
> On teardown, remove the ACPI notify handlers and drain the workqueue
> before releasing the WLAN rfkill device and the PCI slot.

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Fixes: 279f8f95493c ("eeepc-wmi: serialize access to wmi method")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/platform/asus/asus-wmi.c | 47 ++++++++++++++++----------------
>  1 file changed, 24 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..b509a91fc 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -2459,18 +2459,18 @@ static void asus_hotplug_work(struct work_struct *work)
>  
>  static int asus_setup_pci_hotplug(struct asus_wmi *asus)
>  {
> -	int ret = -ENOMEM;
>  	struct pci_bus *bus = pci_find_bus(0, 1);
> +	struct workqueue_struct *workqueue;
> +	int ret;
>  
>  	if (!bus) {
>  		pr_err("Unable to find wifi PCI bus\n");
>  		return -ENODEV;
>  	}
>  
> -	asus->hotplug_workqueue =
> -	    create_singlethread_workqueue("hotplug_workqueue");
> -	if (!asus->hotplug_workqueue)
> -		goto error_workqueue;
> +	workqueue = create_singlethread_workqueue("hotplug_workqueue");
> +	if (!workqueue)
> +		return -ENOMEM;
>  
>  	INIT_WORK(&asus->hotplug_work, asus_hotplug_work);
>  
> @@ -2479,16 +2479,19 @@ static int asus_setup_pci_hotplug(struct asus_wmi *asus)
>  	ret = pci_hp_register(&asus->hotplug_slot, bus, 0, "asus-wifi");
>  	if (ret) {
>  		pr_err("Unable to register hotplug slot - %d\n", ret);
> -		goto error_register;
> +		asus->hotplug_slot.ops = NULL;
> +		/*
> +		 * If another driver owns PCI hotplug, the notifier can
> +		 * still update the WLAN rfkill state.
> +		 */
> +		if (ret != -EBUSY) {
> +			destroy_workqueue(workqueue);
> +			return ret;
> +		}
>  	}
>  
> +	asus->hotplug_workqueue = workqueue;
>  	return 0;
> -
> -error_register:
> -	asus->hotplug_slot.ops = NULL;
> -	destroy_workqueue(asus->hotplug_workqueue);
> -error_workqueue:
> -	return ret;
>  }
>  
>  /*
> @@ -2571,9 +2574,13 @@ static void asus_wmi_rfkill_exit(struct asus_wmi *asus)
>  	if (asus->driver->wlan_ctrl_by_user && ashs_present())
>  		return;
>  
> -	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
> -	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
> -	asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P7");
> +	if (asus->hotplug_workqueue) {
> +		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
> +		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
> +		asus_unregister_rfkill_notifier(asus, "\\_SB.PCI0.P0P7");
> +		destroy_workqueue(asus->hotplug_workqueue);
> +		asus->hotplug_workqueue = NULL;
> +	}
>  	if (asus->wlan.rfkill) {
>  		rfkill_unregister(asus->wlan.rfkill);
>  		rfkill_destroy(asus->wlan.rfkill);
> @@ -2586,8 +2593,6 @@ static void asus_wmi_rfkill_exit(struct asus_wmi *asus)
>  	asus_rfkill_hotplug(asus);
>  	if (asus->hotplug_slot.ops)
>  		pci_hp_deregister(&asus->hotplug_slot);
> -	if (asus->hotplug_workqueue)
> -		destroy_workqueue(asus->hotplug_workqueue);
>  
>  	if (asus->bluetooth.rfkill) {
>  		rfkill_unregister(asus->bluetooth.rfkill);
> @@ -2663,12 +2668,8 @@ static int asus_wmi_rfkill_init(struct asus_wmi *asus)
>  		goto exit;
>  
>  	result = asus_setup_pci_hotplug(asus);
> -	/*
> -	 * If we get -EBUSY then something else is handling the PCI hotplug -
> -	 * don't fail in this case
> -	 */
> -	if (result == -EBUSY)
> -		result = 0;
> +	if (result)
> +		goto exit;
>  
>  	asus_register_rfkill_notifier(asus, "\\_SB.PCI0.P0P5");
>  	asus_register_rfkill_notifier(asus, "\\_SB.PCI0.P0P6");
