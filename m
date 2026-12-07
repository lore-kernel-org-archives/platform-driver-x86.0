Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682089;
	b=Q1uWUDF/uAIfxjF+mUmNJ9gA+qxYt+x9pwOKrfLptp8epgMaOgLCTL7posMULiYFppoF
	 sSUADeLaAwQO5IsHNj969y6MeJLaBFmHGcRwcA/xrNc5bpG/21aEsb5sbul7BY33nWwgQ
	 jG6FG+u0EVUyUdLBJV+o76WTufsvQWwjKECrwjLAw7rhzcGVA28HaP6hUGp0JrHgz5ovv
	 jum/jQJkW3e3WyaMYx2LFjbKFAY+uq9AiIY8gsGOdoWsCZekuxxmscWlJFysp92tMxnrz
	 1kXUfzvwBeYEfZndZuJOiuaZMDYQgAcG26K0YNObkM+hQd5MEbOPdK9gijBUc0gDqJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682089;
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
	bh=CEuUqEpgS5a0Us45lFWTVnNuj6IQc7+0kB04ZvoGIDI=;
	b=Bv0kyipHypgnkECsDMRFpi1vTXrFhheuzFtWQRXzoctjpXm8NMtxfhjOQ0YtxBss6f0c
	 LKD7dqrU/CMoHyjDPqOZbKk3JeWgGnm5EB1jAEQAoq0If2jejeH9BRRRXOj32wGXZT5oE
	 cN0FiZmqLb/ETQ9qnbmFaHVrTGfXpnGKmN1seDBOIdT7bbO/F0DDE9wLy4YyT6q7+mi0D
	 o5qOtMiYEkxegVt/a98SwRoODeyvHUVwA3IXG3d1iJyekFi5yLKs8zcj2b0PK+9HuHZCS
	 f6sdqJPKI426cg5qxB0Pej4usvVe2Ax9EpgPciuh0UmyJ6fCb41MiYlIoAzxWWI37dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BNFPHzgg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.25
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF77606A336;
	Mon,  7 Dec 2026 22:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF77606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BNFPHzgg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZAcfObIKkRkgnuQrKLxYAQ3vS9oJjcn3en9zDjrPulAvReIHjfHWcpZNk0u/yjgVw5yafsmm31PwbQ2lpXOuxvOITyWP/N3Zjh0SJy3uY6W03MbSdwD5NMl+S6LzpVr09yfZm9PFZnagPXJAqQE5ObFuXPfo5DB2vb1hQBofvVc6DM6bY/14noi0KNqQUSoKU9/JfQ5IV6zo7Lt+MObv54g3krkGiH8nDNlDDmmxtv/z7x19dThHgl3Wde2N9yU9XzyObcHzUbki8IEwVIX5fTJAHFBjxHxhC7juw5+AhKxxqJu6ob3SWzw1f68xPYMCziMojD+ZFxoM5+swpszFdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CEuUqEpgS5a0Us45lFWTVnNuj6IQc7+0kB04ZvoGIDI=;
 b=RY+BgpYwn68Bl7OUl3z+w+Xx60FhN62+dICKvUW+SNdxcoQ5tM7nbhkMsZWoJZdn5/oITbklnfFjjYvw7PZfk7ev6BcIyq+cutHkmq9ZWXn0shRSZmcmtEgJd1wr4759AE4ie9RhaApritiB0XUdwFgx43312hTHPVNxKE16dc6v578uTLm0r2LQIU4QJV54RpDO4h+UJlmzzuFRk4rPM2Eym675nHkSRIg2PGorSKPgkMkKlMVgr48BoDYYVvBauPlhq25MV4LZ1SwQEY2/ZXUpLxMCmn/sBr6s14l3bJUpXhMrlS6WFlcrvW6wb3aq9MepDK+0V5pjpu+pNGbShQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CEuUqEpgS5a0Us45lFWTVnNuj6IQc7+0kB04ZvoGIDI=;
 b=BNFPHzggcY+XRV9+AKDArcG4NlOY12JSdUdBl3/PNxCdMVXMuLIE/UKDlakQLSGAvy33zCePJBlb6iUZczArGmT1yYSzvJVgkJgeR+X9EOp/SnMiIaInroo36TZqWXHvkeEtkeCebZEmMrkBPlrKBd4XwpvFLxMwWZQrA9FTErMFtGx6DO1Z3dYWahq3AW+KTctXHGaDD3uOhdRUhmwFrH/TmEH/vldiZAp6lRfBMBZF1KJ5YpyJJf3BnmcZTUSl8TL3/SGDvvzt9+QJnxJHwuz8COvJvF8cZyGCKN4XQ0Yg4hLqGXZ+3bH2oJ34x6Q7uk2KpOI3n3LZZiUILqS3Uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by SA3PR12MB991115.namprd12.prod.outlook.com (2603:10b6:806:515::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:25 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:25 +0000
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
Subject: [PATCH v3 7/9] platform: dell: smbios-wmi: Fix probe on RTX Spark
Date: Mon,  7 Dec 2026 14:19:47 -0800
Message-ID: <20261207221954.74225-8-bmak@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 4c7f1f40-5244-4a09-a1a1-08df54b06e5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	e0WavSnubWB0wu+JZ4K4yGNtYnxmxDCdE7qbr6Cbs+rfsLhFWrhQGleQcsajqR/NKOgI1u5o5Dr99kqcj8dG33YQbzDAi/QVZWqtly5pfekS2n+yDgBsKjPgYzkeJ18x6A6c2mxZrrCxyvYsLJ2IsxGV1D2WzyDFIt50pGtC6yf/xGCoN4bmB/IXrzvHkf6MAHgdiZ0BEuOaKJWvmh7t9uuZOtkvpCDIosOLHbZSYv7MPqUlJk06g7eAGmVz7k4ebOJqjLzeBh/B2TYn/VIZnXjfNsvkYk6DVtD/m8rhbQbWCUITMw+slFLny99JC6OyySJ74FBDdwMDPUoOfNPlJ71ObBC9XF6qfjPQgez5aW79VqtNoB/a628dYvgLWjaa9wzwQguTSHgsgRlFwa2JeCkfihmD4JGWVHGBM2+HZimY2FBO8+E3RZCxxJ9YVnweX2TbIXB0HDeWfWp+0gNrYpiL0XTBpLBdcNbOO8pH5rIwHlWTUXxSjqDeHpzRmNqCEpGc0i7DbX4BPDHF1sKC3J9m04QFX+B6DuzBw0v2oNd6WG3EBL1t9Kyq1IyDJbUO5NZqPNimhqUZ1dcU2iFpVpgnaVDEc9T2EfYN1eMyMcZV8dacxVufZIujqVT69B7VMK4a/IN/otAktUKQcCfuMn38oPmmb90xmIUT9qJjYmo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IGonYtkPzeN7Hnu6xLL/ouhCwr+cBmUQnI0WlyRgGVYNTXO5FjcaXt/UF9po?=
 =?us-ascii?Q?DRtJqV1PG2s49SPvOlllcd/1lWPgojuyQjXEmKO2m8vflYe0VEuSxXO+KXy4?=
 =?us-ascii?Q?GFonr409cxAM7+OMTcFCUPnp8k+s7Q5ZnKuRJpb4HOzyr/AYV5p5N0xhvZq8?=
 =?us-ascii?Q?pnUYTfwg49HjhDrQEVWEg/AtAAiqMf8QAoEJj1swvngzIwiIUqZHKIZwbXLd?=
 =?us-ascii?Q?ZTG2nD4V/3ZU+76sgySHsBkIPMRNUcJXMI5clZmIDxgFrWowmG4SEG5g3Qee?=
 =?us-ascii?Q?nkL68tsG+uLxmHsNNLsjNW1G+PLQZkwNfr93FDejPHVH4BDgSVgPfoAC8KkE?=
 =?us-ascii?Q?3q7ByUZJB1qe0/4jUyF8AcMO0KIGzKlIeh275CRrY2oBT/2p13QwAGs9w8TX?=
 =?us-ascii?Q?/Agz8NuCBdW09tcMiSNqFc41iKg3bLQleNbxv4aB7NTHac3P0tFW5WWL2Jxb?=
 =?us-ascii?Q?CKr1UjmIxGn9cWt9/0gG34340xz6fhN/kzi1eqhxMWrRj5cLoAEeAYm06Gsm?=
 =?us-ascii?Q?MJKYwIoZK6OV+26umwOXZbJVD7skFd8g70cvsMC3vMJjDxQjtMRylDvhXv8X?=
 =?us-ascii?Q?r0J6OD81AyK5Z3gINxezQ0EJpCrzFpqr8qkXpP/5/VbTFiLmnAF9W18RlIxr?=
 =?us-ascii?Q?Iz6yx4DmK6eSLSnzE1yf2G72WLIqQdCj0mTqKFv5vPContzgpUrNtkb7miyr?=
 =?us-ascii?Q?TrKW2lksVWsZmhm9hANaPF9/wtMM8rnQTQFGAi6TBchD6N3KrTyvt8Kk5A4W?=
 =?us-ascii?Q?UMOkT7nX7pAC717UzcN2XWTDtYskd8D1KUbD6Xvtz24piavLayYaEAjdF3gQ?=
 =?us-ascii?Q?rUNl9hQoB/mYVkp7HW5sM8rDF4GLMN4SBQDclJEBJxv3HnS1KNEdThoRCO89?=
 =?us-ascii?Q?oQR35dlsP4JF8Xbevm7fIQ/lxWnUs7rFr85M25NWfZM1o+N3gBXpEwGuFbgu?=
 =?us-ascii?Q?RjW8Iw6MCQJCmIyr4XwcNN9aXCA75Dj6KfakHa0q4Gdp/zUqXerfX2yw5cCt?=
 =?us-ascii?Q?SOmdmacooGLjcV8DriHYw80ocqez9bORN1TnxMlaYPRFuHf+kWj4YOoDr4x3?=
 =?us-ascii?Q?THSq4taocpuSiaboKftiservbmSMIGbgXXAhXFzkCXGZL4O+rc8xDbP+p1co?=
 =?us-ascii?Q?4kO6ZRUtrYOSqMKzcOqXJ9tbWvzzj8O4An9MRLVvunsieq2LhLop1UAMLb5T?=
 =?us-ascii?Q?SUbZNEFpoHnl06FSODmNaMwLg2jZDf+YTIINm21kF16tlWaGgCZKGnGOtLYS?=
 =?us-ascii?Q?VvqT1gq8vv5XDALUPEEwcG6rSR4vy6L8EEsipyrVoT0dWFBjJD8wUu/epbTH?=
 =?us-ascii?Q?lFHdQFg/kWEN8uMIQFgG6d93/HQa2W1rKyd72tna4ErXFHlXzU7qPs6bjzr9?=
 =?us-ascii?Q?jgCQ8KBW2hCba6+x47euQZJ9nG8lI3X8Sz8QGfvlTrN027rX0YbCXOvnBReA?=
 =?us-ascii?Q?0XaPw/FfmUz1r1bGsoCTxJ9qqLx/FZML6KtzVJdK9hvVk3EeX4VRv+8wqLqC?=
 =?us-ascii?Q?kgWQeiitoOLE1RufD/tizNBqnY0fmZ18tiK/PGMJ2ybgsHu0XIC9X58DPoRr?=
 =?us-ascii?Q?z8eopCOb6nnC2ixgDfvoGzVTSgSEUrSr8tR6QWBP2CXq1ylNidhTqpjWq3c5?=
 =?us-ascii?Q?ARd0MCDp4dyPPsiEcNhdZ5rHC/Y09rBPKm4yg+kRokuIqthFbB39by9TLkBt?=
 =?us-ascii?Q?VzdI2FLp2WXdd2TBClWZ/snOkeYh9rFzkb42OtkopBFpG3/QV0BbUAN/inRx?=
 =?us-ascii?Q?CYhG8c9gog=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c7f1f40-5244-4a09-a1a1-08df54b06e5b
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:25.4749
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7qUsN9L+2gCmMMvWG08MasUBVvobr28iriWYBSKhoTdqMs8FHwa5Db0CKsXbyww9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB991115

dell-smbios-wmi fails to probe on RTX Spark due to a hardcoded SMBIOS
handle (0xB100) of type 0xB1 (misc BIOS flags) that is numbered
differently on Dell RTX Spark laptops. Remove the hardcoding of the
SMBIOS handle (0xB100) and only match on the type (0xB1).

This fixes dell-smbios-wmi probe on Dell RTX Spark laptops.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/dell/dell-smbios-wmi.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/platform/dell/dell-smbios-wmi.c b/drivers/platform/dell/dell-smbios-wmi.c
index 7a5c6d7730ab..d6353c9ea485 100644
--- a/drivers/platform/dell/dell-smbios-wmi.c
+++ b/drivers/platform/dell/dell-smbios-wmi.c
@@ -281,8 +281,6 @@ static void parse_b1_table(const struct dmi_header *dm)
 	/* 4 bytes header, 8 bytes flags */
 	if (dm->length < 12)
 		return;
-	if (dm->handle != 0xb100)
-		return;
 	if ((flags->flags0 & FLAG_HAS_ACPI_WMI))
 		wmi_supported = 1;
 }
-- 
2.53.0

