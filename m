Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279625;
	b=ABSCeskjRcUo6n/aiEaFd9NSIpX85I71jN2ynuqwDYTY+qIIxZ1jOwR2ydyuq+fU5vc7
	 xiBHUUfc+6TjjaFMWewb0Qton2DX/5/AF5p89F8KyxGXCsKyeUlnOIfzGyC4mD65HS2P4
	 G0zfbMv1L/fckrHtgMWRAr1MxepZcLc4hebpqcDH8hbmUn9jC+HQDbOcYO/kEENl35F81
	 /7mUviaeKSmSrH2xoR3fXvbFzHUinbuCwMWoZop93z/ULHhQSkXWQU2w3okA42wJgvRlJ
	 OohLvzK45iVd9qybd2T8EafVqdcrEK2lxZiTAyt4DTjvdKMThW5H4DtPQ2z0cRKq5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279625;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=r3bvVT/yb5aGEa2A9xAmj/K+rnkrqaFTLCqCH6p6FbM=;
	b=SVtejvx8ARB+BRU0nYUgpNDCs0Wnwfmf/dMC4fzcwJ4CmYQGRNGQuKnpOq5/EONzmfEx
	 uEYXno09/op8lXlUNJS3YPgQM6WYi689gerKpSuYMhUQbMKbZEwUbEt0+f7E7Cjx1bIF5
	 rW/xKbVeTWs206IG7ou7oTbonbQFVRRgr8KC2c64bRGBeYohh/4jKriiEMIbGDgkGKEAV
	 UMXUb8PUJW7t/AsgZ+emGD99trGCvZZdw8EcTAmDhkSeUY5WflD1vWMxYpUR7y5pJ2Yng
	 WTwuSphLdD929MVEw0WMj3eo538TPs7r/NevlvVMRiwRAXLmvDnIfkb9deoxhb6X3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=oDYVp5qX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pnnb1lBY;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F7E606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=oDYVp5qX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pnnb1lBY
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.phl.internal (Postfix) with ESMTP id 35EDBEC0276
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:20:23 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 15:20:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797279621;
	 x=1797366021; bh=r3bvVT/yb5aGEa2A9xAmj/K+rnkrqaFTLCqCH6p6FbM=; b=
	oDYVp5qX8giwI1C5GwiIbRPlpghDigIFI5szH4W13Q99FTXj9+cEjDOaESzlLCI+
	P9mWj7Cnavzkl8vyTJhbTY6lWDinVLMqutB8YkjcJCNuaVp+BRLKhO924uWkby3S
	2TEEOqBHsdHz0XWnng9uRyeA9CS8TLyI/Oh9Nm9hnR+YGw9TVz5n0PRx6QupvDVB
	EjMz7WQS9LJxcpf7h/ZpKBraQpv1T6+01zRDy5zAvwnSXrGISJYVSmYd7B3lkRGS
	MSAjZgAMccBnxNHe65GUB79eh/dWbDdaNSm8dQ/2tpXVJp28rUCodfxvvU9cbBg/
	J+f2is+K8n+IDIGh3vHcPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797279621; x=
	1797366021; bh=r3bvVT/yb5aGEa2A9xAmj/K+rnkrqaFTLCqCH6p6FbM=; b=p
	nnb1lBYNOrhqnkeGsU4q352K9TEe26Vo2vw7V32qUiflPEBU/+sCcyZIcG4lS7/i
	J1Fc/a/U/CIKbFUZRoIKMdCs9McZgHJJPTKQfMfS5PvS/Tktv6w9xzu+WwHAtVtO
	jX4W52T6aKrczB9jrf6HSVAdRQJs32ahj9vI8MEOW2tgS7SxCyZf2od9jrh/+oSL
	P5Ad/p2k2RjF+QgIZlSZAmE5uwKnNrWPwHFK9wtQae1o6VEIoV4IY6KgHUafi5n8
	FZ85CuYsD1PsaWwREAsnKUNiD14TmUuR7VP43l6urld8S/Hpzzpv89fO9TPQU/wR
	1slq4kXET/W8F7rGm5ckw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797279621; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:YY2x57B6WgWrVVpL2vXfa9bXAe6pF6lQeMgDTU823+5zNtc
	YvwPXkmlYUmdp7AIhuIa5Y0XCyCP5AAsxnpYGem2YXLJ/M+BSnLU5ZISGf62v0zM
	4gFqhT7laXBw4QwDHFnThJevSqCI6kOWnn84SwIK/0bSDSbYRFha70XPzcgcjthS
	mD+Ujq59Pqs7W72L2TaggX3GP0wyIjctc2KoikPTdv1NFy+WUXBBUbCe7wLNhPgE
	7B6/5YO29RUAyDACSUUNWrR0Zf3vnZSP+gfb3GgJOUYqeAGJEy5Lpp08i9KgIRBk
	TQpY2DK2mGigqh8HPVQQ9qMMeZAqmUV1oaqtsHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1+9bj2B8VMDLfgzvvWfIiZ0zOnWjFYYU2w5ujv6gYvw=:nehr1Enprs3QhrJMhje0aeTiH2PovyTFNKl2DKGXKjQ=;
X-ME-Sender: <xms:hE8gawveO6k28Im2JAjZcos0JAaauVNt07Y83_qINGys6GJAhzLZBg>
    <xme:hE8ga4RAru9JGqXuV7vRxIv0bFhBLPHKxHBsjc4DkKgIhZ4WKEMUCBnqTbm0W9tiO
    BeitBqoFu26Ucy-_K-_Vklh-ebm64HDaFFAQFiGjgHNn4eV7vHYfi2U>
X-ME-Proxy-Cause: dmFkZTEnAkjQ/YytUQkkN89E5bsJJC31uXgazr9/jhjHwRQEoxCBCoW/DILS7BCNAkgI8s
    ragup1epqVOaIlT+x0ovOMHGzcpyiW8zSRc+DlXV99YoKHKh3ClBdvBdgVQqd36lG3iJnf
    zqFRvJE/4nioHtV2bqew8/rnLLGeYO8iGYBzJE8yZpfezKupxfI1g9pejUUPfFaFsWPky8
    CdtaV4jz+eAse2lsbW3wddL2TYFGamV896Sha1Os7eLeBMFPPak9Tr7LM2Px89O04H+4rd
    hw13Upo46wuLubdFGla9+16je3nm8si5TpYUUlS0XgziWb1Vl6H70bcfNs3iIKN+hBSeB+
    LoDqqkhg6Dko4ZtjO9c7owjaIohr6H7EQOFIfStv2wp1liL9/eHB6ZZWBYzyXs7DhvJBzs
    Rkcgh0SfyyRXSlo44uHQyZVvy+jLcn6KZXemHkTmZxzx4QlVuilVVXDaa+Tmfg0vVCNEFr
    EMSev+GM6Z0Y89IWiThLUr6fB7+wHSYdUzAlTC4PBGFxRZ/KlX1Fg+b41v7kpi4hLm7HUY
    kVVaRdssCFrdBxJovOZOrMd4UX//XzLwkzic0bde3P+2vbA7pN1xoksGvUtFeCQaxIv6+5
    uJHXPgiNily6wQFN8wG1CEIiqcUjHw1puJgdGzEiX3QprnKpcgs5WbBLfM4Q
X-ME-Proxy: <xmx:hU8ga0QUt7i7SCXtciJa9cpZ763HXvqcTF0YaM7lkaqmT8UvVEtBuQ>
    <xmx:hU8ga9qLvb8zoVzWvv-DIKKlxAzBTeBygkrsjWnmf7Ie6MCUH6bgJA>
    <xmx:hU8ga-2CHbgucJEPd_T6v8IaXL2JHxKIaL4yc7MT_aNIhTy7dnC3ZQ>
    <xmx:hU8ga84X391MWLX6CjbVExYxr8LnMuU4qih-ZFyoz5gW-T8v4H3dKg>
    <xmx:hU8ga7TUrQRkR6uTCmjDGtwJtNg46W3b_H_9689-7YCPTC0laGouEVgX>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id DB9B62C00085; Mon, 14 Dec 2026 15:20:20 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A-7xjXMFJpGk
Date: Mon, 14 Dec 2026 15:20:00 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>,
 "Henrique de Moraes Holschuh" <hmh@hmh.eng.br>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: ibm-acpi-devel@lists.sourceforge.net,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>,
 linux-kernel@vger.kernel.org, "kernel test robot" <lkp@intel.com>
Message-Id: <46277884-9dae-4a36-9b02-caaf3501a9ab@app.fastmail.com>
In-Reply-To: 
 <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
References: 
 <20261213-thinkpad-acpi-hotkey-poll-fix-v1-1-e64530cc6555@gmail.com>
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: guard hotkey open/close under
 HOTKEY_POLL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sun, Dec 13, 2026, at 8:09 PM, Dmitry Torokhov wrote:
> When CONFIG_THINKPAD_ACPI_HOTKEY_POLL is disabled, hotkey_poll_setup()
> is an empty stub, so hotkey_input_enabled is written in
> hotkey_inputdev_open() and hotkey_inputdev_close() without ever being
> read. With Clang and W=1 this triggers a -Wunused-but-set-global
> warning.
>
> Because the open and close callbacks only exist to toggle NVRAM hotkey
> polling, move hotkey_input_enabled, hotkey_inputdev_open(), and
> hotkey_inputdev_close() under CONFIG_THINKPAD_ACPI_HOTKEY_POLL and
> define the callbacks as NULL when polling is disabled.
>
> Fixes: 81cdaedb9719 ("platform/x86: thinkpad_acpi: fix deadlock in 
> hotkey input open/close")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: 
> https://lore.kernel.org/oe-kbuild-all/20261212214329.udUV9n8h-lkp@intel.com/
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---
>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 32 
> ++++++++++++++++-------------
>  1 file changed, 18 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c 
> b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index e51e00153efb..0af86a9e6018 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -1813,6 +1813,8 @@ struct tp_nvram_state {
>  /* kthread for the hotkey poller */
>  static struct task_struct *tpacpi_hotkey_task;
> 
> +static bool hotkey_input_enabled;
> +
>  /*
>   * Acquire spinlock to write poller control variables as an
>   * atomic block.
> @@ -1854,7 +1856,6 @@ static u32 hotkey_reserved_mask;	/* events better 
> left disabled */
>  static u32 hotkey_driver_mask;		/* events needed by the driver */
>  static u32 hotkey_user_mask;		/* events visible to userspace */
>  static u32 hotkey_acpi_mask;		/* events enabled in firmware */
> -static bool hotkey_input_enabled;
> 
>  static bool tpacpi_driver_event(const unsigned int hkey_event);
>  static void hotkey_poll_setup(const bool may_warn);
> @@ -2545,17 +2546,6 @@ static void hotkey_poll_set_freq(unsigned int freq)
>  	hotkey_poll_freq = freq;
>  }
> 
> -#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
> -
> -static void hotkey_poll_setup(const bool __unused)
> -{
> -}
> -
> -static void hotkey_poll_stop_sync(void)
> -{
> -}
> -#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
> -
>  static int hotkey_inputdev_open(struct input_dev *dev)
>  {
>  	guard(mutex)(&hotkey_mutex);
> @@ -2574,6 +2564,20 @@ static void hotkey_inputdev_close(struct input_dev *dev)
>  	hotkey_poll_setup(false);
>  }
> 
> +#else /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
> +
> +static void hotkey_poll_setup(const bool __unused)
> +{
> +}
> +
> +static void hotkey_poll_stop_sync(void)
> +{
> +}
> +
> +#define hotkey_inputdev_open	NULL
> +#define hotkey_inputdev_close	NULL
> +#endif /* CONFIG_THINKPAD_ACPI_HOTKEY_POLL */
> +
>  /* sysfs hotkey enable 
> ------------------------------------------------- */
>  static ssize_t hotkey_enable_show(struct device *dev,
>  			   struct device_attribute *attr,
> @@ -3544,8 +3548,8 @@ static int __init hotkey_init(struct 
> ibm_init_struct *iibm)
>  		return res;
>  	}
> 
> -	tpacpi_inputdev->open = &hotkey_inputdev_open;
> -	tpacpi_inputdev->close = &hotkey_inputdev_close;
> +	tpacpi_inputdev->open = hotkey_inputdev_open;
> +	tpacpi_inputdev->close = hotkey_inputdev_close;

Minor - but shouldn't this change be mentioned in the changelog. I think
its an extra fix/correction isn't it?

> 
>  	/* Enable TrackPoint doubletap event reporting by default. */
>  	tp_features.trackpoint_doubletap_enable = 1;
>
> ---
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983
> change-id: 20261212-thinkpad-acpi-hotkey-poll-fix-244738720468
>
> Thanks.
>
> -- 
> Dmitry

Changes all look good to me. Thanks
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
