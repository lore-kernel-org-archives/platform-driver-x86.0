Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682092;
	b=1xeaJ/Ycyk0qq+MJBnFbGaV05ofk0YjrOSUibvJUqkD5LDxbVj9Nv01nAgvotCfVejv9
	 GiHN7jzn10mmb5dm8aqQLwqYEJ9boxGR4vPpLBnreLSIwPkuDEtPdlpMRu3E4k7acHGIB
	 oXdxwyW5fo0nL3wYsvFkPnT+J31IZQXmbSkyVt/40m2WBTNO74s4vB2PJqocVj1yvPYoc
	 KoGjWFB0ZhAL03I1MuzuGUpfWXwML8xGsS1b+zj62Bi4adKEUHw6ap1wDP+oI2ak0AFOt
	 /hLqW82gQAXmp2p8FqFa39Qo83UkH+46hMEiqUCEXCBK6KncP77QLq+P0U/b1iC5HQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682092;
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
	bh=iLoQyYanyzUfA+7HwY9nG7g2B7Dj7k15AVRWuU+ddBM=;
	b=aMkdE+SJdJ1+XjTN8u2AmMYtyRKfK9MdFUxfYvzLwdc6KXX0dj0Mh5TiXp1J63vk6/vo
	 2AYE+26pqQ/kOrfRrhc2sv8Vd3CgextCfJlXDZpZvkXi0tcdftHN1D7XyQ5eoQcrh0/o0
	 CruYlJHETVM3BWjg/5eMmdJDLlRPZOFOIZ9SNgN8FAIfVinMHGSzl5H8fT8ioJ5fSynyY
	 BVYOBZa2TKg+DO4CgHD5x202KWfIhiq+wZhl/qj5MnzJp8ItXQjcr8LH/N3bveo5GATKp
	 2h/AxG21J5jaoKFkFKjLxLpKox4FXMVnXL6dvXiHF7ogfzpRIEvkXv9Nti/9ZMVDN2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kZyqSXNB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011065.outbound.protection.outlook.com [52.101.57.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1A6606A691;
	Mon,  7 Dec 2026 22:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1A6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kZyqSXNB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GibZxIGfsC7uGQ4tQolJg7NvJskp+lbeITj+kGve7qkNLbH/G5CK0ro8RsAlVjw8umoMhk+wfJ//De2ZENQBJY8JOsg6AbGeV1ULLplmEybV0nHKcQO083vToThWVbceQemGOxC1bUU21Md6VI8HJdexG9zSOdnFSiaC+24OZ1xbDkx0n2B2uUBUy7RnwZx7AmvMUGl5+nvROdf16n0BibstOUwN7JKYddqaH0vAd2ghTPT4Gx1oMqqlpFiQcwmqjGd/bDFt9k6RFWN0Pb/Xn4VrKhNSKgif/hEIR0ks7OqxfxKS8X73QqcEP3mkug+KiE4Lo3NWobYWZGpcufnVdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iLoQyYanyzUfA+7HwY9nG7g2B7Dj7k15AVRWuU+ddBM=;
 b=WOGAvQJE7V4ocgHKzls+6RgvxTKJeRgwnQHhkSGfqIe8d6Cu2aVe8Z24yisMg2DmU4oXBVDpR5aow+Ja+aQdcxJlYSB61tMZC2DSkZRTJRiC88BFy+sawgL5WTsKnq1W4Uip//bPRUolQBhJySv7mNq7rsQnqWF9Gq8g6TlmrqE4zFJDvBiZ9zcQzoMkf/629tkPUSaYScER77Mr5+qbdHtvSjh2bkuskoRy983L5np8Cu3XYEz6TOcUkdzeW7MZrc2Q0Wk8hBVWHzc6NojtSjehN3uDAtfQOhYY2rp4gOJkEKLSgTz6pu6xvnr102z5Lc8h9Gr7XdZF2LKx2Axc5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iLoQyYanyzUfA+7HwY9nG7g2B7Dj7k15AVRWuU+ddBM=;
 b=kZyqSXNByvNj5e/nk1ZAmuyK1BBO/F40WwSqmQnk0n/UHWmJ4/eoE2vfv/ARM97QhcZDjDgrnzxm3lTOG9Ne/T6TDOZN0nt1oIqYRthqt5JVIuL1Xs3Oj5efdMWbKeFXUG+AH5jNmPXyi4dMIyxl1xKC3XEV5/oNdbZY8VfXuWIwbmafbs2KaMvv/dXuSAJfz349H87RES67YMKvMe5+fsS3udk6QetHMYZZMTkFaeczE4953BXGeTll0MtSdWZ2MLPZsTzlIofygJ3yG4sJpOFOPjsd2dJTi3cyqV5GldOl4wzH0R40rEEA32Zs2sbSrcUtNm8oSjSXBUl0hZOrHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:22 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:22 +0000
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
Subject: [PATCH v3 6/9] platform: dell: Allow DELL_LAPTOP to be arch-independent
Date: Mon,  7 Dec 2026 14:19:46 -0800
Message-ID: <20261207221954.74225-7-bmak@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 68d45856-1859-439a-38c3-08df54b06c78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	YeMNKglIwiREt1431vaeSICInLyZvn+yXLd8DkuBqVJLh8YurL8a7d1O2pCdXlOtAlh96uLtIdjtWa+NzEyOEbddE2wUkyhasvC9sV3QYMQ5yf98OZeZkI2SQt5n0fKmUjurfvwYxRX7YVqrA+1tdfYkKraDgAIY7bOjXnPnP/MjJfKS1frc4Oyvc09mDIWbkNzM2fRNUdTsHg5RKq6j68TdNgouXQZFcMIoTHN4ZPAtdJNu3bnlS2HxKtAf26CrkZGddI345DpxHteewx8Bfp7bfpoB9NdC+pGJAgdYvtaDdLjeLzu9CG9kgKAeEAbifxnDI9ucLO4ajqI/X3GE6GS9vVgNzQ8gT8Q/H35KZOFdMfsZyFzAjg3cQbiUhlOJQhyNdWlMAOQ3kOmPbjCUGIgheV3gadwBT9Y+FlxAmUAnDPyLubOAaJicC5/BikQjNHLpR/x4E/aea8ZbY0fV+cb+vYR3nHunj+BnW7DfbH7RPhWVmDdtZDpL7zjoj6SeRm35MHeIa+48fEkOzaJ2oBF+WgqUV2QYPe0MzwT5de7PEw96M9+XThOMFWih286ZGKzaqmw2BmNtk6OMdGckBR47GZee5ZdaJ+yqI4XnwHQxV9oHr8QnTApWW/JJnu7p3Fp9jdy2MNUfs6khI7Bul66ICSLnOHGE5jTFC0o24C4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?whdPeXW+qOctXE83auYGb8ERLH7UwIEV48K642eCgkuARLTj/KYJA30XkDWN?=
 =?us-ascii?Q?suux/Oq5cv1LY/YL2FEkRc4i8lps7awbpB3YaWVRc93K3MKnb5qgSRHzU27V?=
 =?us-ascii?Q?DC0zq/YhluVcoI6cR5umRsRDL1ealZ7HRjRn33leHEyuYpKdIFxbxwq6sHVV?=
 =?us-ascii?Q?6bnA2ohT2mqrrTo2nt5sqelYMGYg9ljoKLN75h5i/bpPlsXjtBePf005g+Xm?=
 =?us-ascii?Q?Cx9KnpVjwaJGrWohXGsSlUrYIVEtINWe8Bgr6oc3F5n36qKBWGtZ3aziUZ6o?=
 =?us-ascii?Q?Stppb0ZLcafuCC51BNp5PyhE8p3RP+yP8/1IkY9sEIG20ia/iQ2n1pVfDSkB?=
 =?us-ascii?Q?ihJr7Ge+IF4FoqWnOsjHhxcZZ2o0I0i5V1DLPhn1MbyGXwBI1xOYaTFK69Jd?=
 =?us-ascii?Q?xmZabl3Eyt0EXR5LkZsEu3/o8GnzdoAJxdQjekkIUIuALpIlAILVd0Yo2LJO?=
 =?us-ascii?Q?Z0+9XEyHoxtlaIUws5DplJctFcgudeyFWf/wV3p9PzVXzvrnKq8U1zyBNHYu?=
 =?us-ascii?Q?4bZsjPVGKwkmPFI1s1gqprBBe/XgDLOtaLpko5XL5UiNjvB/zXOZWaScranQ?=
 =?us-ascii?Q?kUYhvNDf39BZ37oDGspAQIbQZMusOPsPH4GWYh6pJ8eE2gA2IQ0p4SsNhdky?=
 =?us-ascii?Q?oYsnQcasE+8ly0JTCx6BsoBpDw49/rkMU/qcU1EkrHcNp8O/j5ActWRcyykY?=
 =?us-ascii?Q?y3biUJoWL0heAT941LdK1H7COdymIDGHlf/XnrKJTLibop7H3BNlRDgqXlW/?=
 =?us-ascii?Q?YxBvmYPFbTHWD82CkLOiLK+fskLX9QHxUvbTsKg66diUqBZeXX/n8KeYh5sd?=
 =?us-ascii?Q?xUeS2GQEd25wxmhD4JG0GFQvMOz/XNREHdeTnKX+OBKrejy0gZ1xz2YMuRzd?=
 =?us-ascii?Q?PBqvopSh8Ae4hZKhJGXyQclMotsvff+8MDci4rouMQe6BaZbd2CD4TeWyDlC?=
 =?us-ascii?Q?3B3F2QG19B5ATNhBwLoDeiyCZfpe8uf068mDJmjuTuoDLmKSco3PMYzrOSvo?=
 =?us-ascii?Q?RuvIXP3+mfCF8eHyacSds1eP3RKH4wgnJZfBSiopRdyz3bZ7sbLZHrJp+01H?=
 =?us-ascii?Q?DbshRCaH2nIgZlwgbfqVSc1EXfdEQK7Vjn3mpEvfCYNXfVac7qBqBJQ5qtT/?=
 =?us-ascii?Q?faAI0VifwlQoad1QT1O8FdcitMjmj5DPf33vzAf0OYkMG+/BQsVCOGFtZzTa?=
 =?us-ascii?Q?vSXxUwF2eAhd7IjTnaIIo0xXLIph5y6CqK77YYMOVw1olGfGl+Or/lv3ApYw?=
 =?us-ascii?Q?due/2LzKjSZ8X/UZfYcBamPWbZcWrjhN7Rh2003w3bbIpkDsJ/nXwj9nXn6R?=
 =?us-ascii?Q?M+JRerVvCuJYnH7HnV+omRwkdLV9yyLW4wG6Gq3RtrOoDSNPFzrISpvOdOo7?=
 =?us-ascii?Q?x/hb0qVDmCfYGXKl967vsMEA2JU4sVd9AzGGGvHV7cOm/PzNVquac3lkL3o0?=
 =?us-ascii?Q?xZnxI3WzuBJizIFkEYf1Pb/fs/MnwYFlHrBfIGoEAdEkJH/dUxg+w62ga/EC?=
 =?us-ascii?Q?rsbJpEmjvqKtTcU4itce2vMBnUyUHmdhVTANV/Gqg6nG525SsyA1JwZJCexF?=
 =?us-ascii?Q?x/GTXEb+qyr+lSzxXUTa4Q8ldw8yOoq7NuRN97zHCI644WJhuewm6zPEseoR?=
 =?us-ascii?Q?0MBBQ7EPXDRp2kPdk5RV18dvqW2JPD2Uxb+ItGAyn3WKY1suNE2GAZGyHUDO?=
 =?us-ascii?Q?o1uDavkxDia5mnYNuxR2y7rsHHxZS5EA/X87ccdBoha7kR1S?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68d45856-1859-439a-38c3-08df54b06c78
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:22.2820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: piyvWw/qcb91WTw/asgcCFh9dcy2aSZ7Bzp1/hf7gjmv8gZk/UnFQE+xoDS3lhNm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

The i8042 uses in dell-laptop (touchpad LED and rfkill event fallback)
are now compiled out when SERIO_I8042 is disabled, so the hard
dependency is no longer needed. Relax it to be an optional dependency,
which allows building dell-laptop on architectures without an i8042
controller, such as ARM64.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/dell/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/dell/Kconfig b/drivers/platform/dell/Kconfig
index 7030f817b6af..0223e2373508 100644
--- a/drivers/platform/dell/Kconfig
+++ b/drivers/platform/dell/Kconfig
@@ -77,7 +77,7 @@ config DELL_LAPTOP
 	depends on ACPI_VIDEO || ACPI_VIDEO = n
 	depends on RFKILL || RFKILL = n
 	depends on DELL_WMI || DELL_WMI = n
-	depends on SERIO_I8042
+	depends on SERIO_I8042 || SERIO_I8042 = n
 	depends on DELL_SMBIOS
 	select POWER_SUPPLY
 	select LEDS_CLASS
-- 
2.53.0

