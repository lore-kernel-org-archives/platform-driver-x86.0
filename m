Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375097;
	b=hb4cDMS3YceuBhb4I6YsGMdAc2ZJ+ZThGpQkj/qCsN5gcYIJv3fPF/cr6//is4eLuYwI
	 dmixL54m0yKau0NjOTrs3e/T8rZ9LVBCGdZriBOoVyFWx3VrGCxOhBvkzHzH9aEOzsPEK
	 AiAXyt96CQsEMsTQxDJzgWPd8VQO4BxVsoMhdvlx8jZ5aD0JIw7SG94wMWxixhZ9RQMyC
	 cNYSn5BFnSjYM7KcXBxTK1dVFQJ6u0FyoawODH//KIdnzaw6w/YNOkccFtUCwE9TCJAQR
	 GaztwI1VZd1cWRvcQZ8KAQCswlhw35y58cyaSTBsWWKnn+SkrKcUWwLOZpBsVL3xOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LYD7iSC4RL1ldNHiu/drHeXIYjg8ThI1+iHDUsD+qcw=;
	b=ytRaxUQ5k/X9xFofC3xv0oZqSuTi8gMYy4fvMEriam0wfPQT0AfrGcJhGjN3myfSQOdg
	 +1NohigYQ/6haXADIqlUgfhkzEs3+HVPIJ7mxKD7YhFS6HrJCSPpQJlNTQviUlXzTzd0h
	 IOkDQeVNga/FrCbq9CgaLcrFNmw3+cg2PkIOMYYKrRuCoRgm/t0DMUE+KXhKQukKjItLT
	 wP+IPwERXeD/imJaVqcxfrJFndPzNILjPEqF8hNANrySjX+OrwJizTUciRC78MZL14MmY
	 GgGE0/DkkagT/HYn0friuaF8BmP+HFGV4nuXccrCeKEEiJD2CK6RJ6rTR+zAElwAG7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=VoYoSwtH;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D7A606A332
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 09:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D7A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=VoYoSwtH
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 067EE24010B
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 10:04:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796375094;
	bh=LYD7iSC4RL1ldNHiu/drHeXIYjg8ThI1+iHDUsD+qcw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=VoYoSwtHpC9HqRTCFnsS51KLc4VC3bjxQ+QzOXmibgGqPEC+zI5hnv45X6yTaq5fl
	 BJJyNoWywsLv0e85qJNyDxogRbxaSu9KHiILn2+KM7VLnXPAcEscryzulFhq+C0SED
	 6YJrrINfqTD7wfS3RF9ouJsOaAVQU/Q6XJvTZYbpRM6j74Do/zDpSkxrHml9E+TEPt
	 82aQ/LqdLG80xO3chhWR38in3evr4odA8YbptFrr1FdMHcLGDCh0V9UyNNjo53L/Mz
	 vlFnx/ca8s+z2OWr+R4mSidaYAkPrsWDUrc9oO7GFhI4merpikQQjL4U358McomXQ0
	 FfZRbCvcCwYwg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgltr1XCKz9rxF;
	Fri,  4 Dec 2026 10:04:51 +0100 (CET)
Message-ID: <4b34d15f-d871-4b16-98b2-ef74228293e8@posteo.de>
Date: Fri, 04 Dec 2026 09:04:53 +0000
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] platform/x86: thinkpad_acpi: Fix missing input event for
 TrackPoint double-tap
To: ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 hmh@hmh.eng.br, vishnuocv@gmail.com, platform-driver-x86@vger.kernel.org,
 ibm-acpi-devel@lists.sourceforge.net, inbox@maxbrandtner.com
References: <20261203204725.14769-1-moritz-froehlich@posteo.de>
Content-Language: en-US
From: Moritz <moritz-froehlich@posteo.de>
In-Reply-To: <20261203204725.14769-1-moritz-froehlich@posteo.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

I think the Sashiko.dev review is correct, that the wording "which is 
suppressed" in the first paragraph was inaccurate, as the ACPI netlink 
event is actually emitted when double-tap is enabled.

I can send a v2 patch with corrected commit message wording if desired.

Best regards,

Moritz

On 12/3/26 9:47 PM, Moritz Fröhlich wrote:
> A previous commit dropped the tpacpi_input_send_key() call. Now,
> with double-tap enabled (the default), no KEY_PROG4 is reported. The
> event is only emitted as an ACPI netlink event, which is suppressed.
>
> Call tpacpi_input_send_key() again when double-tap is enabled. This
> also stops the netlink event. When double-tap is disabled, the event
> is still dropped.
>
> Tested on a ThinkPad E14 Gen 8
>
> Fixes: 6227cc32fa01 ("platform/x86: thinkpad_acpi: Add sysfs control for TrackPoint double-tap")
> Signed-off-by: Moritz Fröhlich <moritz-froehlich@posteo.de>
> ---
>   drivers/platform/x86/lenovo/thinkpad_acpi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..923031ff1cfc 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -3913,7 +3913,9 @@ static bool hotkey_notify_8xxx(const u32 hkey, bool *send_acpi_ev)
>   	switch (hkey) {
>   	case TP_HKEY_EV_TRACK_DOUBLETAP:
>   		/* Only send event if doubletap is enabled */
> -		if (!tp_features.trackpoint_doubletap_enable)
> +		if (tp_features.trackpoint_doubletap_enable)
> +			tpacpi_input_send_key(hkey, send_acpi_ev);
> +		else
>   			*send_acpi_ev = false;
>   		return true;
>   	default:
