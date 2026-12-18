Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594430;
	b=I11f2uOeswW3or34gDWaamIj8NLk87kSl4DjwVRWL6/b/qGY882rTSvTeyi22ktUINIS
	 y6Y8ysxN2MO7s3w5igfzhBwqn40VlRuk8bbDvfa18kIkoGLDoAMDBtc40BoH6vCQXqnci
	 y1JICgsQ9FTFJnerBvHFzj/ZtuPJrJl2Waw/UpEytMycgB1h2+Mx1sUMWzZdftWBRnAX7
	 0iLXyNHwl4h+DCyyk5uAKcGG1wCIJgAeRjWhWMHdk9hR7ggaLlVqXC5tJd6Z3NAtElX7j
	 /OojaFm7nhdcwhzm7FfeRaXusF8DJGLpx+KqDhiORdAQsKs5q2Dvv9iba/COqD3W/Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594430;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/ZQ/zg0yh5x4WdF/fTbszlcjRDuEUq0+1pavfqjYgII=;
	b=HWYcc1jk7Lyz3tjHx5dcQOqrVhpHeDSAfP7uIaCL1oq9sqiIH2VBaHcqRAroQ1NfUyva
	 LUn7f/2YDgyqNWvNnG7Sm+ef2VAY4e6iz2bjN48V2M1fZtee/6rVKjXdVTKGZIuPG7dPB
	 x7LJmUFBRvDFpzWsdCCLi/U1P2bbEuz1MfJyfT2XdvDNGkPOmK7IpClhFWXn4FME3Ps0L
	 TE0G5MTjq3K+ByM7Gyf2MsYQTKXvXNi23Lk7PuR18Gnj1iZo0fOdDwsvfxKwZJtneXLV8
	 FqlwfCPgAX2Svn9FZHwGZqnqKYs8SvWmtgFpiFeRJ8INJtg2LTVgRx51j4mJOXqRDkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.it;
	spf=pass smtp.mailfrom=outlook.it;
	dkim=pass header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b="Gv/GwgGM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.1.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazolkn19011012.outbound.protection.outlook.com [52.103.1.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7C6606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 11:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IT header.i=@OUTLOOK.IT header.a=rsa-sha256 header.s=selector1 header.b=Gv/GwgGM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ogwA67FRCBPo+3LrwlWIvgChrleuLOvod/pPlMPMmOrawQkY5wG9wshxzBUwG8PlLP2C/TrjUpomYwa60gY0PrJoLGL9uW5R5BnSELCBjVDuOSJ/H66HiZ2YWASpFBVe5vkFWmkgxQ26FIfLQJ0OXj+82WvVcswGweybVg+mzzfoskz8AmUJ5rhoJ7laLinViMe/ib9O1ldmqSHti+Jk3pmLu0uM5ZVrtFC+JO2JAGZj0v6h4fIOOpwO6F+9BfWOTYHg0Iml5MeBwZsWG+0lrJe8AE9TdO0ctkBrqP9bgIgMCkuj5sXjkHvc77bQNcO6igZsaFWrS/DZznsvqDYQew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/ZQ/zg0yh5x4WdF/fTbszlcjRDuEUq0+1pavfqjYgII=;
 b=yA0l8LoKWhj9iUIJYOmsgXti8LGcFpCTfpS7Hbe+qsvg55iShDxxBUvCm5JegIAtpWK92H7utRZNuIFW2+FMP2naVCT5OeN94FuEL5qWoIWQTHEm9y6i4cO5yxhjrXeVbFhTa8HNyNfRf+JXCj/WlK5ciKcUdtHqMdz1+vz8F28HJhCT7bSNlsVscx82F/KWEGbTrt/ofr1f010FSGDeopwtqmuidQX1o7/kgnezV9tlCLXJ7YjsddtC5CZERcBCkIjlRClWl3uu1slT1RBEU9D+9/evg4o69Aq+mI/q2eSSXabgXw4k8tdgxMgT3yx3zublnfa25qwMTJbQm1TkEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IT;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/ZQ/zg0yh5x4WdF/fTbszlcjRDuEUq0+1pavfqjYgII=;
 b=Gv/GwgGMEv1YRa1+QHS0aiKfGsg4Pd2iFVVMH68G2NLtdLsx3Jitv/a9GMjMbHlVQ17m0oOWVX0UPcpTQDb0XEFXcW3gBigHHP7TonauvyABaJPSvR4kdKzDwCtJRrDkgAt2lUyhkg42vZWdnlgOA4KQK+qo0SKDuyFgsidvBbE2vROjxn/72UHvCG8wYWsSBgeBSaj1Qt/pm3KmGngtLtWwFRzKAnQgHrwEAJXqfQZIXi/G72jv0JwsHI0C4Jd7/q35SMbTjm71+1dRdZtF8JzeuG4GyD3iXh3YSrQozuHhK2V9pok9INoAlQo/7rvWUUAd37oTOrMfvSAErvneSA==
Received: from SN6PR19MB2303.namprd19.prod.outlook.com (2603:10b6:805:56::19)
 by SJ0PR19MB6607.namprd19.prod.outlook.com (2603:10b6:a03:44e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:47:06 +0000
Received: from SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a]) by SN6PR19MB2303.namprd19.prod.outlook.com
 ([fe80::805c:7f80:c69f:876a%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:47:06 +0000
From: Marco Giunta <marco_giunta@outlook.it>
To: guanlan@awinic.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	marco_giunta@outlook.it,
	platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: serial-multi-instantiate: Do not request IRQ for AW88399
Date: Fri, 18 Dec 2026 12:46:56 +0100
Message-ID:
 <SN6PR19MB2303050B35E14C57E13333C6FC5C2@SN6PR19MB2303.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218104813.725033-1-guanlan@awinic.com>
References: <20261218104813.725033-1-guanlan@awinic.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0186.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::20) To SN6PR19MB2303.namprd19.prod.outlook.com
 (2603:10b6:805:56::19)
X-Microsoft-Original-Message-ID:
 <20261218114657.13397-1-marco_giunta@outlook.it>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR19MB2303:EE_|SJ0PR19MB6607:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cf0d5e7-a8b9-4952-3e3e-08df5cfca3ad
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|260925184616899003|24021099003|55001999006|23021999003|5072599009|15080799012|25010399006|51005399006|19110799012|8060799015|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?rDEy7UlyQIy1NUsV8iEnomGNUpksjTKTg0ngKmvdQLVYCMsuYImQS7JV9Zx5?=
 =?us-ascii?Q?uwWLaHd1Bjgrlm4HYyJbLQM7dNk0S9lem+d0Iwte0byHuj/eODqnroBX3IHq?=
 =?us-ascii?Q?7IbW6KvknUICt+VqMgbn5egTu2iKngXD+Nwi1C4L9JxUU5303d/dlFxNISbA?=
 =?us-ascii?Q?GD/U5lWtPOU0y3Ga3AXXJt9ge+LKwlMwFlBfgyJ/elezXt7axYJ30tVLjfeW?=
 =?us-ascii?Q?7K1JnhvhaZTBKXqYyW77OLmCHNmL8H3gSibywdGHARsAmDF0gP5CDPUwUgnz?=
 =?us-ascii?Q?9HOxEmBeAAE+rx/YJOx8QHXrtcVwbpuLRhxWTnzScH6ckDek/chd7wzuy70a?=
 =?us-ascii?Q?96UY3MFbWX0edfbghG14aI1uFzqtIWWRVYiXxViqGI9LI9rmB5iTHYcX+OBZ?=
 =?us-ascii?Q?meMHUrNKbY/i6nulpdy1BkD51lL8FoQx7D6AubsGRRexLQ1TdZ8/EE8s1Qx1?=
 =?us-ascii?Q?Kc9ZanUlhrSKr5zFPmpkOZP6Lk0ZZ7SAicf/j64/sCeYdj05syu1oDcJpPvM?=
 =?us-ascii?Q?aSO0zaAR/aUdfBlvA+39dADDPYaVuMYTQJ7Ro78k1r0UbC9q7vUFDF1YkHFZ?=
 =?us-ascii?Q?64PIpp+PIgoYs9cYbJGcwbWO+VKFTITDmhWU8JU5n/W7sgdMwPvTtOrdbp1R?=
 =?us-ascii?Q?6UbxG0dXecLvIsoMgqsVSQbVa6ylx3OBtPB2kcLBP/dk4FLiNApFPsV0Gter?=
 =?us-ascii?Q?2WBac0jNYK5kD8EL6XXoxZEwSbcuqx4PEf+ARvI2LoKEPD/tow8qzflTcMtW?=
 =?us-ascii?Q?XiHUDgN7IgggsDUC4++MIOdhAXiXohbDSrRqDRrAQ2D1cTRGcPLyVlSXKkb7?=
 =?us-ascii?Q?vjCAuht4MaaU01pPS5zcsiJStbsm4onllwrzUiABnkrKjzbSjKJZkz8D2t1p?=
 =?us-ascii?Q?uDN7LWYfQfjxp8ZUJZfU+7tsvQmhDuVS7fB+9X6AZC3AEBFfO6cDvNgZ4UTH?=
 =?us-ascii?Q?QJ+L/w1GUpypz1KgHCOEvCCd2vxDnRmnGodzsooBB06oXIoRARfTJbN7C/MO?=
 =?us-ascii?Q?vHUdi0jtdWrE9cogeEGHimL5+A=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0OYn/mB7doFbPvD3JLCpIbwuUtpbzCH/Hkwx0QtMtO96H4kQQBQenmWdxinL?=
 =?us-ascii?Q?Ga13gM/NAY/u8F/rEqG8FSmdlvnpCUwQ9G9AOKcA9cOyF0wl5KpWgYNUX0gV?=
 =?us-ascii?Q?lweIgm9rdQ2QXMh7hca7GMTS4fJoDUekqj4R8LEXsEYnVeoDFDYyCaaI30p7?=
 =?us-ascii?Q?7vpc71F3UxCdJOXSYdXpKWCjNWVqsVZz+AUYSjbufslt6CTkbsHkmeYtykpy?=
 =?us-ascii?Q?rTE6iPbfG+xZby+lrVUCoaUcITgM2sJRnIJbRvYtCRD3cPEBp9Pw3o64EgYg?=
 =?us-ascii?Q?h42Ra4EiqlUGR3jCX1Q9ElUfagWZUIv2hO/wqRRfqTC7nUlHKNnK8qWcwkTF?=
 =?us-ascii?Q?ROkVjLylH+qAXFyTzzx/h2g/gXmOu9tD3akGegbo4PeSczKPozbGKV+M0DCN?=
 =?us-ascii?Q?T+38fzsGaxPYpmVnr7uez6ilrE36k7LfCDXzqDUmfXzHt7Zjlvah3wnvUo59?=
 =?us-ascii?Q?0hsnqKaOxy/RSpEnbfECE3yjc7gYBcQgC0vRLiJWOeq0NRoxwPyRBWmhxxBS?=
 =?us-ascii?Q?eDGHD939O3SwWyZ46zkHHs9svmgQ644GF6x59cwDqizBpoz4OX/KVWIhS8L/?=
 =?us-ascii?Q?HweJyvT8G/Hxtai7woyB2xkZ0zwinxvVadkVQ4jqPZDe+U3CFBRXzM2Bllfw?=
 =?us-ascii?Q?ggW/Ix4E/IUxIaMRvwDkCgQoDqGaglf98FHwXviqusxYVM8usoKnPJY+LCwz?=
 =?us-ascii?Q?eMn6S5IkZ6qLvaKNgYSgBxnBngJDSFQ7zkD8ztuzA/aXPxhoO7ANmws0UX2x?=
 =?us-ascii?Q?DOKVDNRx4XGvj080+RPXx/ycTPoObqz0CRQWWrZ/6UsNAAxfKbkFuf0n7/0C?=
 =?us-ascii?Q?0Vqmjoa452SrumRLRWCHeL4N6jKxfyZEjsOq8GvdEZBcSUA1jtMqGT6bUD54?=
 =?us-ascii?Q?kz1LxIonYgLNm1iQMvu8K1iye/AcQcqFKQQIQAqpuarSBxsyHj3RtA1CI14a?=
 =?us-ascii?Q?DBRT6QU5vEY2+/5mLP3MFj3boVuKdHGvhB49S4Gn9UMKMZoMrlSoI1Opbzy9?=
 =?us-ascii?Q?KaYCXdeKXuBsUUPMxkv94TlWuVkZ8BLWYBVlcgLp/0Qh1KVGnDqpIRR8Ue27?=
 =?us-ascii?Q?a7SSx1FB7apGO77IsyfZmuCncAFk3N0mQT1op/0OVjas9XLHNmVf94gfMCaQ?=
 =?us-ascii?Q?yRBoGBxMOe5zz7haJH+3igbHLdkxcOu1d105XRHvlLQajoqkKmafGLC1awoq?=
 =?us-ascii?Q?OzxxsOtR8IDdTXm7HcSJgXuIaZoG1NLrn1jXKc8EdAwbh7k8HhRehevKv1EO?=
 =?us-ascii?Q?ZSXGOgRmIVkYN3tWlZs0gf5cEvAm+LsoSmgxHvYKAwjIOjck+reP15CVCVSd?=
 =?us-ascii?Q?cOdIJoMyUqiwd4jn/HTKZfzU1Jvyt3wZ2Dda5cB5zWAW6/WPqfjiwGwX4zW5?=
 =?us-ascii?Q?t5NHi9pHtl0IixO+L9IIoqttx9Tz?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cf0d5e7-a8b9-4952-3e3e-08df5cfca3ad
X-MS-Exchange-CrossTenant-AuthSource: SN6PR19MB2303.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:47:05.9917
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR19MB6607

Hi Tao, thanks for the v2.

> The aw88399_hda nodes use IRQ_RESOURCE_AUTO, but on the Lenovo
> machines shipping AW88399 in HDA mode (e.g. Lenovo Hudson) the
> interrupt configured by the BIOS cannot be resolved: both
> acpi_dev_gpio_irq_get() and platform_get_irq() fail. Without the
> IRQ_RESOURCE_OPT flag, smi_get_irq() then falls through to
> dev_err_probe() and smi_i2c_probe() aborts before
> i2c_acpi_new_device() is called. No I2C client is created, the
> amplifiers are never instantiated and speaker audio is completely
> dead.

Nit: all 6 currently supported Lenovo Legion laptops don't have this
problem; the IRQ resolves just fine. As I said in my original reply,
on my own 16AFR10H, I simply get "Using gpio irq". More generally,
no user on any BIOS version ever reported problems with smi device
instantiation.
This issue is specific to Lenovo Hudson, so "on some machines" or just
"on Lenovo Hudson" would be more accurate.

> IRQ_RESOURCE_AUTO | IRQ_RESOURCE_OPT,
> as used by tas2781_hda, is meant for drivers that can optionally
> consume an IRQ; here there is nothing to consume it, so NONE is the
> accurate description of the hardware.

I believe the tas2781 HDA driver doesn't actually use the IRQ either
(it's stored in the i2c/spi drivers but never actually used in the base
HDA driver), so AUTO|OPT there is in the same situation. So I don't think
this argument fully holds.
It is true that NONE describes the current state of the aw88399 HDA
driver accurately; however, I still have a slight preference for AUTO|OPT:
it preserves the resolved IRQ on machines where it works (even if the
driver doesn't consume it today), and on machines where it fails it still
prints "No irq" in dmesg, which helps with diagnostics.
However, I'm not necessarily opposed to using NONE either, so I defer to
Ilpo here.

Finally, as I said before, it would be nice to see the relevant DSDT
excerpt from the affected machine, but it's not strictly necessary.

Best regards,
Marco
