Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682078;
	b=ishvxrO/1Ictfn3AE+y7q+ZsKQ1jFkPpMchjxPBOKNhx4RuEdEF/ziLQLn0TPK7heuJq
	 Yz9XetnhcHyNitN0rHIgRRVY1sQZFU45kcrxHHyssDgB1DQ2zssUk/aFml/8gLCSknTjC
	 aVJqegWPx5stLmJh4yK4wLNlSIS1JDb05Y1hkGEC66zkmIexIrDFIq6+4839Q8PeRLfiz
	 rCTnSQaxQHY4lKTz5w4qVHWPuj0IYs07yz2MzQe7N5OwFdZ4IqGs61Paj8/czj043Uj8b
	 LtztJMKvXSW1cQ0xaPQRojGt8VdGk4G50Pjnn01Kr3qYWxsCnihS21NUm/Xlabiw5KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682078;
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
	bh=gKk3vascc4jdNCvvWbqVBIkQ08kqYvqbC+GRr0Gldno=;
	b=iGvWE+GMWvTMAukMNm0uTz0T1yYHR21/Ma4Z0mSa3QNDeEDrBZGWKPCORiE5CMWH+9pi
	 Qvppo4gCUZ5Vq6T5SxXfHpJIZnmpROaz0vqTJxf8u7jlZB4KaOKZ8HIl9ZgCj/e6R5vyg
	 nXXGg4WA9tWlU2SbPZKngxZ0KB9wZEGVgQmrTOv9xMPcd/uyn6rRzosm6mzfmSYt5ugpg
	 I/CdVl/+NgPZAyTs6N+dWVCPJEIEEvx1XXXO7wp8WsDw5YskOdz1d61/IGjrtcRPK8gof
	 nS8T2QODgUVfn82FxjKrD4cRXEfpkatzdhT5pIZbQNPgtAUYt9srhq5SJJo8KfjyaUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n3E7j+nG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3926A606A334;
	Mon,  7 Dec 2026 22:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3926A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=n3E7j+nG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3BFVfyCPEtTlr7TxH6FehEoAlRwZ4tuguRT/GN3TS0VG58/YGU1SMOUjZTHogMD/olVBSR302r51YWi8aSSs7wABVxE/+E8UwvZqvPsPSOYnXQfYuM6kEF1QjIJldE2wY4o1AzsJsZatG8n7vMnQFnanqcC8IH3T9PBu73lzZZJ8tKKrKx8sqCM83fwaoNgmqWNG07jmPborjd5W2SAT1w+hvpOKjWLmKIP3gtwfuubAfB/uzbch1QV4T2LcAbRdqO0lkYotklGT8OaZ41eC4Qgm7vLctmxl9fcXySdX3yKkgGnJ8JtTxG71/oP3LTl23H6EcfDo7a1lTFhaAmx3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gKk3vascc4jdNCvvWbqVBIkQ08kqYvqbC+GRr0Gldno=;
 b=FvsqLjNYGWBBIC+RUdFFTwpkTsplAVXSRa/sw9kA4+60jDdSceRBeu04fApqo0dlZbsB4k8jJiSaI+ro0OBuPKJi+iUtknyaXbe9eVrJwcWNwPrBhtIp/i/EgpKuqNCE1CeVJX769Ldty9K91wdTL73dmoey5GCurUT9yYpkS3qN9/Ti3wYLLSpjGGkmLRxqXsCzZrhAxTPEp7jgYalqVxletjlvZhwMwWF84wYzX/LUH4o3u+ejw8jEx0CAl32D4jSWUOT/bOzLsgcZIJT+1RjLgzL535mUqGo6eXs6M+cAO+1AjU+K4wDnKgbRYeBJZer80GqB3659rj40S5+ZXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gKk3vascc4jdNCvvWbqVBIkQ08kqYvqbC+GRr0Gldno=;
 b=n3E7j+nG7NavEM1F7SpjGEdxhcKDj31Bdm5rg2orsJHj+buQDxHszLEXRiFGBaK5vbq68McqlgJg6e24w3/q2KJH9Yd32hwNrqkLXR5j7Q5D3YTKkj5WI5OTVZZNXx1U59UmSLA1CZ3kpmAER1FLMzFTQ86aX4ft36IzF7l+YQhpzrjlTr8mEj03HLn85AceG39M0vtZhX7uiO/I1e/TFFxsVuSPUgEeaBopvEcJ+2TLH2fH31Yheq4pOwPdNyF3rWHMOo3FQHUxw4lLJdL9qbar1HXYiFldx1KySxWnAmZllFCW0d528j1MV81bhgOAphqcgp+lihi6WFcXwqse9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:09 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:09 +0000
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
Subject: [PATCH v3 1/9] platform/x86: dell: Make uart-backlight x86 only
Date: Mon,  7 Dec 2026 14:19:41 -0800
Message-ID: <20261207221954.74225-2-bmak@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MN0PR12MB5786:EE_|CY8PR12MB8243:EE_
X-MS-Office365-Filtering-Correlation-Id: 194524f6-2389-4936-6b29-08df54b064d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	x0YDaHkFOAGzL2drCOA7BOdVGpO8tfdvokOArP9/ybPGmhmHOwlFFWhdQHLdavzgO+L6aoVXQooFWxI0/IkNjjNKaVneu1Wuu1fUuBwBHzL3h2rPU7BLQHOMkMsPdpsfpB9rKI394wt0vfs+jUoiDATAeIB+9whsUaZeZsk9xEgzyVUzyRRjazFRU4P34Z25zAEYqjYVoKrVg8hJhOwY8g86fvbZXvJOULKqsdHlWnR4k6gxX3GiKHWSnKXvDHMxyrGeOtrY4g9oyn4qGJnUEGdNm++pr09D838i8bDV4Wr92k/73AeQJRxaWtbZKUBmibtWRL/YZweh8QY/ZF9/m0fRjm76jjlyv2FjvGrwzbTX/+2EGHV7pXQLfGS+1LdSbmmlPFplWl219l1RcJtSbSnyBNZwHnbX18CeM6fBaiHIVa0w75D9h2ANeB27x4qj0lbi3BA1dK89GdyWnLjk1lEU+rCsKr9E1ZUXLxrkavH2cwKkeDCStvCffJ1e6NgPfIyAgSzaglhnGFUP3LPbppQpUMpTOYq8lUIFlfiLOaXbFAhIr+NevCibWt7ZQhAW1PNoAKiIPa/j0ZeePQbqChQxnSZ3nH/c3+qR/pCUhtm88ie1w6e9VguVcFOeg/Uyt1nK/AZdHdEWrhGpaTICsWlMvTjW/EJdYes3Xw6l5zU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZxVXgaPlKzq6Np2WVHs0vKHNgsUXcwU6Kz2k1aCblvk4R+SkbDLs4RfHqkrg?=
 =?us-ascii?Q?e/d/rFwaiZLnYLDqH+0NlNP0jhMoGWakKdsZpyOlKIb85N/nTg+8ubE+KTP4?=
 =?us-ascii?Q?JmGXpLSoeoZIcxC7P0o3W1tzF8hYQ/y6ZJ2UC74VGMC+WXpVNA+SyP4vvA72?=
 =?us-ascii?Q?MxYRHmWbvYojh0nVwUEz0KvHTreVuBUERyuYnrxUPSG6aSy/cKJP8x1s5IbB?=
 =?us-ascii?Q?Tqf+pnx7IR3dkv101ro7AAPVXJnmMV55LPnSYcNOM/KYX4Tavh1P5gqiK/2D?=
 =?us-ascii?Q?tUDbDnXa2cnWPo6XQB3VxhgezLqBsfiulK4XFu52vMns5VFuyYibyF1oAMpy?=
 =?us-ascii?Q?a4+oLK9IqJudOYH9CH/m2BQmCR8GH7uUNFGLlEQSuYASPqXuPPmNlepNnhve?=
 =?us-ascii?Q?XDhtFnneBC+ANvRkqx/GoFCxBq1nWKdZxEtbRaPH9OzeNiV3j7e9Hr7kuKnD?=
 =?us-ascii?Q?R414dhyLHG42HO2rR8Q3msEzEvukXEcBq94X5t+erxuAz1JrIZBq5EuIeLdg?=
 =?us-ascii?Q?30NPx+lHZa1sskwksFZIRjtNAbSG7R2maGDlUFFF4ktze+p3U5cMUEJyQkip?=
 =?us-ascii?Q?YlTI/kdkVHiUqT+vT6XRIGvQnSMppMz9mkPyZ6FYHKVYZbU7PUA5X/LnS324?=
 =?us-ascii?Q?yZVN2mKQIMz6TqgeNem49ReI83JdQ5dpY5PGcFQaBdUD1uaOaUjIaFRFpklG?=
 =?us-ascii?Q?iSWUoXn2Ul+/tDp3WEsi+h261+rihIDaA0rOtP2FoF+x/C1telnzvrFx/5tK?=
 =?us-ascii?Q?Igs0gn8o+b17vDAop9MhXL3pyNFA7E1MOa4Inq/R4U3IPO6XwGUsAzWRPKZa?=
 =?us-ascii?Q?X0ir/la7LGoEYA/St4DZG7B/0kYTy7KChz/bq4lqDF28GxhW2L3yCcJynNQ6?=
 =?us-ascii?Q?Ve0E8akGscNGpKwtcYdYkGu4AXIQ1quieUDAhiTjbsCsSh2EbFJhGuJyhw+1?=
 =?us-ascii?Q?RVVoNR8JcXFuDeSfIzK4DM1ypS9QvGi21fv9UsC5YXFZ4GpIcmthQmolhmTh?=
 =?us-ascii?Q?EQCnu461LHykBF9DoGqRgJb7O7FJJtF3PC0uiy5U7eSYQLcLS4jCRcLDR/YU?=
 =?us-ascii?Q?0/XA4/jnxJJIEZUP6Ek5egN3pPnazhiqQGQLZWdAwh2sFrzU2022aGXCB7GZ?=
 =?us-ascii?Q?Qx3jh1k4RwrNLhnEsmUxw6ZwGmoo08wBHqPgUrtUb5m+5POWlnR1COAlqtrS?=
 =?us-ascii?Q?poUkSS9FuxB9qHCQPrbZvsssi018vQCiJhlCGyFtfC89yCCnRKCIhNy3y779?=
 =?us-ascii?Q?+a3gOJXprk2mJcpHE0EDu87NmP1ySch2wBHN6wJ79szTF6PIPCy2oMZXDqTr?=
 =?us-ascii?Q?46x7MLV2gUmFh82LLJhSULsUtaILCznzWy2BCcUvNEYWM/erVzmcC0PpS+nn?=
 =?us-ascii?Q?XzVQH+VHYgdWu9lsojGTBLm2DxKqhN4kqOHgdENTxjpO2KoO7jI2b9vOvISk?=
 =?us-ascii?Q?3xEO98NnTDvwnRqXIJfRiT4G6Wsz+oSspn+pkHR25vavZCXfkC4G4Ljw/oIk?=
 =?us-ascii?Q?RdNWVKrpsSElkXdMECSVPgnwXPbDMW6Oq8sl/7zqXliChXpKrBmlEu1PjBcr?=
 =?us-ascii?Q?BkYhANjFc6OwizwJ8QLtWp4CxwVvI2daMD7o2wyjsqSlvWUylJV8Ibrhkoi2?=
 =?us-ascii?Q?ZUv1JfK6u0GNLQA8pOj4WN4SogTYL+qrS2cO+67yvjqDqf5tdkhLrU69I68d?=
 =?us-ascii?Q?kbbaoRoiUzR8qr8aBp56anEx8Ba+IIgtvpPwNgPMOk/3ao15?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 194524f6-2389-4936-6b29-08df54b064d0
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:09.4636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RIzp1MAifGzlTDSoncB7TspSw3Mv5YWeMPxZmNnKvsRRNgoyR7MRYg+V9VPrxyeY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

Make dell-uart-backlight x86 only, as it uses some x86 helpers.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/x86/dell/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell/Kconfig
index 9f0016056d7e..4c28d4c008fc 100644
--- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/x86/dell/Kconfig
@@ -188,6 +188,7 @@ config DELL_UART_BACKLIGHT
 	depends on ACPI_VIDEO
 	depends on BACKLIGHT_CLASS_DEVICE
 	depends on SERIAL_DEV_BUS
+	depends on X86
 	help
 	  Say Y here if you want to support Dell AIO UART backlight interface.
 	  The Dell AIO machines released after 2017 come with a UART interface
-- 
2.53.0

