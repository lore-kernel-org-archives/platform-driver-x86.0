Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830791;
	b=j6ho1vsx1WKFSSwwi3RSVnuEfh15lnQiSYjrY0CegqrDEJyXGn5FAEmUgi1RbRkooPjn
	 yQARRvEIX9+fbudk1TVQhj75RzDc6rFgfGovo3rQnR8rQ/3ah5KRBPe+3zL6IfM13Nanx
	 fVhDVlX6q+hvduI2iDF5xeZqqrAc+uqageJXJ9Ijteilpx7Z38gxQqtW34QBg2kfdjFOL
	 oogHaqLnm19Y5fnk3cfUhazGCS6OkdrRzGVwtCOZXRvxHdK6UsW8RoXFiJ1nrWA1JDleM
	 IOlMwe2Ab+C+OuHzTirSdGEqbrCRQPJytgKgRzVc6fpZvOvfUXAkgL8sG5NJ5AZdciQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830791;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ssWj4m9lgG1svHrRcuu1hD0ueeSGXKrWZlmhgHBGrDg=;
	b=3ZBMnhp+r1xDyDUR6miuJuLKjHLgaQc3Ur2NWnFYPybvlzBLtkIu03q9u13XsBorMCQt
	 GtOxyYA4bWAdOoNCaITApz3Q8IbbrweEWKAQdqfZuUdZKtPYKUt9104O0PRWlxi1sF9tt
	 zH/09p12tRo2RkRnSVVSrMQZF3WiERztPgOr8euXPRY0LGKvAHIFm7/p6vJeXpiJmAOUu
	 lKmX7bO2nA30MvGbNJReDBa8Jpp4tqAeMnekDE74a/73VKk79SQ01IY0tDvWX4gzu2rdW
	 W3f8l/dOAxEVqHvoVY0x+N+iHqrBtTdfeJkUUaha7bhgFb6MzNPoMJnBsXgg//jEGdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pU7lMM2n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012000.outbound.protection.outlook.com [40.93.195.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5CA606A32D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pU7lMM2n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZmbcXS6SxPdtS/lDr/9o5rCqb//p9pvZlV5EVLjh56aM0xSy19NmVQNj8tDCKvbBzFSBtQ1F79FeL28H8ksfRQBisn5k1ngakgFdhAhIEzjc+tjXMxqevV/HaQChgsTfO7BHvSIcb2UkcQn0T3yPrzBAzC/LsZ6xfBixXzYM1X8VM6U1OtVoadv9lDGEIEnzVoCioVKTMNA6xbYlDyPKRDNSoglY6XYz/uT2q8vkMBDHRPXZ/m5g16a9oh+LtMVF+XrALwtx3lV2U4GVq4dA3xhOuUnp3qXOopQBtd4rStXt9u+JHHvwLgBA1tMsHdVGGhM51KmantlfRkkuHCBsAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssWj4m9lgG1svHrRcuu1hD0ueeSGXKrWZlmhgHBGrDg=;
 b=XUYEDwV5GXNG7vdsH9MXrc01zFr/uoQl5YhbzilpW84QI9mcszlx/i8Ml3HfWKBrDWL5lqULM9tvoV7aV9hu5wcpZyDwUihHKZl4gSGuGJrr8LTzXN2n9OrzJgC6jCcfSvFGv5JbyaFWmbvReq86L8rtaIWDBt2wDEekDgSAtyf8R9f0l1gcH877dw4gEDyioXAmoo+k1OSr0xz3mZGmiI9cj+gv4TlIfReN1n1GBvtplK6jXy6UK8/Ck+PKBrrcdATcLzhciT0LH13kEBZK71vGsLLSY7pVyn6qJubeVHL8P3TRyNnuM86UOBeFPsiZtK/vjCG+XaSu2U5n1VBHTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssWj4m9lgG1svHrRcuu1hD0ueeSGXKrWZlmhgHBGrDg=;
 b=pU7lMM2nrKh7koUq3su24KlHNtl+xclrotvnhw+d94mEZp1hB8KpTlelRr1sI/yYLlak9UVteAVGmHI/dMXS2XmjYMgyz3c3pWiu2Qqmt9zMHmK+MqRhsEtzGbSpL77kNm54rsnztGB5OM7Aju8X9AfiWSEi/dlFJ3LCqmzEBZ69Ujw9C7WwJS2g9AzWhz9ugncMNX0kif8q6xI4ftrPLW8FXcUKD/21ILf8LKx3fQGCizR/OIORZEHfVGlUYt4DEToWy/ru/JqG7VC5ShRqSHvrxCLwBXfd6cyyOfHIw357PDNx2LZ4V0qE7rdW7OzU4pPz383dnczsLegy6IVspw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB443627.namprd12.prod.outlook.com
 (2603:10b6:610:36c::8) by SJ0PR12MB6685.namprd12.prod.outlook.com
 (2603:10b6:a03:478::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:39:46 +0000
Received: from CHBPR12MB443627.namprd12.prod.outlook.com
 ([fe80::c482:a5d4:5f51:18c1]) by CHBPR12MB443627.namprd12.prod.outlook.com
 ([fe80::c482:a5d4:5f51:18c1%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:39:46 +0000
Date: Wed, 9 Dec 2026 09:39:43 -0600
From: Daniel Dadap <ddadap@nvidia.com>
To: Thorsten Blum <blum@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v3] platform/x86: nvidia-wmi-ec-backlight: Bound
 brightness values
Message-ID: <axl2P5kbCtSlZVlB@ddadap-lakeline.nvidia.com>
References: <20261209131007.141395-2-blum@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209131007.141395-2-blum@kernel.org>
X-ClientProxiedBy: BY5PR20CA0025.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::23) To CHBPR12MB443627.namprd12.prod.outlook.com
 (2603:10b6:610:36c::8)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB443627:EE_|SJ0PR12MB6685:EE_
X-MS-Office365-Filtering-Correlation-Id: b76e4506-6f55-4f74-747e-08df560aa6f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|56012099006|260925022911599003|261028144727099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	WuxTNS4OqvO0CJTDdcjVSg0xX05IKV4fb3Gr6TSoejNzhPsxyMwzbFuIQk/vy80EqbkkL/TiklEaqEwltqXU9tAwlGdz5iD7BLa+3pEhh2DW7T2XmW5ko9EPKmOZkR5YYrP0T5135e6zqoaSyWy25u8IvHNsx6YQwk2JlRZ7Qe9JvBZzJzExgT8r0xJGmjriBhSKDY/xPQojNyWYd8HLBi1c/jjrNA9Mhr3fRe0qHAelJ0/uEfEkyjRaqRfO6pYwGc5WvuI6p8YLqOwZrjxj07lj7dYhe6mO5COiV+hpnJu4R1j4AZkZlJ7RsV5ADBl0WUXSVgCrjVAKPaz7oC5+p16thpgeNZ+05YwURb4CFj03pWy+8pSmcuIOKeXNZ7VmRTtRC70d1uEeUbnHaENzKjMjdHGdZIcjdZKWHDre1YXn9M/Q3CE5bB6gWjfaqhWk3PKGF771DF1MUQpZ0SPqFVSleGdydYMPv3E0d+7o3fs++pdmTDwl0RzDuu6WrYBpLifzp2tG4RGc6OOI4vqZ89+EgKOlPvq9QNrWOjnY1sAlmksa4g7ZYyyuPSaP6ZDmDXOGUNtRm/D2E6LjJlSOeEKZjQVoFqunfb0MhRrElBWpP2a6sYp3YMFMkYyU7uB36WiFfaFUt4Cfd/DGSJ9M1Dv22qcmLPTw9g5ba2IsKkw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB443627.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261028144727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KtVLia/i4H4VomqfBiGfHfYEruWrza5lgMjN3dPY1Zxh9k63VHOhVvvQ3WjB?=
 =?us-ascii?Q?XcYSQcdnV/96g+MSzcvaRYvTXh3QI7BJap9HBQl8tqYA4xmrUrT0HTbpTLgu?=
 =?us-ascii?Q?uQx+HO+fmdQmqFBEwKmosPewBHxVcgiM6a1/w5IxxcdCcju+18UNEzb4Z4qR?=
 =?us-ascii?Q?MCXOISze8ZCXVCxxQU3JSBjLMOUA1APfaOUZGx2ABQTcwe3dxHxOCv1TG9Mk?=
 =?us-ascii?Q?VAh2BgqORa6WtPn7+FKl3838KllHbJY9f0zBCtN5Pt4lo3Prg51Tg2qTK6eT?=
 =?us-ascii?Q?FTvfytAoN0j2kFmI7ndUvmmL2SduQzkXGoBd7kKO9b9NuCzZqeD3kcxzI/4s?=
 =?us-ascii?Q?unDi736vEuXv0KzHL0IRt3I5A2qYwElMEX7OHIx202tmHW2tRtbqawGN1yyk?=
 =?us-ascii?Q?30Ce8f7bbrg7k5b8JPQMiFU9rArEu6pegGK1Yd5JZsjIq/aLqEXzt1oJjiCy?=
 =?us-ascii?Q?U3ZyAgML2NK09mDdabKDO3P7yf1BqFng1vNBKDgMb0UYin0RUGx0BAZ//iD6?=
 =?us-ascii?Q?DjeTRh89VpMPxDG4N+lEQVSjBtNbnYHjPZ4dO7tCAk6BHzdilp3AWRa6Y62y?=
 =?us-ascii?Q?BIIZ0oasDLM5lVipxwt2li3vq3GGWszH8cR+mf+mivJospZ+LkbYgjOx6CkD?=
 =?us-ascii?Q?omcLN8hDaiutSRwXeaUN9r322lFTfFLu1lOJ8oAqyf76EXSdV228/LRKtk9I?=
 =?us-ascii?Q?VaZc3f+0qg8CEsIN5NBvNpq+tuzWn+mDJaDe/n1oLCwGPxvKJAhi2W8to4w2?=
 =?us-ascii?Q?vHSFzMx9fdnX2xDoTSQBdTt27rIs1o2IXwg75N6RDzF0qBtzzzqbZS/Tokmv?=
 =?us-ascii?Q?6kOcynwjVUxoI1XTeI9cdAQCJEveMlJZ0JlaP28FOqAuS9StLU5lXtP1jlTn?=
 =?us-ascii?Q?BG0TwGRWyqstKChiziDNXeNGdi3LzYgOTGWzd8pCe8FyvnvYY9RrpySJNsD6?=
 =?us-ascii?Q?DFnjkyUqRuML9VlwDMxxkyloB1lm0I72wkO4T1BeA8HW/YvARBOBGPujzIAP?=
 =?us-ascii?Q?B5CAiy//T0fM3Ui2MqYWyoNeMlQN7HYprLcYwQlyNc5zRktvNAXukF9sO8Ns?=
 =?us-ascii?Q?JoZ8Rw6BqpnSvotSwuLlYhJ6DGUbBgVvKWsGy5y+0jIC2dthqQkkqws3i6w0?=
 =?us-ascii?Q?GUobSmtQVcvuxSoCAA7m/e9Ga3uyd8vUUs5DF2kpPqna/F/VJBxkGKvZk12g?=
 =?us-ascii?Q?6RfnmsMWFxVBbkr5lf5c74bTIQ4mwCVIsyDN92T1Qo2GvZ/374rP6cwgsE7z?=
 =?us-ascii?Q?KzRk7wif5QIBdb9CJi+ekYXq/i0acjwxNRZwyMoVzUiJSZbkAInJ3a3RUEpt?=
 =?us-ascii?Q?frngB70t6V3IaaAi9WEnAvSD9r8MmWSx9iBw0eUJICochPyRFeOU4WiTU+vW?=
 =?us-ascii?Q?vyH8fNz3iwoL6KFowuZZO3y+BZMi8TeHJA5dCjP++lxEbOmCdTtFzfD00CwR?=
 =?us-ascii?Q?390SfUsuUjYQXPF9biEA6Sxu5j/eziGgStbkKjo9tLjdJuS1gbpM1D5sAx0R?=
 =?us-ascii?Q?VcPW9mmGBnokqBkaVyxog7762RH5WC1uKYGIvMI8Uwe2F6DxPfxsVuqwElL8?=
 =?us-ascii?Q?HSxaggy7a+cQ9+7bENcqEkfSlGfkSa/BUwKQNKN7A+Qg5sG+ixzpVa/uHt8D?=
 =?us-ascii?Q?BNA234Emd6xupSiSJVvfjBPywIpole4ZM6jYUqbZoiWKp1lyxtsOYqBUtHgb?=
 =?us-ascii?Q?FqE4C+uIEjMoWzKiG8mkK+PfAPM7XsYYjLmZngBaA1jROISvZAMIKbxbOKHZ?=
 =?us-ascii?Q?U63U8N7BNQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b76e4506-6f55-4f74-747e-08df560aa6f3
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB443627.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:39:46.1493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jZX3iOuw9lvCopZxFcbcmgabx0RUeQPUqHS+7cvLkctgoyVEuMWgzSJhfDJz56gIfgwYJVddcFjPhUvfEcAMkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6685

Thanks, Thorsten. This remains:

Reviewed-by: Daniel Dadap <ddadap@nvidia.com>

On Wed, Dec 09, 2026 at 02:10:07PM +0100, Thorsten Blum wrote:
> The driver reads maximum and current brightness as u32, but the
> backlight API uses int values and reserves negative values for errors.
> Validate the values in wmi_brightness_notify() before converting them to
> int and return -ERANGE if they exceed INT_MAX.
> 
> Use a common read_brightness() helper to read the current brightness
> during probe and via the .get_brightness callback. If the brightness
> level fits in an int but exceeds the reported maximum, warn once and
> clamp it to the maximum.
> 
> Fixes: ad62cd93198b ("platform/x86: Add driver for ACPI WMAA EC-based backlight control")
> Reviewed-by: Daniel Dadap <ddadap@nvidia.com>
> Signed-off-by: Thorsten Blum <blum@kernel.org>
> ---
> Changes in v3:
> - Rename the helper to read_brightness() (Daniel)
> - Use a separate brightness variable in probe for clarity (Daniel)
> - v2: https://lore.kernel.org/r/20261206142832.184620-3-blum@kernel.org/
> 
> Changes in v2:
> - Validate brightness in wmi_brightness_notify() and return -ERANGE for
>   values above INT_MAX instead of clamping them (Daniel)
> - Add a read_brightness() helper used by get_brightness() and probe()
>   that warns when clamping to max_brightness (Daniel)
> - v1: https://lore.kernel.org/r/20261203110051.2078319-2-blum@kernel.org/
> 
>  .../platform/x86/nvidia-wmi-ec-backlight.c    | 39 +++++++++++++------
>  1 file changed, 28 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
> index b4eebfb96fe5..6748396579fb 100644
> --- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
> +++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
> @@ -5,6 +5,7 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/backlight.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
>  #include <linux/types.h>
> @@ -28,7 +29,8 @@ MODULE_PARM_DESC(force, "Force loading (disable acpi_backlight=xxx checks");
>   *
>   * Returns 0 on success, or a negative error number on failure.
>   */
> -static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_method id, enum wmi_brightness_mode mode, u32 *val)
> +static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_method id,
> +				 enum wmi_brightness_mode mode, int *val)
>  {
>  	struct wmi_brightness_args args = {
>  		.mode = mode,
> @@ -53,8 +55,11 @@ static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_metho
>  		return -EIO;
>  	}
>  
> -	if (mode != WMI_BRIGHTNESS_MODE_SET)
> +	if (mode != WMI_BRIGHTNESS_MODE_SET) {
> +		if (args.ret > INT_MAX)
> +			return -ERANGE;
>  		*val = args.ret;
> +	}
>  
>  	return 0;
>  }
> @@ -68,20 +73,31 @@ static int nvidia_wmi_ec_backlight_update_status(struct backlight_device *bd)
>  			             &bd->props.brightness);
>  }
>  
> -static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
> +static int read_brightness(struct wmi_device *wdev, int max_brightness)
>  {
> -	struct wmi_device *wdev = bl_get_data(bd);
> -	u32 level;
> +	int level;
>  	int ret;
>  
>  	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
>  	                            WMI_BRIGHTNESS_MODE_GET, &level);
> -	if (ret < 0)
> +	if (ret)
>  		return ret;
>  
> +	if (level > max_brightness) {
> +		dev_warn_once(&wdev->dev, "Clamping brightness %d to %d\n", level, max_brightness);
> +		return max_brightness;
> +	}
> +
>  	return level;
>  }
>  
> +static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
> +{
> +	struct wmi_device *wdev = bl_get_data(bd);
> +
> +	return read_brightness(wdev, bd->props.max_brightness);
> +}
> +
>  static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
>  	.update_status = nvidia_wmi_ec_backlight_update_status,
>  	.get_brightness = nvidia_wmi_ec_backlight_get_brightness,
> @@ -91,7 +107,7 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
>  {
>  	struct backlight_properties props = {};
>  	struct backlight_device *bdev;
> -	int ret;
> +	int brightness, ret;
>  
>  	/* drivers/acpi/video_detect.c also checks that SOURCE == EC */
>  	if (!force && acpi_video_get_backlight_type() != acpi_backlight_nvidia_wmi_ec)
> @@ -109,10 +125,11 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
>  	if (ret)
>  		return ret;
>  
> -	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
> -	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);
> -	if (ret)
> -		return ret;
> +	brightness = read_brightness(wdev, props.max_brightness);
> +	if (brightness < 0)
> +		return brightness;
> +
> +	props.brightness = brightness;
>  
>  	bdev = devm_backlight_device_register(&wdev->dev,
>  	                                      "nvidia_wmi_ec_backlight",
