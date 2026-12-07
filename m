Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682078;
	b=imY943IEsNawkUMm759g7H3Mvi1dmMYvGAF2sNYy39k5v4miYiHLhBTH5Du98z2HKbk2
	 lgT/5losdm0wouA0NTeu9bAyVvp65Dj/g7I8GvZs5ajAkMuxOMFckjONOLHQbmjzPPcO+
	 T4l3fjAHidj6A6IFLStbRF/ekSrP/XzahgCXCTtnjFDMqvvHH2QS20CQjgq3AhvnfVljb
	 lZKrGKYXpbsEz3R7soKNmaom+QA4ylxDfguhNbwcJ1wTCYt/SSVx+nJO/UEdSBcganmJT
	 7XhOxeM/l9cj8BmuAqeiiByx7m6uonEs+JNGUhpNOBRzYPgiuza5ddiNC/zVcHYiJcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682078;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=FzYImVFPRgqLrvzrzWSewfVnuyb/mVtW9Zd7FzZnY4Y=;
	b=IVKvPJMeVUtfP4BEn+UdZh54dDhgyMjJ+CsriyjhpPdh5bdwlYjrqIYu1DlA7ToX+d1q
	 03NEU/h8i6T82HFK/SBMagCGY/l18Zcw+PxkmAKaYSu2UUNASMJzHOju1J3s+X56rEYR9
	 ElvWsdun6uUzsgSeRe679GdxHi0Yk7tO3vnW3VeZO/xH+bIfVGi4hcXrskC9ngVJE1093
	 keUh+cKPL0rxJFgyx3oxml0u4QX9NLFnc5nddLNcTC+ptTU9iCA+wxm8Wx6lrD34AU8On
	 IPev3dmcbMWMk9pl5jxPgXVfQub0hKEsMK4XDSZOW+A23j1G191CDw7nlKtEMyA0WWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=npRQ5wXq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.60
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010060.outbound.protection.outlook.com [52.101.56.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F92606A31D;
	Mon,  7 Dec 2026 22:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=npRQ5wXq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u6Eo9hDjIe9TM+aUaeFJfkbton7TlR4dgr0SL77/5hcIB0g4uzL9IcEHXJ6vvW5jF6v6aW7mFGMNVs0sRDF9CjBzGEvVzH5BurMnm3ZRJav0r6WR0L0x1seTTI8Mq5Nsa6fB3PCye0rMCwl+0lZ7MyWHnLrg/JCh5M16E4stEuj1RX5SnHGLtthv5FmRJi7eWQJHh0Pv+9uREew607t3APvrBcvz+2dcleEzfxrEeqqj63PVmGAjNN3t2nzkEx/NIvvgGJjbXHKcc8WyAvdw7yQo7xi0LFzZmR/rCyfoSiB+kXd2D5IQWDWaoWq3Q4vZ0Vh83+enAh/JCT0HOFZBWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FzYImVFPRgqLrvzrzWSewfVnuyb/mVtW9Zd7FzZnY4Y=;
 b=KKtjEpLnUDA+54BDFuhZKE8qd5AwMAZ8eiHf6p7TACdpNRIHZSE5B98lKuNbNBaOS4tEF9KDslSDPMUsKUUu6+9Rhti25gj6jVaifUEA7r46QVsvVNTEsNQSjq1WtSQnu5snSycv6E07AoXPqFs9c7ftxNvudBWzf3TONdiUNj0LtEog4JBi/1eB4LLRc9U7A+WcqudTAKQNOy/EwQye4C8V/o4xO2DOp0EfP8G5eCnNrb6GJe7hjXZduoTq1OyN1fYziaeVBP5Gz3PJjy8bs04/l6OUhDcoWkgDfgYG/Q6N2s5tHn2pAAJ+bKIiv6QR1hrGmvhVW0vsIFBYLE4Eog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FzYImVFPRgqLrvzrzWSewfVnuyb/mVtW9Zd7FzZnY4Y=;
 b=npRQ5wXqfTd8doqDpalJeLSTfynb+ANk2xivphqsR6866TOt2tk2LidaxFbpjOaH3OR+ETv2eiCzXrr2zek0DkLXcoCdh6BOwct2TU/3LUxiGvChOO+osaBroVWBov673uWcW+oB6Vgr++ZHVgq68gocIvt9QHdY9N9xpkHzmSczhrGlCHqOH7HOGB+47kSsO0P5OaZSizLx0wdwAfPNUCiWmNlN5K3ER+g6RKT+Oh+jeFumxA1baqYez+lPVJf06M+n4A0q5uirpxFWF4T2gkhpBt1RA9h1Ym5UqdnUxWVlCv7BKUDrkXDcEMTse2duV+LiKZ0jw+0BzvToHjycSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:07 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:07 +0000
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
Subject: [PATCH v3 0/9] platform: dell: Move out of x86 and support Dell XPS 16 Creator Edition
Date: Mon,  7 Dec 2026 14:19:40 -0800
Message-ID: <20261207221954.74225-1-bmak@nvidia.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-Office365-Filtering-Correlation-Id: 4ce8bc9e-178b-414e-e03a-08df54b06389
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|10067099003|56012099006|261102123227099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	xSJDqKIXFlEF8qABYW9Fn0AAd9QbqgrEdKJlKRsEmRak48f0zmbDaBfJk7F0+7nCpUcw57QYieTbSYCRHPhZuAquBejgNZxPWjXNBMC7C8HQJ2IurUEn6ubcYphTnxMdYufNJf2KeX3darrXIj0qz/UMlJn3sqrGIkpYWCD2qbMC+ZHcjDZACnC1DM5/P0kziqcYUyziEJ5yJ4djnuT8LapWkBdx7sgGYmFFtlKd6E6wf7RHmZ7bIvrAq3WYQenl+iG51rPvT29dJLA82E4ADod9u7OHlXPzAkjp7hDShNettvkFZVRo9mhE5G9ffP97SvcuiyjlrljCd4DaqC9xA3/rA/NUyusPrziCfRuHiih4bkbNxIPSyZR0YYURFLNT3oIfeMvZ3mUpZp6HvVKmurLQf8aSBlEYLS/BBDYbVP3bznl0ZU1ntJtvSiDOkfMPgaYetU91ukcZaVslRjcFyq8lWMcc7ro7TKk16w2ulcYE4iYRIgrUKs7hWNrjuF9PPT3VWr201gsahW7HzeZrHMCnzhWv2c1ArF8mM7uz77hZQcBBiZ4lZsB0SIBCRixOMI0GX73ogszOr+G1EKFTqK8byCYtrMGo44aiXt7sECBicsJRYfsPFpbB91T2+8A8JED6+PjP8MLk24VzwmE8pA48rEHZ+IpvVIyxdm6xn4E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(10067099003)(56012099006)(261102123227099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AZDr5MLwX6194wUhpoGtPrZWgUAtxx5ukMDUCbHl0V0fdNtcqopfiJz1N2pv?=
 =?us-ascii?Q?peUzGx3ixp1Dd0RQUbjX1hBG2psg2G7J5MXBFYSip9vOLQDvSU2lv7NnPgZJ?=
 =?us-ascii?Q?xybnoO1g/ZIRyW2HJUeQIhR8lpBB8FEZiC+StCFCkOVQq/sgvlPqrarbkCV9?=
 =?us-ascii?Q?D4HzFAdLpku5nNkJGBhXhxAdINLPQIvFKehCGW5Zwu52caFByOAHdB6AG+Bh?=
 =?us-ascii?Q?uXAOZofZFcccSJJch0OmtATM7w6k9Xrw9d5/QXS2crz9dV4QUCoj0wevEpff?=
 =?us-ascii?Q?ilOcyDaCHPvAnlxdxhOKU9fasNBLaM5r/cuDAiz6h0fVK9V0pGra/C93Xa6E?=
 =?us-ascii?Q?xMaHwBawYTj/jvx4kclry/vDbxRMozYGPFNItxvfo3BAk6/vFkEdgwh28VMY?=
 =?us-ascii?Q?7eXVDcX9V+lzbJyWcMzFi+e14Uqtg4gi/vRas3zrs0NUjohYQDG4YB0Sx3dz?=
 =?us-ascii?Q?tL0/I781ge4SnLsRGUT1BU4u9PZ9Wv+CazafJ2CesEzqAlJKcbJPdNqqL4Lr?=
 =?us-ascii?Q?APcSFvxJDeg98sUPNxP9WtoGPb9/x+jcie30zTdk9u3qQ6tFOWuuojPpQNFY?=
 =?us-ascii?Q?KrKXI/9ru1U2C1wsdWdhCjYgp2+fY6GCaUyVC3MSiGRtucx2CTjmKleWJue9?=
 =?us-ascii?Q?o+DzQkwcwQ9IOLNUk7Tt7Iepv2V3m5lHQBJIRLY+om8B35dPjR8fDYMvu2Z+?=
 =?us-ascii?Q?B0gu9+WIJAkm3FcgXNfZNKXXAT4b8OSUSFlUFpKdIGrmmXvpvNbi5wQwjaRe?=
 =?us-ascii?Q?aDvP+wpqMC56z46e7MyN6LHThyPq8jKYmpr3Sb3ayoSgT2tgkpsm+dQaCR14?=
 =?us-ascii?Q?qXvqgb9RTUtTuTn2Q+R/vtEuBswhovU15Vp9508I6WIClcMWwova9I9+4ebb?=
 =?us-ascii?Q?L9Oar8O0CbNSdq6kndGbFtjP25/Q9nHdB1aI2ad3B6DUWp367tDEqBYNnFgt?=
 =?us-ascii?Q?Z4rboXYveThpM/4pSc2405gK7ZrJC4jzM+sqtJLGXv7H2drtOHdWgQZLHMZk?=
 =?us-ascii?Q?Bbqo+lM/RNoBbiAkPMR7MqrQJeCQxXkL00Xm7YTcPu+98ezfV+ZIGp+5tWuU?=
 =?us-ascii?Q?IrG0bjpFZOZcAUfqorCpMjhZkRtpOEJrKL0edQkkRlYykxULFsyqkvW6H/NZ?=
 =?us-ascii?Q?cSRv1FphS3DtSBRgKdyiEuPIPKbY+/77r8+gqo75d69L/x4WNdwINIEh+5BL?=
 =?us-ascii?Q?S0EqNnR6YTI1HlQnK2fDR6qHmVVSEJcFv3KhpkHmrDLVXiHznPGRiyPEpYbT?=
 =?us-ascii?Q?N7KQZB+4XApxedvz0HLm4SAwmnP2dgpXrxJD98d2qwakv2SQdgEqCUx1IFtK?=
 =?us-ascii?Q?SIGWV70sLyV2/lRhcCVDckByXSKFwTIfDxOtLWQopRuGVkjV2tXfZ5pqJ3mD?=
 =?us-ascii?Q?mZXOw5hhohBVuRgck1NAfiqnpQxATLplAAztcDyWc9kwdwtTdQE8K1lw3K7b?=
 =?us-ascii?Q?vzrK+55siDZTxstQzzSsBV9D0GS2nmRkZ/H9wCbHRWUCwNGe/ad5x2sU9xEh?=
 =?us-ascii?Q?4xseCel0fczT/H7NE8RH+dfHHamOlQta5HJGDHsFQK86pRwGxBVml0FIAS+a?=
 =?us-ascii?Q?UCrvJVxxXCHGvcWO06JFfQmExLJHcOBWP1LLBsApEjof9uTYT4Ba+8Mf1RqL?=
 =?us-ascii?Q?NtuCBT/EjuHqsZWhUxp1HRYd4FtZU342DPNPn/ciVclVtEJMtjV0GbzaizoJ?=
 =?us-ascii?Q?Xrs6g+cJ6XqFyZKHy6csCNLMbocX2DTaZeOcnloiebBfiUKNph1NHcQuUqb7?=
 =?us-ascii?Q?wH/d+2nEUg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ce8bc9e-178b-414e-e03a-08df54b06389
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:07.2398
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2M/5G3PFv76Zrb4nxwqQTZSGD3hS/1jXD+KRMUggMo4bSIFE+FERBcxtHz5lJBLS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

The Dell XPS 16 Creator Edition (DX16263) is an ARM64 laptop based on
NVIDIA RTX Spark. Its firmware exposes the same ACPI-WMI and SMBIOS
interfaces as Dell's x86 laptops, so existing Dell platform drivers
apply to it as-is. Today, they live under drivers/platform/x86/ and are
gated on X86_PLATFORM_DEVICES, so they can't be enabled on ARM64.

This series moves the Dell drivers to drivers/platform/dell/, makes the
ones that work there available on ARM64, and works around some firmware
quirks found on the Dell XPS 16 Creator Edition.

Patch 1 makes DELL_UART_BACKLIGHT depend on X86 before the move. The
driver relies on the DELL0501 handling in
acpi_quirk_skip_serdev_enumeration(), which only exists in
drivers/acpi/x86/utils.c, and on drivers/platform/x86/serdev_helpers.h.
Without that quirk, no serdev controller or platform device is created,
so the driver wouldn't work on other architectures.

Patch 2 fixes pre-existing kernel-doc warnings in dcdbas, which the
kernel test robot reported as new against v1 because of the rename.

Patches 3-4 move the drivers to drivers/platform/dell/, rename
X86_PLATFORM_DRIVERS_DELL to DELL_PLATFORMS (keeping the old symbol as a
transitional config so existing .configs carry over), and add a
MAINTAINERS entry for the new directory. The per-driver MAINTAINERS
entries are updated to the new paths. DCDBAS, DELL_RBU and
DELL_SMBIOS_SMM keep their X86 dependency.

Patches 5-6 make DELL_LAPTOP buildable without SERIO_I8042. Patch 5
compiles out dell-laptop's i8042 usage (the touchpad LED and the rfkill
event fallback) when SERIO_I8042 is disabled. When neither dell-rbtn nor
i8042 is available, it skips rfkill instead of failing to load. Patch 6
then relaxes the dependency to SERIO_I8042 || SERIO_I8042 = n.

Patch 7 fixes dell-smbios-wmi probe on the XPS 16 Creator Edition. The
current driver only accepts the misc BIOS flags structure (SMBIOS type
0xB1) at handle 0xB100, but the XPS 16 Creator Edition firmware numbers
its handles differently. The handle value is irrelevant, so match on the
type only.

Patches 8-9 handle a firmware problem on the same machine: SMBIOS calls
to the Dell-proprietary interface fail due to a short reply. As a
result, accessing dell-laptop's registered devices all fail, and dell-pc
fails to probe with -ENODATA. These patches make dell-pc and dell-laptop
gracefully fail to load on affected platforms.

Testing done:
- Build-tested x86-64 and arm64 with all Dell platform drivers enabled.
- Build-tested x86-64 with SERIO_I8042 disabled.
- Runtime-tested on Dell XPS 16 Creator Edition. Mic mute key is
  working.

Need help testing:
- x86 Dell laptops/desktops for regressions.

Outstanding issues (outside of this series):
- When spamming the keyboard backlight key, then pressing the mic mute
  key, the mic mute event is spammed. This is a multi-part issue between
  the EC and DSDT. I have a DSDT patch to fix this. I will be working
  with Dell to get it resolved.
- When the dell-wmi driver is not loaded and the keyboard backlight
  button is spammed, it will eventually stop working and FF-A
  notifications stop firing. This is likely an issue with the EC's event
  queue filling up and not notifying anymore after being full (since
  there's no consumers). I will be working with Dell to get this
  resolved too.

Changes in v3:
- Removed DMI quirk for non-functional SMBIOS calls (v2 patches 8-10) in
  favor of the below new patches, per discussion in v1 thread.
- New patch 8: make dell-pc return -ENODEV gracefully if SMBIOS replies
  are too short.
- New patch 9: make dell-laptop return -ENODEV gracefully if SMBIOS
  replies are too short.

v2: https://lore.kernel.org/lkml/20261123230905.13899-1-bmak@nvidia.com/T/#u

Changes in v2:
- New patch 2: add missing kernel-doc parameter descriptions to dcdbas.
  These W=1 warnings predate the series, but the kernel test robot
  reported them against the move in v1 because the path changed.
- New patch 5: compile out dell-laptop's i8042 usage (touchpad LED and
  rfkill event fallback) when SERIO_I8042 is disabled, and skip rfkill
  instead of failing to probe when neither dell-rbtn nor i8042 is
  available on Latitude and Precision models.
- Patch 6: reword the commit message. The dependency can now be optional
  because of patch 5. No code changes.
- Patch 7: drop the special handling of handle 0xB100 and match on SMBIOS
  type 0xB1 only.

v1: https://lore.kernel.org/lkml/20261121000556.173028-1-bmak@nvidia.com/T/#u

Brian Mak (9):
  platform/x86: dell: Make uart-backlight x86 only
  platform/x86: dell: dcdbas: Add missing kernel-doc descriptions
  platform: dell: Move out of x86 directory
  MAINTAINERS: Add Dell platform drivers entry
  platform: dell: laptop: Compile out i8042 usage without SERIO_I8042
  platform: dell: Allow DELL_LAPTOP to be arch-independent
  platform: dell: smbios-wmi: Fix probe on RTX Spark
  platform: dell: pc: Return -ENODEV if SMBIOS replies are too short
  platform: dell: laptop: Don't load if SMBIOS replies are too short

 .../admin-guide/laptops/alienware-wmi.rst     |  4 +-
 MAINTAINERS                                   | 36 ++++++++++--------
 drivers/platform/Kconfig                      |  2 +
 drivers/platform/Makefile                     |  1 +
 drivers/platform/{x86 => }/dell/Kconfig       | 21 ++++++----
 drivers/platform/{x86 => }/dell/Makefile      |  4 +-
 .../{x86 => }/dell/alienware-wmi-base.c       |  0
 .../{x86 => }/dell/alienware-wmi-legacy.c     |  0
 .../{x86 => }/dell/alienware-wmi-wmax.c       |  0
 .../platform/{x86 => }/dell/alienware-wmi.h   |  0
 drivers/platform/{x86 => }/dell/dcdbas.c      | 11 +++++-
 drivers/platform/{x86 => }/dell/dcdbas.h      |  0
 .../{x86 => }/dell/dell-dw5826e-reset.c       |  0
 drivers/platform/{x86 => }/dell/dell-laptop.c | 38 +++++++++++++++++--
 .../platform/{x86 => }/dell/dell-lis3lv02d.c  |  0
 drivers/platform/{x86 => }/dell/dell-pc.c     |  2 +
 drivers/platform/{x86 => }/dell/dell-rbtn.c   |  0
 drivers/platform/{x86 => }/dell/dell-rbtn.h   |  0
 .../{x86 => }/dell/dell-smbios-base.c         |  0
 .../platform/{x86 => }/dell/dell-smbios-smm.c |  0
 .../platform/{x86 => }/dell/dell-smbios-wmi.c |  2 -
 drivers/platform/{x86 => }/dell/dell-smbios.h |  0
 .../{x86 => }/dell/dell-smo8800-ids.h         |  0
 .../platform/{x86 => }/dell/dell-smo8800.c    |  0
 .../{x86 => }/dell/dell-uart-backlight.c      |  2 +-
 .../platform/{x86 => }/dell/dell-wmi-aio.c    |  0
 .../platform/{x86 => }/dell/dell-wmi-base.c   |  0
 .../platform/{x86 => }/dell/dell-wmi-ddv.c    |  0
 .../{x86 => }/dell/dell-wmi-descriptor.c      |  0
 .../{x86 => }/dell/dell-wmi-descriptor.h      |  0
 .../platform/{x86 => }/dell/dell-wmi-led.c    |  0
 .../{x86 => }/dell/dell-wmi-privacy.c         |  0
 .../{x86 => }/dell/dell-wmi-privacy.h         |  0
 .../{x86 => }/dell/dell-wmi-sysman/Makefile   |  0
 .../dell/dell-wmi-sysman/biosattr-interface.c |  0
 .../dell/dell-wmi-sysman/dell-wmi-sysman.h    |  0
 .../dell/dell-wmi-sysman/enum-attributes.c    |  0
 .../dell/dell-wmi-sysman/int-attributes.c     |  0
 .../dell/dell-wmi-sysman/passobj-attributes.c |  0
 .../dell-wmi-sysman/passwordattr-interface.c  |  0
 .../dell/dell-wmi-sysman/string-attributes.c  |  0
 .../{x86 => }/dell/dell-wmi-sysman/sysman.c   |  0
 drivers/platform/{x86 => }/dell/dell_rbu.c    |  0
 drivers/platform/x86/Kconfig                  |  2 -
 drivers/platform/x86/Makefile                 |  3 --
 .../x86/dell-uart-backlight-emulator/README   |  4 +-
 46 files changed, 91 insertions(+), 41 deletions(-)
 rename drivers/platform/{x86 => }/dell/Kconfig (95%)
 rename drivers/platform/{x86 => }/dell/Makefile (93%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-base.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-legacy.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi-wmax.c (100%)
 rename drivers/platform/{x86 => }/dell/alienware-wmi.h (100%)
 rename drivers/platform/{x86 => }/dell/dcdbas.c (97%)
 rename drivers/platform/{x86 => }/dell/dcdbas.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-dw5826e-reset.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-laptop.c (98%)
 rename drivers/platform/{x86 => }/dell/dell-lis3lv02d.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-pc.c (98%)
 rename drivers/platform/{x86 => }/dell/dell-rbtn.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-rbtn.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-base.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-smm.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-smbios-wmi.c (99%)
 rename drivers/platform/{x86 => }/dell/dell-smbios.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smo8800-ids.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-smo8800.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-uart-backlight.c (99%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-aio.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-base.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-ddv.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-descriptor.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-led.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-privacy.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/Makefile (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/biosattr-interface.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/dell-wmi-sysman.h (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/enum-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/int-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passobj-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/passwordattr-interface.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/string-attributes.c (100%)
 rename drivers/platform/{x86 => }/dell/dell-wmi-sysman/sysman.c (100%)
 rename drivers/platform/{x86 => }/dell/dell_rbu.c (100%)


base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
-- 
2.53.0

