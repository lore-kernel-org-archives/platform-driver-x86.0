Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682096;
	b=CqJv6VMLGRiXZ6laqBn2/ZrLYOZYvZc1axheTDEDf4M0zqfzULinC1kkRcC5h3sHkEJh
	 klhJ3JOI4sGKmAUhb/kcvhDvcTchskHEsib9UCX+3pxgJDeegbiLIy0G1lH5MyoOcGwYN
	 K1d/J/h5indhnNf7/0vx/oL0/wz8yKR+EQsfpmKRSVoNLMhnznMnVCcWiOQaiNuUJgoZ5
	 +P5J46bBQZ4akPhLlc0uA8Zx7K48o+v2EYVKZzQGN7duZtIPO/cpL0yUh7o1fKxVfe5Kd
	 xrmIFPy9xs65lt5womtUDdEytMlMfQq8uOGXf2lKw9awCgKS3gzi2cC9owxPbONnPKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682096;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bkTgQ3pxYpmxwS4hlOl6O6tEjw84CE3uOZ3kwUM9+Yw=;
	b=VrbUHSJPhVGOpE6a36UOYIGGQiz5uZWRUVl7VnCVC+ZMbIW6G8CIg19Ic6FkdtXT6cvj
	 TXZ4rtzYCeyR1KyuAVjyCdbMP6JATskyhB64B/UbWSNxVoW59IZjAnD9TNi9Xtq9/7W/L
	 g08BD0JM7GVij1UXlYCJJeu0WJBlqOVOGnqedCXEATMwwhziNYU5EXB5+HAgmQQtYEfbO
	 3tF5G20x0NITd40QbcT170Yv6+CbEaUAAaLw3abrwxVASn9rMOsbk+kFnnH/tCZGF3o2S
	 ha4mesrp9A2bcUMUJfQpxh4jM794/MscHOPQQVcfWOmXSSiSPwlU+0HM5SjoGpO+xzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="FeyAK/KZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.18
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012018.outbound.protection.outlook.com [52.101.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603FE606A680;
	Mon,  7 Dec 2026 22:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603FE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FeyAK/KZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WcnL25R12Tk4u8s/zRE6/lnxNpLlWqqOoQbF5h4z3YXq+s0gWHWBIfMt+Y9+Jq9BUq2iLFf5JMlv0FD/103WNIJS7zCNaBC8N1sjkT3PGb3IeK5EblG6gb/Db/49DlSU/YrEb1fx4uHkAXOQWdru0UxKgx7EDN+P7yFsRLfD8tLOE/iBOkexIYGxfwtgPKwwfcd2wx4DdLuL8B21ZCCkp0N+J7e+jo6yb0kqlnR11LaN4eHpr0PCmpwFDS7cZV85L3ET2Qi03xOXX4p588VJyZvIJOq+Mi4KTUZukL3NbYkTPcLMf3zKJCc6pMUE/DJexUxv5OO3kEX0362XHZxr2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bkTgQ3pxYpmxwS4hlOl6O6tEjw84CE3uOZ3kwUM9+Yw=;
 b=ysw5Pbb91WH6eIylGczsmfejLU5NqaGll1QncO+x7V/CU99bglDeDu9nS+ap9qCP16BJHxY3lZJqCYWe0fqzsW4dSw4TkDhcJmNQ6oOW6blkr5kEHi/A587fdBnuAAcUtJd6dwjiYYjY8bZPMU27RbrLvG+fnK9tiWN3I64HbnL6+C8Z6rKBETLCarZW2nrqYYZTHvYcSyXxjMclwYCrSQ2pTk8GbGYNmlHyPedrIJVls2ntwthWz4GTJNzHs9jOUeteQO1bKEQuiK8UNpPLmH0hEleghAHv2GGjL511CqaE7nEfCcteMgC9DqQQOlykHL6g+2/VB17zm1FGiyOI3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bkTgQ3pxYpmxwS4hlOl6O6tEjw84CE3uOZ3kwUM9+Yw=;
 b=FeyAK/KZgAT7CSXCXhTnSjNRMqzsCBRSQlBxTH5aB56lOVePLCjqZyCIXOUb9cT9BEvNvL2XSaJCJQjxKNEnF73dLxp2RboYJI11d8UbYawxcWb9ES+Eof399VMoaASlqNVh7h4d05fOxQohX8foWPptiLZLjnzGN/zbm8vh0Pw4FyH7FAHM6c2Zl+ip1aMMfSwPLTqjcSy6leXurWrwqoydCpcfgL9PCgwfU72OCU8fTtlRBhNlhkuqYvU1jA/yDUgR0eLYVNxg3sfCZIAbsIyfgawL9iZ+3SAQVIoGL8nKI/rBWBRnswVrcg7lvRfBojL9FJpo4MZ7n/Kk94JNpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by SA3PR12MB991115.namprd12.prod.outlook.com (2603:10b6:806:515::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:30 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:29 +0000
From: Brian Mak <bmak@nvidia.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: David Cemin <dcemin@nvidia.com>,
	Lucas De Marchi <ldemarchi@nvidia.com>,
	Kurt Borja <kuurtb@gmail.com>,
	Stuart Hayes <stuart.w.hayes@gmail.com>,
	Matthew Garrett <mjg59@srcf.ucam.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lyndon Sanche <lsanche@lyndeno.ca>,
	Armin Wolf <W_Armin@gmx.de>,
	Prasanth Ksr <prasanth.ksr@dell.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	platform-driver-x86@vger.kernel.org,
	Dell.Client.Kernel@dell.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <bmak@nvidia.com>
Subject: [PATCH v3 9/9] platform: dell: laptop: Don't load if SMBIOS replies are too short
Date: Mon,  7 Dec 2026 14:19:49 -0800
Message-ID: <20261207221954.74225-10-bmak@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207221954.74225-1-bmak@nvidia.com>
References: <20261207221954.74225-1-bmak@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::37) To MN0PR12MB5786.namprd12.prod.outlook.com
 (2603:10b6:208:375::13)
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
X-MS-TrafficTypeDiagnostic: MN0PR12MB5786:EE_|SA3PR12MB991115:EE_
X-MS-Office365-Filtering-Correlation-Id: 2179415d-d9b8-4d17-a01c-08df54b070fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261022115727099003|261022113327099003|261021123027099003|261021130227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	sddPT3QfqgCI0xvCEFVObCqe4Z5pOSE8ZKmxEq8bs4gFtRPKYOMm/0rhyem4+5ItFszaNSWqe4VqTdZmVZ3RUC7xhK+b1RLnZlcnoD8WDgLQKGV2oitXO9iJZ59BzoUsaX41Rzve9gy1GWdWcVr3Mll1oN/tjGAt6IBV7As2MKqix/drPtaRlii1R+ksSz/PDCqYy6WLknTM1sD5jlc3G9McDNBPzTmBbSoWQSJBYGqfy3pFcZInoe75Tun6H/kYiBFpywplBNztLLFl2N1GIqKVnXbGu5npzwlWIoZWfLV4DTrFo4mxKlTyJnQoGJPskF634F+M4+91YuBkPPgZVkI8MvrSdvY9IQhyMfSrsqefZGStjncMULELzbJbeiwqY3qCKW6YEzWvIoJevXmexDjjDnnCWWxaDqrrcvGoCsvetmL0sgaShShj2H04Eze9RLGr9sx1ZbuY8zcd2qnmuJUWMdwsRQFmfWex67TSYWX+pXEB60bGx4sGv/dawxtMdjESQQkfUdHYvesl1Wfr1RIoLD5ANnLFKS3vyphMfgq0VAZmRF24IB/83oIJaqtlwZTy77DaKPhf7s247PGiKHBTdwyjCj5E1G+ts5fYlL+gU21RauoigFe0lXCDVOulV0iBkq1ymrOXDa1fKefd16G4bm2yycp3TRDrvDcP/eg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261022115727099003)(261022113327099003)(261021123027099003)(261021130227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fY456UXXVXaDoR+XAdBGyyxE1E53sgf1RjRxr+07d34/Oisjy3l4Hf4dD7Yk?=
 =?us-ascii?Q?s6YmPwywrzNaJmuakZC5yJ6BG0PzeBRtKMz+a2AdtPtfL0eIHfh9MkW0+YOj?=
 =?us-ascii?Q?xoA+eDkmUi1Q8AWvQCgtT2qk7vryiliZk79+t18nHV0f2NznrEQVyXQkEw39?=
 =?us-ascii?Q?l+QXyh79N88l9/rs3nxke2HgoGDpkPUggIEoT6WCrqgwwjlfcMw+JhUNZBMk?=
 =?us-ascii?Q?CRumnbWqosCnSN4jDTRET+4oR2dcihw2xqX07HkeC9nU0LbnHOKYCa0P49a6?=
 =?us-ascii?Q?DP2aKqaHVm1SW0movbckE8/RIVAdeBdc92F4s4BXEUr8ETADbj1E+//kyAyp?=
 =?us-ascii?Q?FEM23FmJX3H4riCiP5Bhy/aRjce0Z+IVaINanR1d092QuZ9ioosuX9N418mN?=
 =?us-ascii?Q?/FJezlvDxl/54zsVwhrYXnpQz3yFTG4VJ4JhTY3bW6Ya61M/HHs3KmvleU0u?=
 =?us-ascii?Q?1QPuNZS4oVuOt6PkoCEOdbl8FYx+YgX52zyfIjsyytGlUDC0WvWHo5FixCEA?=
 =?us-ascii?Q?cfbl2aMPDomF+1LFYwd15GioG64YHmpmy5s53zUGzBjOj3cUZb+ja566WOdL?=
 =?us-ascii?Q?0qUZeiHquPj3UfQAYptkpxnU2N1JCDTV3NgXMZiR4GuFm1aM8c+rCX1rcedY?=
 =?us-ascii?Q?9aaeH/g7ba4mBVywNxK/LLGcsfH7oj03T0MqXjLy13h7Zn7ZnNTxrz2xmwUc?=
 =?us-ascii?Q?emBfi5v2iI2QlfESR29NRw7zrGzf0hYZbMtkIDTz5xkYxVjShVDBhyc/whns?=
 =?us-ascii?Q?+hqiTnWgzP51am70w+cqcw4KhtdFE8Np0Xr2W1WBZIkaIExyt5IJdTF3SgoT?=
 =?us-ascii?Q?Pw9wFEXzP5/0hP8jy9LklceeK4/q9S+O07HkfWmnZTHFnHxyRu7iOPP0c7CG?=
 =?us-ascii?Q?XtCU3ZhW18kOThdBx5/YHaNR1fB2w2HBpWvMcG3oaW5nJCFoPAAZgp35kSyQ?=
 =?us-ascii?Q?B2YR6WK7qbLmo0vwaUM6nabFAj1Q7SFUyZLBzWu5Nf6x1nbAlQxeruKyGLzM?=
 =?us-ascii?Q?I+4XbePPf71LdtsnJPDByE8UAQJuFfQ2Avqwwf50Xml/rZQfUflNWlxFl5tC?=
 =?us-ascii?Q?jyw+2hBJpdi+3hkFmZjG0tisW//JWwD7PfwVVBuZoeUn2JoeStaws+1Nny3F?=
 =?us-ascii?Q?9V8DtHf2akTckVlNT+BLCzl2s+/C7xomfP1eWuHA8tYp2BeEV+QwzDAnFNZl?=
 =?us-ascii?Q?GXD8HHULnAU90EPjr6Kb82ndTQcdXgs4WD3BaUkyF1BWGbm3yZUoVCNdlOwv?=
 =?us-ascii?Q?ebK4E2F5EySYn1Bze7QEDdW15ZbrnBsxkyPKJHrlR5hfGqwa1J4izlxgsReV?=
 =?us-ascii?Q?GhADxMGUl9EBSLLgpDmbFAc9F2qHtcTWfApspykOgPPlQJXr/C+BMwoMp0+U?=
 =?us-ascii?Q?5DH1Us+mfLQ+o203Jj89l3QEDPwXZOsd+XK53r11bdFNU/ksLF1fwvmjg4D2?=
 =?us-ascii?Q?eQUqEmXnrRuigi8XrQwVQSwrpxZTWsAWszrP8itvTZYATFmZQ+uFaZ5n6xUO?=
 =?us-ascii?Q?VEmjKFxhnLY7jn645pS1rhnqhLAYVImTDk4KXI3/0cifiyc5guQL07Mgy5sd?=
 =?us-ascii?Q?XoUdaJuKYDwr/bULIYf9+m4tehc77w68egu6iQkYCpKnTzWprhRQsWT86IeD?=
 =?us-ascii?Q?kcTN87m1SW6uUqDEqcMP+5YgrlGX6yD/Sm1IHwciXfgKr2Tf6Hw1IHEEMQCo?=
 =?us-ascii?Q?jS2Ii0wu7Ynoq2LmL8klhMraOTfkEr4//vk56ZGVF7IBU21n4gpYmSP2egWx?=
 =?us-ascii?Q?nRAqHPRSvg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2179415d-d9b8-4d17-a01c-08df54b070fb
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:29.8531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hZ03w1ZPItOSpG1Ke/lr/Rp4OBtmiwbnv2y9xdqVgJOZuhTZX7CutUk+AdQQucNA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB991115

Since commit 6f918e3d95c9 ("platform/x86: dell-smbios-wmi: Use new
buffer-based WMI API"), the WMI core rejects SMBIOS call replies that
are shorter than the request buffer, and the call fails with -ENODATA.
On the Dell XPS 16 Creator Edition, the firmware returns short buffers,
so every SMBIOS call fails.

dell-laptop still registers the mute and mic-mute LEDs and the battery
charge control attributes, because they only depend on their tokens
being present in the DMI table. Every access to them then fails.

Before registering anything, send the keyboard backlight information
request that kbd_init() already sends, and refuse to load if it fails
with -ENODATA. Skip this on machines with quirks, as SMBIOS calls are
presumed to be working on those machines.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/dell/dell-laptop.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/platform/dell/dell-laptop.c
index 514449fa6e05..e1089284c2a5 100644
--- a/drivers/platform/dell/dell-laptop.c
+++ b/drivers/platform/dell/dell-laptop.c
@@ -2480,6 +2480,24 @@ static int __init dell_init(void)
 	/* find if this machine support other functions */
 	dmi_check_system(dell_quirks);
 
+	/* Send a dummy kbd LED info request to make sure SMBIOS calls work. On some
+	 * ARM64 platforms, this may fail, leading to broken devices being
+	 * registered. If it fails with -ENODATA, SMBIOS calls are not working, as
+	 * the return buffer has failed validation.
+	 *
+	 * If the machine has quirks set, we don't need to send the request, as the
+	 * device is presumably known to have SMBIOS calls working. This is also to
+	 * protect against running the dummy SMBIOS call on machines that have the
+	 * kbd_led_not_present quirk set.
+	 */
+	if (!quirks) {
+		dell_fill_request(&buffer, 0, 0, 0, 0);
+		ret = dell_send_request(&buffer,
+					CLASS_KBD_BACKLIGHT, SELECT_KBD_BACKLIGHT);
+		if (ret == -ENODATA)
+			return -ENODEV;
+	}
+
 	ret = platform_driver_register(&platform_driver);
 	if (ret)
 		goto fail_platform_driver;
-- 
2.53.0

