Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688974;
	b=yY+2iCMK9AK9sGKm0bSPipQI3C//oph/7JP+I8CxfgLRzvrlBowMKD5kuRbybl9129Dk
	 DRDoh20fAO8NDpNu49N+8qTPxgGjSgMWOo7Fjn3fCZmpOGVQKRp6JAPq2Ga+zruQzQ3Ol
	 p7VTr5wJzLW/jgFqfVOvqOTY4sygtXYMO/K9AOreCSGAyzKuW+zqF+k6kmTPDUVTUH18f
	 7CayUlH4sz4ih1UO1HnXurpyyOK2nBBDKGTp/yqG/JsjTA3N5m8yw81dMnGKzcKivyU8h
	 tHTRnqdjDe7IZWVxnji6+CQ/kPvoi7hyVpoOtPA1ZwEZLJTBAxcZnmtHzLifZ+08KiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688974;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4TCHAZ3+fKmDEO4AwDAR9Rn0Ysh9dzDBaPJVBLcashM=;
	b=tFjt77ArnVVXfj+Db7OuAJIYjGZKlTiRP84UmN3sPsK2TsnjhsCiMUrcRCvOw7RNFTWz
	 g7CkPbszUwrrW9aO1MKpZYgQhTg1TftV6DG+jdIrIBlY3kYdH8XFvb/bsMw0gi6z3hKcO
	 G5r6d+6c1PA2B/BUnZYVt7VOFv4mT19a0KW5HJ3ynC23+hT1qzNNNwCTPk4wdF4lqNd7F
	 UnKKdeMbL5IdK+mI2m3VCJD+naUFbiMDo9uiiMYXKReGB75CNzYJxSDqX8BtF1IMk0tZb
	 V+cskqhZG9m7vsT2mGdhYYNGHmZ4mCcTd1e2cJYYBZ6IvNXrxE8Lq58bfjZn+ViParA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DcR8VN7r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.48
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011048.outbound.protection.outlook.com [52.101.57.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F461606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F461606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DcR8VN7r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzAsn6CNlkfmFENM4UF/mwPfI0gIEAnVnNrb3P5sXDd7jwJXGV43907UZwNmojK3s3a43z4Kcw16/iNn7NCdtJfbABQx/CHEXbK8wpOisaKreyy/fEzdY2bwqwzyidSsw8ADWZaCBtF+8BuXu//pj8ArXOceBtNsRGNZqsnmx3MPBeulW9Za15JbiQUoOdxSo4yubg8+fkVDnar8SFSkBVfqPxJpMpE4zVQLPkPcVICQFnWJONErVgnQEIHsupXwARt9/zyBAAp+mJ1LzLZxJ4MYcRFVj2pTAPXuc5bKOf/8kbCV/U91I0esfflnNcpMJnVwUIIhPDc0b2SgOG5PFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4TCHAZ3+fKmDEO4AwDAR9Rn0Ysh9dzDBaPJVBLcashM=;
 b=N/qESLSzn2e2UYIuYa0Q+D+rX3TptK85u5oe6WjZv52VUo0ESUgadlvmGuG0fEGQtypYqOxr8yTy8tmyGGqffQnDMf0s/qTlgs5THqaBV/5erKAqhSNlntAp3mPaazKNn+kIhoympYeuMYMl+p4Sh+XNVv+wOWRaV31KNxTeVSklPTRmo8ONM3/2dCWlmFx/IwRGKQp3IiNB9ZpckHqqrccSVJsgWM+x+vHK/oICc7Hm/LYGf/gxiDkRGAYA4oq1HdYX5zqQHU5o7xzVxmOjzYI3uebOOitIY7BDJN0QJe957doSJtwLHgz7jFgRiapskIpxOL3To6UdXd8O87wGfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4TCHAZ3+fKmDEO4AwDAR9Rn0Ysh9dzDBaPJVBLcashM=;
 b=DcR8VN7rt1G+MOmg3tIC2aWNLL4APT9CQL3j91kK4YBXWmvc6eDPc5eV5byJyCsGSGEhMndWu3BNYmLU7sTXMppGETCPHBYd3Tp2vWb19lwSdkjQd4DbLlHK+q373odX6gEYbDmQZvRGBCUMDogQMzSfOsZVL900+aE6fYGbuBnzD23VtgFlorqCiPTbyKdJyeWjvaqR4SDmBkjKCTzaLPkdF7EWaVBjR9N9f03DmnNoitAYKQZnY2NAz1TboEXfo8v8WP3ATiaf4WOa5tsKdpNa6wolQIVjL48kgCzUCuk262K7x1ZyHFkFOO6d4KT4HCYc84kigtdskB/22p6GgQ==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by MN0PR12MB6079.namprd12.prod.outlook.com (2603:10b6:208:3c9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:16:09 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:16:08 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: Thorsten Blum <blum@kernel.org>, Hans de Goede <hansg@kernel.org>,
	=?iso-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?iso-8859-1?Q?Thomas_Wei=DFschuh?= <linux@weissschuh.net>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH v2] platform/x86: nvidia-wmi-ec-backlight: Bound
 brightness values
Thread-Topic: [PATCH v2] platform/x86: nvidia-wmi-ec-backlight: Bound
 brightness values
Thread-Index: AQHdhY4pNmL4WvP+gkCxibwTvj/ZlrdSR1MK
Date: Tue, 8 Dec 2026 00:16:08 +0000
Message-ID:
 <DSVPR12MB664020C0C5B33B1535ABBACE77BC562@DSVPR12MB664020.namprd12.prod.outlook.com>
References: <20261206142832.184620-3-blum@kernel.org>
In-Reply-To: <20261206142832.184620-3-blum@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|MN0PR12MB6079:EE_
x-ms-office365-filtering-correlation-id: 4c215498-871d-4cda-22b6-08df54c0752b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 qJirhEdr048LpAaDewZ0wVjEqxQKfXq/dqLQdydXx1N3QcEy0pbB1/vpjxgy7mdiMRAvjD4+Yj1a93vCWSkAvimZ7x/xuB7rfhFng4viBk7zwCuLuKcxRfBrXzNF98xW89nQDHbWmMZ2m8Duez5ldV/6Ry602dnojJ4uI3A8eRTdRr0leX3QURzLE43IMiuEMfVz5XQyQVrJUDxLRHwvv1vBd6sogKuYjJkIebnOt6+85lvLRd+F4YI1EtOP0C1aOVkXuSAnfovbTEhgYiHF8BI/AIIPeFxJwD3RKwGkLF8NNG2npzilWPoO21fjEIVygOCD6kMeJ9AsTWqzhzJ3/DzP5nNoDwzmk4KWLnltFlCEN/Qs3Xyxn42xdQWEPSok4cmXKedjVeSKd22IFd631OeoatR2V9WrWtz0Ogxm1qCfB9XTk+pMt3wEe5ATqddw2FLAkm4MLNd4CMGw0HJ7UnQX9wgWrTXkGzEZTFkbBMBGLnohoFqiyYV5cEvKup3KWvTEChtz14AJXb3keMbVd62MPsFTXHLXZhNRme8Wqlmiamx7LE0FSy+JTLlli76v5oRaFFf99NIoBOFaRdCz+A9N6YhhRvaRn2GHOtTwnKQ6kMbjy/P28BhQqI0jk5X3IBRZpgaZANaK3V4khVolSpDpL67mzSte2ozievvgoIkXSQXFbNXa24Lrfc/rAKaNw0d2kH3OPD7qAgySnfpL3cev7wUaAta3QVMFkAZOOvI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?hQEHBQUnkW5ACp4BeTxfIGMomRGoVTn3BNgSurwZg1XWCk4jvLOJjRn2bP?=
 =?iso-8859-1?Q?mamNZENvuks7ydql/dc/6zM8meM0pQ9Acihq1SrnPbTIp4JaZSHoBwZpMp?=
 =?iso-8859-1?Q?n1vMrJ/5k86cYsCdMvH5REuiplUJvfZG7BllLsYjKosDIJOmDk5DmDLglW?=
 =?iso-8859-1?Q?2TE3JnIEWRMGTenX6iJkt4PMIp1b4bk2rFHSALLdgaMeEAsOs0giAidI1g?=
 =?iso-8859-1?Q?FnsRHzvmru6d6R81N7/jh9m4A8NH1Icvt8YOuQ7tVmZu23k8j8FEnctjdQ?=
 =?iso-8859-1?Q?5yUBCdGHrGnadUmOugoA5V9GoffEOx+Hp3IchymoK0VDxGUKxzMy8/yjdm?=
 =?iso-8859-1?Q?8YXT/rW/imZRc+4Jhu4fzG4OksLnAEPMa/Tflf8jnfUFwK58xQ9ylAcX8+?=
 =?iso-8859-1?Q?u3tONIF++lfTOH8AKwmBAZ4C0MPWwF/FRxkkcboPS/GG9Zz1bvqct3WBbA?=
 =?iso-8859-1?Q?YW18ppUUdqO6Rx4M4f01zn0frG3s7f+hbrAgd45oKcUnbqvfjJ+D9SD0q2?=
 =?iso-8859-1?Q?bt590/e8Z5nXddeihtJtrtTPyfG4uLgG4sqhRcPggw5sDobYiEfR0ibx+i?=
 =?iso-8859-1?Q?5xflUsQVuPYpyWJrJF2Nj9AqgCB6FJx/MJ1jvcT2FozHcb4/9MeygbpYAY?=
 =?iso-8859-1?Q?JLh9UQrUStrJwnIHYUh/Tkd7vCLRL6MdU3UTOjCDuAJUjvSHqlv/PVqH7l?=
 =?iso-8859-1?Q?17jBtjVZzq91n1NztyM7SBsHrj2En1s6oY25j80vf5v27THpaXR6YB5Q6E?=
 =?iso-8859-1?Q?3JpfYlVnN1z6qbsW2K8jPTByh1thHsJWCJqIvpPJjITzripFX3XsW/wKjX?=
 =?iso-8859-1?Q?RzVi1CG7SagMApTZ7tMYzmZI9eXTCadA+b6lRuPHJlRY0QvmQyCGKV4TdU?=
 =?iso-8859-1?Q?M5dEeLjaRqLV3weyDxq5omYoLhuL0r+WgNR3EllmLnTNGGNNI9OfMrqABU?=
 =?iso-8859-1?Q?V8pWOQEZcd5W7VWdqK8u43XH1EodOgKAE/2QBrwTOMkk0PuEKo1pcq5Yhq?=
 =?iso-8859-1?Q?zHgHFpxfbhO97jP6FKnGVaJLLwAzHd61XhBdXtMZqsBXoH5J7QpRnLz3v3?=
 =?iso-8859-1?Q?DiplMLunBdcw96TQ0FQlQvbqR5VC9WNfO6e1xDnX6A+f9n1JWdLUhzZCrI?=
 =?iso-8859-1?Q?8FVKyEbcxlGPoaW6qsdla75vpzNpJ01+4k6+exaraKLWuMKGkvv443WsCg?=
 =?iso-8859-1?Q?3WTbKRN2znlgeiUNeBOa7u/PWkvXdsr9gz4DmFz7VjvdXi4g3KaxFHiqg3?=
 =?iso-8859-1?Q?vzbux2Q/5ApW486j7XB4wjvLL+QcL7Q2ADcYXS8p4OHcIfOi5ZPCWUyBvW?=
 =?iso-8859-1?Q?8KJGuKVIr2N0o3VhbHJJXqEvIHuxcszU32JeR7mM9s5vyoSkXX7o7S+MGA?=
 =?iso-8859-1?Q?jF46iqz0XJiiSKL5x/luNFeKWHpfg6hhMj/ebJroMs4nqcU+PiJLqA2FM5?=
 =?iso-8859-1?Q?F65W8+goJCYNB93SyRf5ZF+J9mDsgz6lVIQZvAh8xrEilhuKdABwaXY3aj?=
 =?iso-8859-1?Q?UchwotN+vLkeYnZ7jQle2xJjT+TwOH9LGdaaGtVR1+Ci4sNaiVAJ66hX/Q?=
 =?iso-8859-1?Q?2bMYwR28zXPZtfeaeSzRnIryioG2VwEVjUw9Sj5ZugId4mF5su5wpouCA2?=
 =?iso-8859-1?Q?B/kvizmAvEUpDlV85lsWfk5e/s56g8R23sW6eXvAZQggPb1GdLy7OnIZwC?=
 =?iso-8859-1?Q?OmhxrJBte7UOMZ7GmGMZbZs42oTTuKY60YdCpABqqh5UKVHJejl4rWE9jV?=
 =?iso-8859-1?Q?egtBTe6p/rPGiDBE1Snn2ejwpG1PH2n15v3O7l9Nt9nXTFJFJXgALx+WXt?=
 =?iso-8859-1?Q?0TGani3G2Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DSVPR12MB664020.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c215498-871d-4cda-22b6-08df54c0752b
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:16:08.5511
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E9dgdlSr/9guGDbi4LzGrZcQo/tTY+/0FGTnPvhQLw6bx6o9QM5S/GlC9WHpoJ4GUUz0rnEZ1MwQG5cGcEiBtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6079

Thanks, Thorsten. I have some minor suggestions below that I do not feel=0A=
strongly about; I think this revision looks good regardless of whether you=
=0A=
decide to do anything about them.=0A=
=0A=
Reviewed-by: Daniel Dadap <ddadap@nvidia.com>=0A=
=0A=
On Sun, Dec 06, 2026 at 03:28:34PM +0100, Thorsten Blum wrote:=0A=
> The driver reads maximum and current brightness as u32, but the=0A=
> backlight API uses int values and reserves negative values for errors.=0A=
> Validate the values in wmi_brightness_notify() before converting them to=
=0A=
> int and return -ERANGE if they exceed INT_MAX.=0A=
> =0A=
> Use a common read_brightness() helper to read the current brightness=0A=
> during probe and via the .get_brightness callback. If the brightness=0A=
> level fits in an int but exceeds the reported maximum, warn once and=0A=
> clamp it to the maximum.=0A=
> =0A=
> Fixes: ad62cd93198b ("platform/x86: Add driver for ACPI WMAA EC-based bac=
klight control")=0A=
> Signed-off-by: Thorsten Blum <blum@kernel.org>=0A=
> ---=0A=
> Changes in v2:=0A=
> - Validate brightness in wmi_brightness_notify() and return -ERANGE for=
=0A=
>   values above INT_MAX instead of clamping them (Daniel)=0A=
> - Add a read_brightness() helper used by get_brightness() and probe()=0A=
>   that warns when clamping to max_brightness (Daniel)=0A=
> - v1: https://lore.kernel.org/r/20261203110051.2078319-2-blum@kernel.org/=
=0A=
> =0A=
>  .../platform/x86/nvidia-wmi-ec-backlight.c    | 35 ++++++++++++++-----=
=0A=
>  1 file changed, 26 insertions(+), 9 deletions(-)=0A=
> =0A=
> diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/pla=
tform/x86/nvidia-wmi-ec-backlight.c=0A=
> index b4eebfb96fe5..25db14dc3b58 100644=0A=
> --- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c=0A=
> +++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c=0A=
> @@ -5,6 +5,7 @@=0A=
>  =0A=
>  #include <linux/acpi.h>=0A=
>  #include <linux/backlight.h>=0A=
> +#include <linux/limits.h>=0A=
>  #include <linux/module.h>=0A=
>  #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>=0A=
>  #include <linux/types.h>=0A=
> @@ -28,7 +29,8 @@ MODULE_PARM_DESC(force, "Force loading (disable acpi_ba=
cklight=3Dxxx checks");=0A=
>   *=0A=
>   * Returns 0 on success, or a negative error number on failure.=0A=
>   */=0A=
> -static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightne=
ss_method id, enum wmi_brightness_mode mode, u32 *val)=0A=
> +static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightne=
ss_method id,=0A=
> +				 enum wmi_brightness_mode mode, int *val)=0A=
>  {=0A=
>  	struct wmi_brightness_args args =3D {=0A=
>  		.mode =3D mode,=0A=
> @@ -53,8 +55,11 @@ static int wmi_brightness_notify(struct wmi_device *w,=
 enum wmi_brightness_metho=0A=
>  		return -EIO;=0A=
>  	}=0A=
>  =0A=
> -	if (mode !=3D WMI_BRIGHTNESS_MODE_SET)=0A=
> +	if (mode !=3D WMI_BRIGHTNESS_MODE_SET) {=0A=
> +		if (args.ret > INT_MAX)=0A=
> +			return -ERANGE;=0A=
>  		*val =3D args.ret;=0A=
> +	}=0A=
>  =0A=
>  	return 0;=0A=
>  }=0A=
> @@ -68,20 +73,31 @@ static int nvidia_wmi_ec_backlight_update_status(stru=
ct backlight_device *bd)=0A=
>  			             &bd->props.brightness);=0A=
>  }=0A=
>  =0A=
> -static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_devic=
e *bd)=0A=
> +static int nvidia_wmi_ec_backlight_read_brightness(struct wmi_device *wd=
ev, int max_brightness)=0A=
=0A=
This probably doesn't need to be fully nvidia_wmi_ec_backlight_ namespaced,=
=0A=
but I don't feel strongly about that.=0A=
=0A=
>  {=0A=
> -	struct wmi_device *wdev =3D bl_get_data(bd);=0A=
> -	u32 level;=0A=
> +	int level;=0A=
>  	int ret;=0A=
>  =0A=
>  	ret =3D wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,=0A=
>  	                            WMI_BRIGHTNESS_MODE_GET, &level);=0A=
> -	if (ret < 0)=0A=
> +	if (ret)=0A=
=0A=
I briefly considered a hypothetical future bug in wmi_brightness_notify()=
=0A=
where it could return a positive value, in violation of its contract, and=
=0A=
how this could lead to an illegal return value being treated like a (maybe=
=0A=
even in range) brightness value, but given that the function is strictly=0A=
internal to this driver and small enough that contract violations of this=
=0A=
type should be obvious enough to spot, it isn't worth further thought.=0A=
=0A=
>  		return ret;=0A=
>  =0A=
> +	if (level > max_brightness) {=0A=
> +		dev_warn_once(&wdev->dev, "Clamping brightness %d to %d\n", level, max=
_brightness);=0A=
> +		return max_brightness;=0A=
> +	}=0A=
=0A=
It occurred to me that the backlight core might already implement this kind=
=0A=
of clamping. I checked to see if this was the case, and it does not appear=
=0A=
to be. This could be a worthwhile addition to the core, to protect against=
=0A=
backlight drivers receiving erroneous information from their respective HW,=
=0A=
or bugs in the backlight drivers. This check could happen after calling the=
=0A=
.get_brightness() callback, and maybe also have backlight_device_register()=
=0A=
validate the props.brightness value against props.max_brightness as set by=
=0A=
drivers during probe. That's worthy of its own discussion, though, so this=
=0A=
part looks good in here. We can revisit it if something similar is added to=
=0A=
the backlight core later.=0A=
=0A=
> +=0A=
>  	return level;=0A=
>  }=0A=
>  =0A=
> +static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_devic=
e *bd)=0A=
> +{=0A=
> +	struct wmi_device *wdev =3D bl_get_data(bd);=0A=
> +=0A=
> +	return nvidia_wmi_ec_backlight_read_brightness(wdev, bd->props.max_brig=
htness);=0A=
> +}=0A=
> +=0A=
>  static const struct backlight_ops nvidia_wmi_ec_backlight_ops =3D {=0A=
>  	.update_status =3D nvidia_wmi_ec_backlight_update_status,=0A=
>  	.get_brightness =3D nvidia_wmi_ec_backlight_get_brightness,=0A=
> @@ -109,11 +125,12 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi=
_device *wdev, const void *ct=0A=
>  	if (ret)=0A=
>  		return ret;=0A=
>  =0A=
> -	ret =3D wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,=0A=
> -	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);=
=0A=
> -	if (ret)=0A=
> +	ret =3D nvidia_wmi_ec_backlight_read_brightness(wdev, props.max_brightn=
ess);=0A=
> +	if (ret < 0)=0A=
>  		return ret;=0A=
=0A=
I have a slight preference for using a separate variable here, now that the=
=0A=
semantics of the return value have changed. But like with the function name=
,=0A=
I don't have a strong opinion.=0A=
=0A=
>  =0A=
> +	props.brightness =3D ret;=0A=
> +=0A=
>  	bdev =3D devm_backlight_device_register(&wdev->dev,=0A=
>  	                                      "nvidia_wmi_ec_backlight",=0A=
>  					      &wdev->dev, wdev,=
