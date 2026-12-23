Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.84.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035606;
	b=yDmmZQIbg6YHdVts13/+BNhpBEf82TwCrHKpz9dBIK7n65m8YFfyA5WiwKus/qGo5jbV
	 2/EcRafSylOHITs4aKMEMc8Oi3p9VG9wa3odXIi/9hzTcCouS5yrirXKlPFMTKtDgRVD7
	 OXYLeQtJMmwwSrrwQSeOPE7cQNO3C/oIAuLI9M0Md63qoQHUqEzzc0DL/4tI0pzW9J7sM
	 5c6FqPKrqeZIPWcR9HCGOgiTyvE6Gkv4ABAguS3QtwiqIAIx8MKKCTNan78gFbUwqVL/5
	 JFmHRKofB3yysm2zTrTeWkSb501nv5arUM2EXsNPmx5pQyUFWhD9evo8NT50WEwmtMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035606;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U0EbylKpE35FQ/XSis5kWX0jvG/hwKN4LKMFDR4FbHk=;
	b=dUc4a+4JkI31aNLTl8KqVR4DWquqnYfc1JX4T+1RbuN/c1VLnf+SFCcugcsjb6j90CQi
	 Nv7lJC3a88YPV78intGrSOVvnBSeJs6phTtD0PjOiutybRF3WnjzgdUp9twJDzxK0Bk53
	 861z7n8QX+6uSrxiWE7laqK0kqrsiVbq4uw5uixIKf/Gbe/GSrGyRCjgwWjDMTzjgl8ti
	 7wkc0aqzzCirjVbmdLAASlDUw+/xxzLN4sJB1IvJ76cCH+TqMYwI1Y+lqwMDFcaIz9t7a
	 LCxaY+P9icUVRmp3dmCfQi/y9kQh/OCQjl2gBD1uFUxVJ25Py79Z1wdL5gLp+6TJWLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxedocomputers.com;
	spf=pass smtp.mailfrom=tuxedocomputers.com;
	dkim=pass header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=OK8Put7+;
	arc=none smtp.remote-ip=157.90.84.7
Received: from mail.tuxedocomputers.com (mail.tuxedocomputers.com [157.90.84.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D93606A31A
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 14:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxedocomputers.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxedocomputers.com header.i=@tuxedocomputers.com header.a=rsa-sha256 header.s=default header.b=OK8Put7+
Received: from [10.10.11.130] (business-024-134-105-141.24.134.pools.vodafone-ip.de [24.134.105.141])
	(Authenticated sender: a.erhardt@tuxedocomputers.com)
	by mail.tuxedocomputers.com (Postfix) with ESMTPSA id B547D2FC004D;
	Wed, 23 Dec 2026 15:19:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tuxedocomputers.com;
	s=default; t=1798035596;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U0EbylKpE35FQ/XSis5kWX0jvG/hwKN4LKMFDR4FbHk=;
	b=OK8Put7+td+dfxADLaFtTGvZvqz3G4w4UGe8SCTLAmwtXd1FBInKSFhs/9uzz9iRahNDIo
	4wrulAvzoTeXWjtNRNfvAOs+RKiXmvJuyopVCyf2GjBHzsEMTNXF/Ipo+MwMgLPON3SK37
	/se8fR68Z5W0YUq96Wm7CmgRpX/27mg=
Authentication-Results: mail.tuxedocomputers.com;
	auth=pass smtp.auth=a.erhardt@tuxedocomputers.com smtp.mailfrom=aer@tuxedocomputers.com
Message-ID: <d1815e54-0fc6-4d3a-b038-369391598f72@tuxedocomputers.com>
Date: Wed, 23 Dec 2026 15:19:56 +0100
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
Subject: Re: [PATCH] platform/x86/tuxedo: Fix out-of-bounds reads in report
 handler
To: Werner Sembach <wse@tuxedocomputers.com>, Hans de Goede
 <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, sashiko-bot <sashiko-bot@kernel.org>
References: <20261222-nb04-fix-uninit-v1-1-3030a787e6d9@tuxedocomputers.com>
Content-Language: en-US
From: Aaron Erhardt <aer@tuxedocomputers.com>
In-Reply-To: <20261222-nb04-fix-uninit-v1-1-3030a787e6d9@tuxedocomputers.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 22.12.26 um 12:55 schrieb Aaron Erhardt:
> So far, handle_lamp_multi_update_report() does not check whether the
> lamp_count of a report is within the bounds of the underlying data
> structure. A malicious HID report using a large lamp_count can cause
> array index accesses on rep->lamp_id and rep->update_channels to extend
> past the allocated HID report buffer.
> 
> On top of that, the lamp_id field isn't sanitized correctly and can
> reach values up to and including the array size, but is used to index
> that array later.
> 
> Fix both issues by sanitizing the report data.

Sorry for the noise, please ignore this. I meant to send another patch.
This is the same as 
https://lore.kernel.org/all/20261221-sashiko_nb04_fix-v1-1-c769bf09f2dd@tuxedocomputers.com/

> 
> Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-33fd77ce-d33e-4a6c-a605-6eabd8c4deb5
> Fixes: cfd84b3f419b ("platform/x86/tuxedo: Add virtual LampArray for TUXEDO NB04 devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
> ---
>  drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
> index 5c56c6b1a85e..3d1b20c97613 100644
> --- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
> +++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
> @@ -615,8 +615,13 @@ static int handle_lamp_multi_update_report(struct hid_device *hdev,
>  	int ret;
>  
>  	// Catch bad reports and fail silently according to "HID Usage Tables v1.7"
> +	if (rep->lamp_count > LAMP_MULTI_UPDATE_REPORT_LAMP_COUNT_MAX) {
> +		hid_dbg(hdev, "Out of bounds lamp_count in lamp_multi_update_report. Skipping whole report!\n");
> +		return sizeof(*rep);
> +	}
> +
>  	for (unsigned int i = 0; i < rep->lamp_count; ++i) {
> -		if (rep->lamp_id[i] > driver_data->lamp_count) {
> +		if (rep->lamp_id[i] >= driver_data->lamp_count) {
>  			hid_dbg(hdev, "Out of bounds lamp_id in lamp_multi_update_report. Skipping whole report!\n");
>  			return sizeof(*rep);
>  		}
> 
> ---
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
> change-id: 20261222-nb04-fix-uninit-e59ddeacd822
> 
> Best regards,
> --  
> Aaron Erhardt <aer@tuxedocomputers.com>
> 

