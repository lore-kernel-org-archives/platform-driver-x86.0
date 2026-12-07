Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682081;
	b=Inaaewsf5pA4LymEpQvTKGcPNRGqXizycjHKAbdS/JtIU+EB6dM8DA3yJR3rZbfD2m72
	 hbMUCCMdnx5FuxPzgPZZJpi3krdUuAfK9oCB5xnHORTqN7ZVVwg8FvdCg4bm4KwM/nkpN
	 x2xDWayD+tIJ62h1DOdzHFHjODeie3gTHZIxXZLQ/a53RckIVQClVFVwAoTOC5KpWUQpj
	 6e55KXXdpnaIzeI5H5fa4NzPVSvgtleI5ZT2h3p5iDrQ/c1UWzLLEBxszlB9ThF47GuiU
	 OZ2NSx6ZkslL/PWRAq62MtkZ/hGHMYLC3OG3Afl3vF3oG31SjxKXiUtuq8wNKMwc/hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682081;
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
	bh=D8QEU/6X658WLga6kV95V6Ol5bf66JBg6n/Htl4bG08=;
	b=XbH7zHeKHsHzxLa223g6jUxf6h6b6exi/CNPJxs3WQdN0fTPbV6B6V25m4zLdUt+kO2z
	 Qq+07oI9bfvhnCzdzVmGvXbnsAFrdYQh3juESSxpbeQtXunfYiKAC6e2MYYBqi21hniuV
	 fyKFaErvMBTePvKDipExPoY0CnAwYwX6/1djYDsLthhwRwWAYTlbr8+N0tJ6sw/oI1+fy
	 vInMUmtxeaQjPxtSGA8DK6rkzcm5ZUiagQsSuKCTcsOkwYImmzKZmrDyeqMJfPltH7gNq
	 inTwD/r6ubU0JcPiWKjXQdf0RwzPxUtGdbUVD3dJY4W3j86wKDYZ1BDgndPloYoJcNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=efc8G7UO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47A0606A687;
	Mon,  7 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E47A0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=efc8G7UO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cUqutYw1FPwpq1JNXa62gbDaZqAYB+hbcISceus4NIVoh40R/KF04Z0Ber9qtEDozfMHUL7a5TuBRsEx9y+Z8MvecyRb5U7zXQhRpaRn1PNYtS6XWTBnjsPhln0NSOMkuA9ivkGyW8Q5pbyq5mPbWMbzzFgt9IVfbd71fHoMFU6NKw5jTFpWacVsEiL1oR0TbsA/m2zEAhxUAE9OzDMlMlpkcitySzqP7ng9QkD1lfw/U4cVu8yCoIfqmBgIushrmADa6wmbqmOu0oioODaTbNnw5aQ8kbt/URqZnV0DZaCIdF+GAuhs405es20l+XovM++V3IVmolTAqNnYigBHng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D8QEU/6X658WLga6kV95V6Ol5bf66JBg6n/Htl4bG08=;
 b=GGRjz3ZCIp8dzDgMWzumk9VhqJ0sWfiHAwtv/7WhzWWypieS6lk/GbMOwhsDQsbzbgkozs683UrL5m2mPfO4eQNkZMvUbpGn9H1N6IU4Nrcfiablq5yHjKYazpd/3q5fmgNQpBhzxLCDeKO4uYJ7VOhiiv8q7LYH4prsulrb3mf9/hEE9ZAIvyPzCYHFmA06VKWxcmEgehCTNEUkRZoC29gOQRinS6HVtTeGIi+EMdp55S/eGRpwmurobbvQqET/FAjK+JIzC9AZMyO1JMnHVz7TLem3ZKA3UEreNZFFRhTva8aLjNRpLD93WnnIqCZEQxCp91vVICs6sCJz0TXIFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D8QEU/6X658WLga6kV95V6Ol5bf66JBg6n/Htl4bG08=;
 b=efc8G7UORTVcHcVtf2DfcKuuQGk0W/mD862mX5u4HoEZ1TQJIGOKjujf1YF+1V0i6sHe+duBpfdAdYhfbZJJhi+KBbqXtb0gNQyXiYI2NV6aApJlw9wwtwoiVwM/S08wL2txgqXgyFexeeMbES4T3aDTdmb5n8X2eFrMhTn958HvL2Fhv3WmlvSqpc2JDFeRU7g2wrFkIANelwEQCHrzxAAxz4330QHmCPozZlWE2/4v6QcIdFsw5qQYP4R3uYffMqTc2gliMQd47J0/JgK8HsnagXbMFtL6UJlZnUNqq6jPKK/yF0/Xni1s5GEHPZNZNH8FMbvzF/LTHDJwelUftA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:17 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:16 +0000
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
Subject: [PATCH v3 4/9] MAINTAINERS: Add Dell platform drivers entry
Date: Mon,  7 Dec 2026 14:19:44 -0800
Message-ID: <20261207221954.74225-5-bmak@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 37effe26-728c-46dd-5c50-08df54b0691b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	BNMJGTCef/F+dFWNTtY5cK8ODy2aBISkv8WnAuBVwA2pyPSOqqdOJg1nJf1aBA1DnJWiJX6JK2piNM9borjoZap2u+g8iY2k9+GIhFWiV1dNYl40hMcxZBCTFY85p6OmAX2n5uCA1L16eYsQ+iDXvOrMfZHhwO1VNlBFnnuDpoRvW7KLHYiJDUCxl0d+LQfPVKlIoD3W4UuCl6SWtvtWwRbyXK4yHNME0zLJ3w20iPhuGT5aYK+pwzLzZJTVIq24KlscAoNSbXPkzY5VwXdYPn9jDdy27z8c6SqOoRdp7UjAbKzUfK6HE9J5ApLez27GYf1YJ3A1Yn2dgNUpRMkdj2f88OWdgsb/P5hftBtB8nYonNmjikbVfYlTe74wFn8vO+5+2rWKjYfvHf6yJLcXUweQuOwdGl/ujTn1gtha1m8ro8R2CQ5TmCwl4MuvjB4pFGMVPB8WiK1bR/tWR8rA4sethHh5jAhDuauhbFjEXPkcQZ3c1is93pdQvhariPRmPv2WTF10cYgQ5xrMb9I1928FDCK3C/sKdiKNwMOauDpnmHHPQehZ37tjB4oZ3lpuWYNgjiBxnxpfNeT9d811bxgHfcjsV/cuaJsgFtZvDJs9VCjqCnSSNqDoRkJMYRhtf87Q/x/hcj8wUMGKd+XWWApk25hQpgnCTJrgrheQuMc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NTuflCz84G3Y14k6BedgH6pza9Y0dt+jR+L8R/Qd6n0fYQtn0inUp8sCax0h?=
 =?us-ascii?Q?0G2E9G9ygSB2Xcx1jS+OniMtOd8QEIw33l1fMTG/wfwV0dC8ZBjzKUrMxRob?=
 =?us-ascii?Q?Hbr9viDVosLIhprHutVS9cQxAuKiHIGZefWk6ZrHhmy7E6G2GQBGei1EGDTz?=
 =?us-ascii?Q?hhnXO+w7JXM5siJeyGAE4UZ+lOtBMn1Gcv4QvGcilB7V8o3MOqDTNKWEu1QJ?=
 =?us-ascii?Q?/uX3SjHy2xW3v1VzIZXWgODv5FaFxzK0OdlBfdslBv8TwWxLoxUeRYWNrjYO?=
 =?us-ascii?Q?/JFKVGFGjVXuw94HcYP4R9kWhFb3hDmC1UgE0qXUaH4pioWsjHszK1TMdN7w?=
 =?us-ascii?Q?u+MiMEpwYZPwbTtVi72fpCMrUIychlRUdjNPUxFfAot3/Kge79SKCturwTL0?=
 =?us-ascii?Q?2T2hhwgN8J5LySKwGKs7ilSziZsjh4XWuYweJVxr+WxN5DstjxU2pvaKj16/?=
 =?us-ascii?Q?CIR3UlugLuRpeT306q36/5aiYRjPLkSoQU/Acs4YsVMqMaGKU0uSbqv+Kizd?=
 =?us-ascii?Q?Nqj/nPdMaDdHbb4SARpDpM+kRhmWB45zl3xW8MN8bd+2AMAWL2W9e3kZH+zP?=
 =?us-ascii?Q?skDCyr/vwjxt6smHNC0/fKxWLcrvLHzTgAFwjNg89voUUbk+0EIU0v17cK99?=
 =?us-ascii?Q?HtAtc4MfUD9aKX9wYznMSCIOIL72UIIIdUhGEhc1fscMD41T8ZX9igcjV9V+?=
 =?us-ascii?Q?DRvPzLcIF5yRjvp4GidNhgNNANXfgF4NELNi4HaiZkqPGaKjcm7VLJSortiV?=
 =?us-ascii?Q?pa9VQqf4y7Q4XnPTL2bMjuzC3RHF0P3324lj/KODwHwpyCCTJ3SYOPC1CUKJ?=
 =?us-ascii?Q?/kGFDJ91XzSZQgGn/rOGqVzeffLRojIHd/jjll58bSQAMmL1gBDBzqB7V7Wm?=
 =?us-ascii?Q?qhO6eRl9mHadV9nodjl1A8mTBxGZBeQV+vftKCoJH2lzyh1zWwq9gGZj6zt5?=
 =?us-ascii?Q?XPTAMfitVU96Ff5T9LwUlwBAO6YuJMAm4VoMpdI2mkNIP2J5sELhu+Zno/X8?=
 =?us-ascii?Q?UihixJWhU9IzlFUClkhLQJaoq7xLTEVTLMAtB21LA0t0gvDwoBdBCUTJzs54?=
 =?us-ascii?Q?kBbtsds8JCjte4Zgwie75WT2Z6WefaPz4RCPU/CaaZKcDeePBbFK1Tsaagd+?=
 =?us-ascii?Q?h8kHjCAMMEHGpotijjBz51uNIM0O/L9jTEe2KGqyy8PqAWzVBTxtuuOsAjH0?=
 =?us-ascii?Q?LA51uA0eYgZwlF3e14QPkYFCCfY2Z1sA5Es5WSRR6nYbszD57MaAl8NwJ2RY?=
 =?us-ascii?Q?bpz0ajTUXeLZLM0ZJ1sRJXceCprsCDuE1OozaiY4TbyzVQf/Lul0BMTcuDzH?=
 =?us-ascii?Q?O0rxbhG8KunGb2PDTFW/LTA0kQ8g2btosovYTjs5Y4n9DjbkupEW46qxJypI?=
 =?us-ascii?Q?JY5BfEdFa+elGIVwmZtJW5Ke5kL5pp0Wu6bnB8XM71hDCOgeSrAazIcp0GLJ?=
 =?us-ascii?Q?oahlmo+YE///cXq1qHzVhGkCgxUUfU2vGXK5Yv5m0zkZUH4W/bqmIquCDkRd?=
 =?us-ascii?Q?KIn7DpByIftlr9/m0HzBCBvZ+2QNhh9CjvDfe80ZJwcHOH8JruCQ1H4emFsb?=
 =?us-ascii?Q?yk365O+oRsW0uU021oIysC1wkb5fC1/G1uTAQBm+nNb3CgJ5WnY1G9Pt6QC+?=
 =?us-ascii?Q?e/sxirN+wo8qgwj7B+3CX58MfEZalbvmNQ1iYdQMFFCbLVRCX51EsSiP4Ub5?=
 =?us-ascii?Q?e67Z2tRdf8juBR94sVjVQ+boy8gBhUMSzRXjFoqwVY+pWJZH?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37effe26-728c-46dd-5c50-08df54b0691b
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:16.8278
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jxbUjCS1Wo0AKM03pwPUNdR7d33+vY/rAf83AsgJqUOwq+IIadWKmjhVURLK4Pnz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

Add an entry for the now-moved Dell platform drivers, so that misc files
like the Kconfig and Makefile are covered.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2cdb876fd2f4..59f87d351989 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7477,6 +7477,12 @@ L:	platform-driver-x86@vger.kernel.org
 S:	Maintained
 F:	drivers/platform/dell/dell-pc.c
 
+DELL PLATFORM DRIVERS
+L:	Dell.Client.Kernel@dell.com
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	drivers/platform/dell/
+
 DELL REMOTE BIOS UPDATE DRIVER
 M:	Stuart Hayes <stuart.w.hayes@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
-- 
2.53.0

