Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238179;
	b=SrqPnpRJmF4g6ioY7zpXuWHEYvP3wOifU3gm5YFMoYDP99gd2PES0Hk2h2wiyrbH0snk
	 ARlw4TGVaE6K0QNbJbm0Ubnv7h08zoh5Ma3tcF2Hz3xD9tUG7gItJ0wiRfcYycbi+Kc1a
	 E/a/YtnSoiGC26M1ZtnMzE5HEscqDaWOeVahAiiglTNO+XPQhD/NMG3OS7iMvdv1SYFHk
	 kVGAz/aLtsahUUM0ARf48D4Y+mq8NsBmAObVd3kBdRmadZOAYxmBIIbO4vH+VD0HPeSFg
	 H6EaNqQMmWOQk/C5HzR6J0bxSdi71ZCZg21yiRTR8uO7Dk2/2Y/aT5l6HODFrZk3LGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238179;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=NMGOFxq20hbLxGJrK8MS8fAqqOLLEc9YkSXw6MUPmPA=;
	b=HR87eQ5Qm1Obzf6ykLbmlJkwOQuVC0pCHRgtC4mD5VtzBbgB7DM8q20g+P68rhZZEKbl
	 O1xOkppOQYRXPeNBsWt9WDFJlH+atgUgEj+4nVW92KgBn4ULBhnwK90uTEaUIsDpxnpGW
	 xBYw6ftp8mjIA1t3lGvUulWcwCFpLeyVRW9B4DAe+ZWVeLsQ8F42EZzxPCkj83fGheBIZ
	 Rkbio63CYVI0dQzitQVZ5vDDuvqW1HoDC6Ar47gyWXs/9uA+C7Vcf6HvcI05S1QNX/vbP
	 W0XjmSd51oSZJxVc316Ib8CySDJ4zkkufcg17+52zRS6UxMPtIaTeOwSJ/r41ay+MOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4ExpGEu;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B924606A336
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B924606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k4ExpGEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797238179; x=1828774179;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=NMGOFxq20hbLxGJrK8MS8fAqqOLLEc9YkSXw6MUPmPA=;
  b=k4ExpGEu0vzVjgD+rzCEIBw+/4cqR9Fx0r/EHrdELAiytnQ2ZGLcY5BD
   XGVRpDKU6pb16yeG9hW03LAQlS30EjCu46vS1A2cQ7w56/gT52FtJ5UyR
   TcC8guNXNnqM4GQhEixlRt1vUtpYXjml5cdqveto7n4234XGo+PxHx2VK
   GMMFdylgACSH2F19a3RqEOZ0AI1pSJAytg2n3E9o3D9jDMQa0uYKD++1T
   itXE/sIqiWoOSJpfGtZBVmBH3Cq/mydmQL66nulGtOGAsJDAUd1mZpUyu
   UEZ3HlL9B15LESZSx0bLCPo09WT75dxlSn4TMu+WagcAA4nBb0nMNkpVH
   w==;
X-CSE-ConnectionGUID: F8GJjcZyTd6OlCgPtGUlcw==
X-CSE-MsgGUID: MHk/9v6VSF2/ry1hs1og8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6129554"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6129554"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:49:35 -0800
X-CSE-ConnectionGUID: B3K+6/qwQQ2CxpzQ0nd7rg==
X-CSE-MsgGUID: faZ6mC0bSXiqraJCoq5Wvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16491200"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:49:33 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 10:49:29 +0200 (EET)
To: Jelle van der Waa <jelle@vdwaa.nl>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 1/2] platform/x86: acer-wmi-battery: Remove duplicate
 DMI entries
In-Reply-To: <20261212200859.1240297-1-jelle@vdwaa.nl>
Message-ID: <d9dbac45-1098-b612-28da-cbcae4155666@linux.intel.com>
References: <20261212200859.1240297-1-jelle@vdwaa.nl>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 12 Dec 2026, Jelle van der Waa wrote:

> The "Aspire A315-59" and "Nitro AN517-54" entries were accidentally
> added twice.
> 
> Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
> ---
>  drivers/platform/x86/acer-wmi-battery.c | 12 ------------
>  1 file changed, 12 deletions(-)
> 
> diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
> index 431f1bdc669e..cced9fd95e59 100644
> --- a/drivers/platform/x86/acer-wmi-battery.c
> +++ b/drivers/platform/x86/acer-wmi-battery.c
> @@ -339,12 +339,6 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
>  		},
>  	},
> -	{
> -		.matches = {
> -			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> -			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
> -		},
> -	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> @@ -375,12 +369,6 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
>  		},
>  	},
> -	{
> -		.matches = {
> -			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> -			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
> -		},
> -	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> 

Hi,

I've taken this patch 1 but not the other (as it seems to need a bit more 
work) into the review-ilpo-next branch (I'll eventually push local queue 
into the public repo).

-- 
 i.

