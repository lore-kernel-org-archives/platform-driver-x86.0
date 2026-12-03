Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321855;
	b=PDwC/mAQQx47FXi0J4dTwdc4pq0AJGI+V/gG+IEI24sNuHt/lsQyZKhH3VRNSDLcsaDX
	 Piffam1PjxXhfO2SPG1kLMkdfmfY6yf7Xw5TJkXs2/ypBHg9pCArvsVil79OZOR6aQupv
	 Ad5xH0hBC4YheFCgcQYwYl64iPdE2W2SQ+tY76y3JdKES5r+5FEEqBI4Ca6XLXV0BGeqd
	 /I9NILBw09Hv3jvV51UFH9nL8/zL1YNHfaivAQZigh7OPA2WdyBJBNINB9kJPsyfRbcpr
	 N+rruh1AUoQe3+Y7bbNdbtd1AArynvIUIRbpDUJYs1ukHwnHo8/tjwTpX0ZokWqoNPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321855;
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
	bh=dHMcfNxn2dn1bQX6VFdaNYj4/xHzDtsK4+qiocGdjZE=;
	b=ykyaFFm07P6xr4lQwRh16A5lrc2gQzMqEFcE6S9k3gDk0Huuj69Em397PhZE8OB4e4Fv
	 q7zmGK2xpjhUltWfxRQgpVQNHbH2RX8K9ICvryn43MtwC7xVBuRCWWNdPCvuBKdC8j4+J
	 KuWKCddxgMeyr2oHxj55BYJNS/bZj81lE2oFnej2/ESxZOt6V+JWNG7Xu9FsMWpBgcqGy
	 u7SY48WI4ugJZHyXABAOa/KQrQi/kmNb1Thj2Y57xJeVTmoQGRRq6GEqlokK0Rjhw9lEr
	 e7Y6xZF4TTAdmwywq7drahIuT3alR1hNmUypJ3FMJLAhIrUq98kJyaaoJUbmWlyHFLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIbo2DP4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013016.outbound.protection.outlook.com [40.93.201.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BBB606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 18:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIbo2DP4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IjwF+Xo3E5v659jzriZkdohbzaJZgGqtScl6YBdPmyhvi2Cy25al3naNdVMpAY2TV7Z+8/RE2bHmGKFsRwFARAcNoW94wbFmyj7TXwtMC07o7w8vlTYiKmGLV3/f8RvmbrVC6yKnhDA25xNfXi2GdAfQhzSE6iQ0UaZCI/2QpNVLYBOmVAJEZ0D6Iy3vPT0UZI3sOU6V7bIOV9ubZLGw8r+3KMFspamDICbYKrcj/lsbyuP8FIbyasr381HOjTWIXmaHMO5EKcvduxLQBvfIzm1JWxa4H8Xg/2XLbPI8WYxP31lbVSaylmduaYC348+yvwx0GmfavZ3UZtccVxcPzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dHMcfNxn2dn1bQX6VFdaNYj4/xHzDtsK4+qiocGdjZE=;
 b=B11zRXl55KA7vAqlg+1T3wBkKdjX2VUWf/xYNGtxQWUnITmnxmttNXDscFP5X+N9V2ClFA5NKPNObpMcqeHQ739uRbjlbh2pmcfbi9uhJWtHe5Px5KtjrS+sDyKekQEF+fkBZP+GSRaItHQoFs1Vbg9gySO+JzS03wWFGFSYJiISXPatTqmj2AAXTDQSlzBplxS5QHAlHHhN1qDhd11rPOlk4tcrJVlZCR0BhYlfNCRZOH2pSP+Arq/XuoFzPlGw0QWdjmXv4f7yW1wgSm+6uLHoAvO6BY7zl8jW4r8aZniDtauLhSnb++PyqcPPvlD1MMyGO74mPVYer69LNPCzUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dHMcfNxn2dn1bQX6VFdaNYj4/xHzDtsK4+qiocGdjZE=;
 b=RIbo2DP4A8GjLoe08MSzzITISQkiOV99gKTZGHau8Tgb8yIEmrvSZVD1UVv2CadwTm+2STJo90d7h4DXq1F0CNyFr+y46oTw8rU7XB/ZwsQ/CGqYP7RK7+qIgZtijeYH7sle+6nA3Dck4x8mbN3au1t/jXeGXVLlsVcdG1tSJbxrGD+pVhKVm66Rs/wGBSOxVks7b443KCAU/g4bID3QMmiTXV09SiGA7jnzHnaEamX5JIbtasU84mXedQM425Haj9shLXFk+zapJgOmftXHXfxfdsjvTWnH7xWGujXJdiR9ACzwij3cn5r5Hsat3ITxiLdZlchXhpkr3ix+H+Ml9Q==
Received: from DSVPR12MB664020.namprd12.prod.outlook.com (2603:10b6:8:3e5::8)
 by CH1PR12MB9647.namprd12.prod.outlook.com (2603:10b6:610:2b0::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 18:17:30 +0000
Received: from DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf]) by DSVPR12MB664020.namprd12.prod.outlook.com
 ([fe80::76b4:63e0:3d27:bacf%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:17:30 +0000
From: Daniel Dadap <ddadap@nvidia.com>
To: Thorsten Blum <blum@kernel.org>, Hans de Goede <hansg@kernel.org>,
	=?iso-8859-1?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	=?iso-8859-1?Q?Thomas_Wei=DFschuh?= <linux@weissschuh.net>
CC: "platform-driver-x86@vger.kernel.org"
	<platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH] platform/x86: nvidia-wmi-ec-backlight: Bound brightness
 values
Thread-Topic: [PATCH] platform/x86: nvidia-wmi-ec-backlight: Bound brightness
 values
Thread-Index: AQHdgxWeIDbowJVXNEeNJgiJhzkZcrdLikgI
Date: Thu, 3 Dec 2026 18:17:30 +0000
Message-ID:
 <DSVPR12MB6640205CF2D7FEF0A2B4BE7733BC4B2@DSVPR12MB664020.namprd12.prod.outlook.com>
References: <20261203110051.2078319-2-blum@kernel.org>
In-Reply-To: <20261203110051.2078319-2-blum@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DSVPR12MB664020:EE_|CH1PR12MB9647:EE_
x-ms-office365-filtering-correlation-id: 4d80c60a-8dee-49a3-7edf-08df5169b18e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|38070700021|10067099003|56012099006|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|261009223027099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 WTDkK8hbaOUd3V3h9jj8KEEFrGPhKjbVfsliloJYSXxwus0owGw7HBc+jKCIwgisGkGp/aDQFaAjTeMg4yZKeOZTTS7MUc1WWole18rJE3AVv2kMTd+vNXvCCW30Ij9SfYoaxmV5L0nxMXbyomS5Pogys5fUDHqADuXg4xs/WZBOi5NeVDX1FzvnsxFDzWSLOoujTmTUhg0cU5pa8i4a3USvcR1waQbPpdKpVrxL8E6DhoklFbA6b+ascMKshwwXBDopzbmSP8VusbQN0EAXkK9iigIixgHFK8Lw1OPdXwOA3lUmfm4S7JdH6ZY4+FSaZg3iQkAnFd4VJ8QOd06aPUKWkV60SYmQcqOpkv5T7dHSbQtws7XLrI6KJ4FYHhcY0iOyIywG0xDVb1Pq+lau3l5WeNjFNN4+FqTLjEFumRgEoAU+LSib6+RLczv3G7r1ercyAT4C/l3htcjXsOAaDwXneqJgvq+Y42zPT+XPrnZDcY5An/RX/qTpmg0PpZrmySsHVBmHsaM2fK93v+zP43ZwIxOg8prmG2f//F12bUldJCM3om19ndboCkuL2EodsoZMDz+SOvTCRlqzt99szdpnLg9m3ZQcCU/vLEKj/ag3KFm8iT9aZR2TXRdBt2lSOnr+NPHM6RxW+MdgJjhIBmkNLjJr5ur/BDridJP1Ey8G832CzKwM92iv5t/gpFPTGJPIb2dxwTWsY56TkcWBXnUSHr7gdpPHbTuqUEgptjI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSVPR12MB664020.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(38070700021)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2SMBPtlRdwUpbO9qAu7StkF0M50JfM9pBHe3ac+7MKUoPF5J9Ci6PDnqnQ?=
 =?iso-8859-1?Q?fgeyev0BZlPzzYFeS1fQbTJZTfG2X/ivqeAMGMhFdiMEq3M6waxiB5ihR3?=
 =?iso-8859-1?Q?IPZK0NGZSpfaEYvwILplTJw7Ib4eBLpw7w5UKLZZ67rZiyGGTnnVMDdRux?=
 =?iso-8859-1?Q?I5+q8v27p1DgsaLPHZ9SVz+XtZkLyKCGyrfqxlzUE+dna1kTCvpucCOO1k?=
 =?iso-8859-1?Q?dCMq4s4lnO6VoOuh+k9aFixyksJuSfBAmcRnrlY2xbof8h27HLmUn1CwuM?=
 =?iso-8859-1?Q?1yGeoLA8Y9YnJkfU6oQs2bfYgjXbFazQSiIu0VFY2FCu8nH8svF6Id0L4K?=
 =?iso-8859-1?Q?FXemkjkyY4SUECC9lPk2OivXQeiI8piUYX+EMbZUa7ZR68HZwD4VN8eQqZ?=
 =?iso-8859-1?Q?4PcBRi8VHiMD1M8xOVXOa3HwnK5lt37oXhNJpNXjo6IICsfjLFPc032ezy?=
 =?iso-8859-1?Q?w0xVT6hTSyqURQZ9FOEGW+Ux7+27A/6UTxnx5bF9yJ1mOAetOlhZCVgxbV?=
 =?iso-8859-1?Q?fupFR+I2Tuh4bJrvrHkeYoqILE1j/s1qeQNlSE7vgIUzJsVNDDeX0aRxXo?=
 =?iso-8859-1?Q?4xm2dQJ7CcNrrLR9ouDA6PgQftaDxX1+9mertM0HrH6Dj89LhVI/YoWgrL?=
 =?iso-8859-1?Q?O98rTEn0UYzEuY7UdYyzXZcGPb+D2P0KuUUm5FeFkzWzYD6uNVTfP3+Q/9?=
 =?iso-8859-1?Q?A4flViifTYBvxfGTuA/57Ow55mw8Zrj2gJLD08XhDdT4Z/RRwQOfspjh8N?=
 =?iso-8859-1?Q?pAyGJqp59XUyAVGQVZbx3joFLOd2NostvILqd+xdXKsVP55MdbRWV7zT7D?=
 =?iso-8859-1?Q?CYZUYQ1AlkzosokJoGt5esoon2rm4OWHWF/M2VEfrloVPrIGCmzh7uk8w/?=
 =?iso-8859-1?Q?Iq+Dh8si0dEv1rq614rG912RfsiOsRH2dfd1h16G4DjvxdqYz8/NqGfQNV?=
 =?iso-8859-1?Q?XNDRs1bYdk1TJQr4SweEOQK/cmKzLm1nwyw3Tg7QZMCU+y+kbdUKRHTJ5d?=
 =?iso-8859-1?Q?bAeb51pF8NWSeHcAptbXZRqVjlYPRJEtiY2SmMvvb79rGKnxqxDxln9Vvv?=
 =?iso-8859-1?Q?L2TYK5ZvyfhkNocknKz065+CGKLM0fhSpZPq0UmQ3s1FxkT5KR0oOSQdI6?=
 =?iso-8859-1?Q?KVjL/5IvoojGxN1CGxmgj2CDPdCPVCfkrGPJUNQnaLvoRH8Zy+FyceFJop?=
 =?iso-8859-1?Q?CvlnjZG+kUYP9zKkrhZR1MMIIjWWayXs1T5xexwsJ7uTwxLdI7P2Wm/dF5?=
 =?iso-8859-1?Q?9OzuTIaIY+WgEkc3CCLZxLYAWtmOysvLjpyGCPEZHDLGPq8Qt33umIB3Wd?=
 =?iso-8859-1?Q?h8Ebo7f7jBsCnVgqK8f6UWEfmJwFMNwf/+svAzrZZ60yYVZWyAfAfrhlT7?=
 =?iso-8859-1?Q?wc/YVD2R8MgtGwbIw+aFJHKTVqeof0bIdXTOUF6bG1DyxMKzCQFF4n/dMT?=
 =?iso-8859-1?Q?C/ZBu2gSVh35DDzWLCoUWwKQEIZopyF0ktAkSLlKveyHkKwxrV1f5Ie9I2?=
 =?iso-8859-1?Q?ugakA3ywUnyxzjsFbLuaxnnSuYjIVdV2zX/OP+FedpvNr6157weRN1zPfe?=
 =?iso-8859-1?Q?MXVhlSD7J8XVA36aqdCRwT9i+g9b+smBwZ1wrrhdpNx2L0TsXIKw0uJiSo?=
 =?iso-8859-1?Q?MErwzualpCDdClAl61x0u3SJClKcXUKldb2AhEvIq2pIi9V2vE7RbfD7or?=
 =?iso-8859-1?Q?7FvCS+ESzh++jMjvPwn9LgiJ6fGFhjQXwDo6wPhrDRF2X3ZoaKg7azHzZk?=
 =?iso-8859-1?Q?7qXD2ITM3369lFQnrxoo5R6M1jszP7coP6l2x2dfJIOyemfMdTtNhheT2e?=
 =?iso-8859-1?Q?XrStONLH8g=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d80c60a-8dee-49a3-7edf-08df5169b18e
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 18:17:30.2203
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WKUWVPTQJkK2Ew4GyOL3yiV0VOEwsPxq0v61yr7XM6z5lC8fCzH2wp9FyREQZPBr6TU1Opl6GBBztmuAKGfAfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9647

Thanks, Thorsten. Since this was found by inspection, I am taking this as=
=0A=
defensive validation against bogus values coming from the firmware, rather=
=0A=
than addressing a concrete problem with a system actually supplying such=0A=
values. That makes sense to me.=0A=
=0A=
On Thu, Dec 03, 2026 at 12:00:52PM +0100, Thorsten Blum wrote:=0A=
> wmi_brightness_notify() reads both the maximum and current brightness as=
=0A=
> u32 directly into the signed int fields of struct backlight_properties.=
=0A=
> Values above INT_MAX are interpreted as negative, which could cause the=
=0A=
> driver to register a backlight with an invalid brightness range.=0A=
> =0A=
> Read both values into temporary u32 variables, validate the maximum and=
=0A=
> cap the current brightness before assigning them to the signed=0A=
> max_brightness and brightness fields.=0A=
> =0A=
> Maximum brightness values above INT_MAX now cause probe to fail with=0A=
> -EINVAL instead of registering a backlight with a negative maximum=0A=
> brightness.=0A=
> =0A=
> In nvidia_wmi_ec_backlight_get_brightness(), also cap the brightness=0A=
> at the registered maximum, since a u32 above INT_MAX would otherwise be=
=0A=
> returned as a negative value.=0A=
> =0A=
> Fixes: ad62cd93198b ("platform/x86: Add driver for ACPI WMAA EC-based bac=
klight control")=0A=
> Signed-off-by: Thorsten Blum <blum@kernel.org>=0A=
> ---=0A=
> Found by code inspection and compile-tested only.=0A=
> =0A=
>  drivers/platform/x86/nvidia-wmi-ec-backlight.c | 18 ++++++++++++++----=
=0A=
>  1 file changed, 14 insertions(+), 4 deletions(-)=0A=
> =0A=
> diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/pla=
tform/x86/nvidia-wmi-ec-backlight.c=0A=
> index b4eebfb96fe5..b1cc0b00fa4b 100644=0A=
> --- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c=0A=
> +++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c=0A=
> @@ -5,6 +5,8 @@=0A=
>  =0A=
>  #include <linux/acpi.h>=0A=
>  #include <linux/backlight.h>=0A=
> +#include <linux/limits.h>=0A=
> +#include <linux/minmax.h>=0A=
>  #include <linux/module.h>=0A=
>  #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>=0A=
>  #include <linux/types.h>=0A=
> @@ -79,7 +81,7 @@ static int nvidia_wmi_ec_backlight_get_brightness(struc=
t backlight_device *bd)=0A=
>  	if (ret < 0)=0A=
>  		return ret;=0A=
>  =0A=
> -	return level;=0A=
> +	return min_t(u32, level, bd->props.max_brightness);=0A=
>  }=0A=
>  =0A=
>  static const struct backlight_ops nvidia_wmi_ec_backlight_ops =3D {=0A=
> @@ -91,6 +93,8 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_dev=
ice *wdev, const void *ct=0A=
>  {=0A=
>  	struct backlight_properties props =3D {};=0A=
>  	struct backlight_device *bdev;=0A=
> +	u32 max_brightness;=0A=
> +	u32 brightness;=0A=
>  	int ret;=0A=
>  =0A=
>  	/* drivers/acpi/video_detect.c also checks that SOURCE =3D=3D EC */=0A=
> @@ -104,16 +108,22 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi=
_device *wdev, const void *ct=0A=
>  	props.type =3D BACKLIGHT_FIRMWARE;=0A=
>  =0A=
>  	ret =3D wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,=0A=
> -	                           WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL,=0A=
> -	                           &props.max_brightness);=0A=
> +				    WMI_BRIGHTNESS_MODE_GET_MAX_LEVEL, &max_brightness);=0A=
=0A=
Rather than checking after calling wmi_brightness_notify, since these value=
s=0A=
are ultimately intended to feed the backlight API, which uses < 0 values fo=
r=0A=
error reporting, maybe we could centralize the INT_MAX validation inside of=
=0A=
wmi_brightness_notify(), and return -ERANGE if we get unrepresentable value=
s=0A=
above INT_MAX from the underlying WMI/ACPI call. This would slightly change=
=0A=
the behavior from the currently proposed patch in the case of a > INT_MAX=
=0A=
value for current brightness, rejecting it as unrepresentable as opposed to=
=0A=
clamping it to max_brightness as if it were a representable but out-of-rang=
e=0A=
value above the device's reported maximum. Since any such value is probably=
=0A=
bogus in the first place, either behavior sounds reasonable.=0A=
=0A=
This would also reject > INT_MAX values in the WMI_BRIGHTNESS_METHOD_SOURCE=
=0A=
case, where they're also bogus. We don't actually ever call _METHOD_SOURCE=
=0A=
in this driver, since Hans outsourced the _SOURCE_EC check to video.ko a=0A=
while back. nvidia_wmi_ec_supported() in video_detect.c explicitly checks=
=0A=
for the specific _SOURCE_EC value, so unexpected values already fail this=
=0A=
check. We could share the WMI helper between the two drivers and add strict=
=0A=
validation of source values we get from the firmware, but the payoff seems=
=0A=
minimal, so I don't think it makes sense to expand the scope of this patch=
=0A=
to cover that.=0A=
=0A=
It seems like the whitespace changed here: I think the error was on my part=
=0A=
with the original code, looks like I had been following the convention of=
=0A=
"hard tab for logical indentation; spaces for visual alignment", since I=0A=
didn't realize that the kernel's convention is actually "hard tab for both=
=0A=
indentation AND alignment, spaces to finish aligning after the nearest tab=
=0A=
stop". I can put a separate cleanup change together to fix the rest of the=
=0A=
whitespace in this file (or you can, if you like); sorry about that.=0A=
=0A=
>  	if (ret)=0A=
>  		return ret;=0A=
>  =0A=
> +	if (max_brightness > INT_MAX)=0A=
> +		return dev_err_probe(&wdev->dev, -EINVAL, "Invalid maximum brightness:=
 %u\n",=0A=
> +				     max_brightness);=0A=
> +=0A=
>  	ret =3D wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,=0A=
> -	                           WMI_BRIGHTNESS_MODE_GET, &props.brightness);=
=0A=
> +				    WMI_BRIGHTNESS_MODE_GET, &brightness);=0A=
>  	if (ret)=0A=
>  		return ret;=0A=
>  =0A=
> +	props.max_brightness =3D max_brightness;=0A=
> +	props.brightness =3D min(brightness, max_brightness);=0A=
> +=0A=
=0A=
Rather than separately clamping here and in the _get_brightness() callback,=
=0A=
it might make sense to extract a helper from _get_brightness() that takes a=
=0A=
struct wmi_device and max_brightness limit, and clamps the value we get bac=
k=0A=
from wmi_brightness_notify() against the caller-supplied maximum, maybe wit=
h=0A=
a dev_warn_once() as a diagnostic to inform users that the value got clampe=
d.=0A=
Then _get_brightness() passes the struct wmi_device from the private data i=
n=0A=
the struct backlight_device, along with bd->props.max_brightness, and for t=
he=0A=
pre-registration use case in _probe(), pass wdev and props.max_brightness=
=0A=
directly, since those haven't been bound to the struct backlight_device yet=
.=0A=
=0A=
>  	bdev =3D devm_backlight_device_register(&wdev->dev,=0A=
>  	                                      "nvidia_wmi_ec_backlight",=0A=
>  					      &wdev->dev, wdev,=0A=
