Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238047;
	b=Ux23mpEdgHjOsZJZSi5/XOFEczHfjx6lQn4VOXzM56yGsrq1cPIRrZ1V58q/lgpx24NF
	 IIQW0qCzYkACYQjllsUJ2/Kx9FPvQbUFqqIQgf9KQ9K21q3DhSMxJFBhZHSizAxMCdmu8
	 7ftmiPkhUPWsuw0DkUYbduOO/u5o21+12/Xng35/8O7oPwlLP/GLI8x9JVIEpqZo1vQvF
	 aXDI11qfb1vpIkMg7bC9G2CvPYXB6trm76NOYuO0rZs/CuNXMCSER4XEMmlHFQt42bUQO
	 V4LjqGT9dN6wUEhJaZIly8utuayqx4ltzx4ZP6jPd9i9SO/sR11F3My/wDb7pOphVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=J7HtBlt8MZ/e7mlnW9uc0NYfQr1mBdcUVDiukpixlO8=;
	b=pJdpoE7Jjug1c2KQ9fqH0gXkxbxdzoychi37z3wAOleosC87FHSHQJSNILy21+nraVQi
	 /+54KUMewUySad3JsyzqkGR9cI7TREEYD1ZBT9CZcaRr+N9aXpo4oP2GH1zhQY3Att40A
	 XVVNtKC6U3SFcK9nclryZbnbI5KdQVoLfbhYkN/sVOLNU3CJl8IrpF+O96JRYsKYK7Wju
	 N4Y8GHzNdmr4+W+G5Bl2NC8/7gTx2z9WrmcNESV34nCBwZnoEQx3Xehq5nLt161UK9dmH
	 dxkRFi1pSwmJQaT7SjoiilOuBpjmmtRwPVvi7UZEhFauRl2YDGGyRr+Ji29fqxdFEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOOTtd80;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A00606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 08:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iOOTtd80
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797238047; x=1828774047;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=J7HtBlt8MZ/e7mlnW9uc0NYfQr1mBdcUVDiukpixlO8=;
  b=iOOTtd80ei9lqpDQNMy35POe8v3rjdBGIK6tAuWKt+SBJ8U3H4QUzmIo
   diWYXkmLclEeap824Hc3Mkgnq21AJVCYOmHZMoUzIBiU1Sk0i8a5GxGen
   MbL51wPOF+2PsiiGnMOimngVSr1XlQoioX9RWWsUDInZg/a1pVp9KPZpj
   VnBvqAXJJ1VxCrEyMopu37hNbi+e90aT4xoj6rWKGIiIrEvUObtCX+H0s
   nSqrUOA5E09Zl8Y+3SAtYD+hYO5t00Tsl1Mx7rGNH2GsMAvAKGuocbbqQ
   yCqlQGCk+++NebUnKGZHxrVZyJl/nUMqs8vHPx/9wsTXfEcEa9X6xEwKy
   g==;
X-CSE-ConnectionGUID: MKT9ztTNSrSR90iPtvCJhA==
X-CSE-MsgGUID: oBOaYZHeSnmPiUJoisgSEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6265347"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6265347"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:47:26 -0800
X-CSE-ConnectionGUID: Dqp+xcnUSZemYfGVlOL06g==
X-CSE-MsgGUID: mzj65cIgT8KDYcrlQpFXeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16765411"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 00:47:25 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 10:47:21 +0200 (EET)
To: Jelle van der Waa <jelle@vdwaa.nl>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH 2/2] platform/x86: acer-wmi-battery: Enable health mode
 on more models
In-Reply-To: <20261212200859.1240297-2-jelle@vdwaa.nl>
Message-ID: <21ceb37f-1f07-6dff-1890-343c7c6c35eb@linux.intel.com>
References: <20261212200859.1240297-1-jelle@vdwaa.nl> <20261212200859.1240297-2-jelle@vdwaa.nl>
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

> The health mode allowlist was based on the list of working models in the
> out-of-tree driver's MODELS.md [1], while its GitHub issue tracker [2]
> has many more reports of charge limits working on other models.
> 
> Add the models for which at least two separate issue reports exist. The
> product names were checked against the DMI data collected by the Linux
> Hardware Project [3].
> 
> [1] https://github.com/frederik-h/acer-wmi-battery/blob/main/MODELS.md
> [2] https://github.com/frederik-h/acer-wmi-battery/issues/
> [3] https://github.com/linuxhw/DMI
> 
> Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
> ---
>  drivers/platform/x86/acer-wmi-battery.c | 60 +++++++++++++++++++++++++
>  1 file changed, 60 insertions(+)
> 
> diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
> index cced9fd95e59..a1c8841731d9 100644
> --- a/drivers/platform/x86/acer-wmi-battery.c
> +++ b/drivers/platform/x86/acer-wmi-battery.c
> @@ -315,6 +315,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-510P"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-23"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> @@ -327,6 +333,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-44P"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-58"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> @@ -339,18 +351,42 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A315-59"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A515-45"),
> +		},
> +	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A515-47"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A715-42G"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Aspire A715-51G"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN515-44"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> @@ -369,6 +405,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro AN517-54"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PH315-53"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> @@ -393,12 +435,30 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFE16-44"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG14-71"),
> +		},
> +	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG14-73"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFG16-72"),
>  		},
>  	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Swift SFX14-41G"),
> +		},
> +	},
>  	{
>  		.matches = {
>  			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
> 

Please check what sashiko has to say about DMI_MATCH().

-- 
 i.

