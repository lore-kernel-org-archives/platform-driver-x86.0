Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689893;
	b=iQDYdNm6967COa0GR8s2FcT8xn7I+QD/7Cl+gCXAO7dsGv3VkhU2Iotipr1eAViB6mLA
	 Jqx+7FgLz5UxxmFN3J29uMqoQUCFuhAjQ/G19UXViFrUuxwGja6BGxQFQsg7BWHwNdwNa
	 bnnwQ6fhyIuNKTv92NWoqZgZUPKDZBNR5h7qUpsyEfu/WmrE7pJOdvUTlP6WNSwy3PT0v
	 XniKkdLbxWEk8eN50dM6S/5zAzJmVd2UuFUOHQTc1qapS6AzBvAQ5505CJGJxWfTl15QX
	 BcwK9ykqZwNfkOpNGuCtQstAIvyVeFW7ldJiAb0k0A/QxOiRr1Ak+BIq81CxNvORMjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689893;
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
	bh=sfO+YKlEOC20VsvHGnbervLMpnL1IEnB2pnBPk/R2qk=;
	b=UFx9nnvassRCaE8XCGmbffBuGLHUUX+6kP6IMjzJhjyn5Oe4c/7g5ffqBOUv+kFoYrGl
	 sm5jgl2R6q/Yf7ygND4KYdW8sgrG+NWN0xfFkvDReECR0TBQ8ZswRe3XcZVpKE3IRfl/z
	 gZM1bSLmlhMEBeZacbPdjFAuO+W5PIGglQfKQCwXqtJhZZMuOkD8JeKy2wAHTwjbY4uwO
	 fqfv88kYYuY827ZFyyj/K7wxDNCRYQ86CUocwQqSetFcd2k1Pko67d9KztBwnnt3gB+Gy
	 /q45hwmH8H7jPURfsKhZ/j5MJFuZ3PBQfRDYwlf4T2j1MbZiVc3XIMWL5YVYDp83jHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K0PG5SM2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.56
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012056.outbound.protection.outlook.com [52.101.43.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347CF606A31D;
	Tue,  8 Dec 2026 00:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K0PG5SM2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JoL84miB0E7UKoswjl4VXddyaBGp1MDaSr5qlsnPHtllVW0dw2XhwW+cFE32IPuaCXXiiTRsGkJ4et3UkvYRHzLsaW/rws6yy2i1Ou653pI7Jj4a+vUkUR5IM2RqrpCcK/3CRc8V7c+PrfUEojN7RNhX1Zi360ViYGoOhTcXLcQbKfEk9+k7Ev8Cc+CoDupw53JTUEZMxBFipXEgmJ9WmcEjtxMKsqoVWf6Rf0Rd2ytks48SxVQ5/OMYY0HdTEHYJof5ipbUzifqaeskPWqFG2sZ/t02iTlEZtnlv5Kc9LrlT/rOOOt59jlNRFfTXfv6Fgx49AhgLksW2of/F7MOJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sfO+YKlEOC20VsvHGnbervLMpnL1IEnB2pnBPk/R2qk=;
 b=j8G3HDCQ78H33F0Yw9VR5gZZDzo82fXA38LMwLA9Ty3OjCA8A1/P0Oole+ran5ng6Rot3RbdJ4ffoymgnBLTG27F0HStIWSH4/OZDimsaRq+yDB6uhrVY5ql493Kb7fq5UopHIJ4rggWfgKJqHFCkyUgBwtsdUD8UYd1n+eVmKNzXHSm2an8ddFpBjDyw8Ioza7JBej5sLuj9AZhoA7DF9efCyq9dYtOSFnFpbZVOApmnahRuw3fLicCD1lERqXMT0acvpsP34fKOJYhvott6uvh2fjhW3CGJzDL46UIOEiSQFtwZWq8a5B7M44DKrT1uLjvtWHxafUWP7jGb/bbxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sfO+YKlEOC20VsvHGnbervLMpnL1IEnB2pnBPk/R2qk=;
 b=K0PG5SM2mYsVWmkmnk6jkw04bOUAVICaozfnM4sQ4B5+3OvFBtSzQv81w9YU570Knh3J0jQVaVu+LrWseR24FDY8P6/CCiqxpZjAmf0jRz77ZyUt76dZw2xLT6QQ/nTtGeCrtmTcCFEpMadp09upg2JHmcMKSIBUDDeSK7Aw1SPpGvYl2qE6+3/FOk/aFrAzfeYQ8oB7cuuz5HbwLUQ8IEN9axTli9junU7NnKTbLsLWGBrmXSiwsaqE9ZOGvb8M2SdonzdKEESXuTQab8cHR0v8fKhPis8e4QIyQTa/lroCJLjaOrXxGopphnI3QzSe/JdP7sEHqt7Wxd+1CKpk6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by PH7PR12MB6561.namprd12.prod.outlook.com (2603:10b6:510:213::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:31:19 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:31:12 +0000
From: David Cemin <dcemin@nvidia.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	W_Armin@gmx.de
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] platform: lenovo: architecture independent home for the Lenovo WMI drivers
Date: Mon,  7 Dec 2026 16:31:05 -0800
Message-ID: <20261208003109.1218014-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203000251.1006053-1-dcemin@nvidia.com>
References: <20261203000251.1006053-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0132.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::17) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|PH7PR12MB6561:EE_
X-MS-Office365-Filtering-Correlation-Id: 09aeb6da-99ca-4669-872f-08df54c28fed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	fq8k3vFH4JPdkZAXPl0IOoC+kF5u6lYP8WWm1RlmcC15j+T0Ar5sXr+KwcbCjYcEdvKyLmhH+Cxf6kyBxC1NbfskhnjBKYKBiJDPAHCoc/MYpzCYdasvxJZ09iyev4Dd/OyYDRkkBA989EVvR7kNsm1Ueisvu737OlyXmSusN5IWmVMLYUMuPD79gAdmP08MOqYalJyRsnkPH31CvQuNKUkUOa7oPIdQXUp0nsROWjxUETIeWOtl2yGEZ6N2K3eYyxheqNq2uyAVVlZ8hv9IviAIigPwm/wIgmL6CujC8g1doRG6KqT2WSDKaj9oayKJ8JKrhgiBfXiY/1W8D0lI+x+zKcU7XRb9HnU6nqUhC2SCOvUoLQ2k2hUwAopNDsbkjilKUPgeBTOe6HaXVi6+fLiAmohYK7i6vlgAroTcJaZipo8Z4yfILyWndlsNm3zGCUQBT+ZOQCfpSrX0R5i/jq0Blw/jzdUENT3p/l667tkjFctRgo7aPCR4sEaKMv8j0zMwBcT6j2oIRiQZnqjDXftzhzKjtibVx81tdKbmZeA+K7VyXKCrlN+MX43Ct+DK+tBzddnrumSbTa4IBeyrwALzkK/nuy9EgEVI12pBQWniJkSCrU2e6+4V6Pj9LIi6ldEWPLExEX0VIfnlusdh6GPvhhM5LGVpQbyVUDP8xTg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GNaJhKRS6HVhZNqJ32CmxIsyFlB9Gk+9t05RxDFToiSaDRWZXR0K1i5flXEh?=
 =?us-ascii?Q?jSjNqm/qOLLHquaSWcx8xQHxUDbMcnU3FufWZyOwvUyY0aIwd/4l9RBBgIyE?=
 =?us-ascii?Q?xz2eUdm9L78iaWAvWjyqNdJx2AjmV1B52qAnsCJaVp07FzGQDdiifCOwGf69?=
 =?us-ascii?Q?IFo88EJcY5a3x43jjACFs5GwyqD1C91Y9d7YEFWnCPMG2T7+qoqoQI+UphyF?=
 =?us-ascii?Q?Xt02LsRPz84p2zLSwW4ON0o1gLzdinpOXa79vGz4IFudS4kCvIbA5kT+WwCR?=
 =?us-ascii?Q?OWGLQbPcQqDgoHB2arAUBPUh1wNSlMgmLpS2h7saH3JVddrzeyssoGFUnSN9?=
 =?us-ascii?Q?FHTTVBTsysTXDmUgvbc6//sIUGtl6phvRc8AS3Fufs0hTZZ4V/Qp5ivgACX7?=
 =?us-ascii?Q?tHW93aRAzD58QoAQjTheLWdDSXE812cM0kU+DfL+cweiXSnmD7Pl74zP43pn?=
 =?us-ascii?Q?8gKTx8TolqWez+/r6uuu1eABi8/ZQv0DQbuR3WSYO1tOPCvQBup5m9vHNB/f?=
 =?us-ascii?Q?MVRL9YKKvsfOUGewZI/f0bNJPzdAZGfh9vnKAJemz/G9GHr6C2lLpJRG7mSW?=
 =?us-ascii?Q?iIyfPuO4xWHrQQ8aeyZl5gNGo3JtVAZcxcl3byqeQ4yPfo4VaMvuVKpRWza0?=
 =?us-ascii?Q?N2mXGhEx1ZneHG9eoll76ONQ/3LVh4DfPgpOyymOrotsw0qNf6FKJU2YQ+Fq?=
 =?us-ascii?Q?NtGgLXNN2qQgi3Lw9okpOUOOVIJ9zL8Of2FjMJx9+E7zhSCBwOGv0RhaK+K3?=
 =?us-ascii?Q?KBf+z6jrAObQ7A4a3AaYupwSv9UPmhtTThvSOExBmsFs3ky7G3n0Dxf3PIkF?=
 =?us-ascii?Q?vQVJBh9xAaZS3bRQ+rYNWzTklCtB9vh02jdGBHXrVaeuKHjieADfKS2K/Qj9?=
 =?us-ascii?Q?/I+VBbVh4Rs9QIsESM1ePFKOgQJS/64IO+VAQaSB3HcqtYjTXB6hhHkjJ/t9?=
 =?us-ascii?Q?1TUpqHhl3wnK0kCw/Cwk25KIj8IegmTD2PspFm/8nRrt7PtesgqS/pZsjxd/?=
 =?us-ascii?Q?/G6R98nIG1x0/cVcXeQ0Z4N0FVYiwjcz1tGDWIb7PD4Mncgvix9Co1/Sgfyc?=
 =?us-ascii?Q?DvWfruTuTIdAAxpUXE+SXY6pxTvvsfV5tdPZ8sYDPrbKeWZ8xQSzTAk7thhE?=
 =?us-ascii?Q?fRp3Hi3Hmw97KHyUhfDp8ioRNHSkSZBLVksuMuA/pS3RYNKAmpK5zFEyMmmb?=
 =?us-ascii?Q?iZDnH7Qriy/xMbv+zJAHrEDBbgrK2feKicBQpjEGYtd13f8U1TWYUd1mMn7E?=
 =?us-ascii?Q?19uKokEjjBuTLF5KnaNLHW+Md3O0nr4ds00FLkDelUMby57E0LlPj44rKAVR?=
 =?us-ascii?Q?CI9dpW14FU7aBLh1ZnrxJ/zG4La8kM0ZEh+VlmlkV8N4eIvtb6u8Lajr8U8/?=
 =?us-ascii?Q?CwVE0eODab8xwdsHBFDexUvFJfni+EW3XyZwEPjeRHkgSR8ZevyWpyrqgSZ5?=
 =?us-ascii?Q?vSuMySQ4Z3KEvyn2pXHaMRMSC0wA7POFXt6Nl+BWC4KR2Ngajv3I89nW4S68?=
 =?us-ascii?Q?JjH6Fly8Z4RLKS87Z7a/sMbbqr7VSTAaRAR+NAkA1/LVSrRARdhMwT/0szAP?=
 =?us-ascii?Q?RP1D/JdeVX7SopCvc8xjZ0sGbkR67TZiKM2QLeuBpRQgTBTEPnEQvZ1VxxWq?=
 =?us-ascii?Q?9nu2FoLXyNW7YnioRBPwwtcYI+7jK2lFxhQ+yxT3QH3QCmTctxWw9EONA6zH?=
 =?us-ascii?Q?xSJ/TeI556gq+rYQRnwnEMP5L+U/vLDzaBCsZ/o5M6fJYGBsDozAubBYYFj/?=
 =?us-ascii?Q?dgw6rr8wbg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09aeb6da-99ca-4669-872f-08df54c28fed
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:31:12.6913
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pquaasd/oRQFmY7uYZbGpL/bBYm3iuwrQL7W/Mqsst5JMoxGYi9cTyANvFDbgIuOlmHayY2BPLlqqC9hPSiWmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6561

Lenovo now ships ACPI based arm64 laptops whose firmware exposes the
same ACPI-WMI interfaces as the x86 IdeaPad and Legion machines: the Fn
key event GUID consumed by ideapad-laptop, the hotkey utility GUID used
for the microphone mute LED, and the GameZone, Other Mode and capability
data GUIDs behind the thermal operation modes. Since 884d53763d30
("platform/wmi: Remove dependency on CONFIG_X86") the ACPI-WMI core
builds on arm64, but the Lenovo WMI drivers still live under
drivers/platform/x86, which is gated by X86_PLATFORM_DEVICES.

This series:
  1. moves the architecture independent Lenovo WMI drivers into a new
     drivers/platform/lenovo directory, following drivers/platform/surface;
     ideapad-laptop, thinkpad_acpi, think-lmi and the Yoga tablet drivers
     stay under x86 because they need i8042, port I/O or x86 only devices;
  2. adds a WMI Fn keys driver that owns the Fn key and Fn+Esc event
     GUIDs on every architecture, reports the keys through the keymap
     taken over from ideapad-laptop, and offers a notifier chain to
     drivers with platform knowledge; ideapad-laptop drops its WMI event
     driver in the same patch and subscribes to that notifier for its
     Fn lock LED and DYTC performance mode handling;
  3. adds the keyboard backlight level events seen on the arm64 Yoga as
     ignored entries;
  4. ignores the full set of Legion keyboard backlight level and lighting
     preset events reported by Marco, not only the three in the keymap
     today.

The series is based on the review-ilpo-next branch of the pdx86 tree
(f09fec5a32d4), which has Rong's lenovo-ymc series and Ciro's "Ignore
keyboard backlight hotkeys" patch.

Rong offered to co-maintain the new driver and is listed in the
MAINTAINERS entry; Rong, please shout if you would rather I drop that
until the driver is in.

Patch 2 was tested on a Lenovo Yoga 9 2-in-1 16 (arm64): microphone
mute, airplane mode, the Smart Key, the Smart Connect key and the Fn+Q
performance key report input events with the same scan codes as before.
v5 was rerun on a second arm64 model, a Lenovo Yoga Pro 9 15: the same
five keys report the same scan codes and key codes, the airplane mode
key toggles rfkill, and the FnLock (0x02), Esc (0x03) and keyboard
backlight (0x41) events are ignored without an unknown key message.
The Fn+Esc GUIDs are not exposed by that firmware, and the ideapad-laptop
side is compile tested on x86_64 only; a test on a Yoga 3 or Yoga 700
(Fn+Esc) and on a machine where ideapad-laptop handles the Fn lock LED
or DYTC would be appreciated.

Patch 4 is not tested by me, I have no Legion: the codes were measured
by Marco on a Legion Pro 7 16AFR10H, and he co-signs the patch. Ciro, a
check on the 16IAX10H would be welcome.

Changes in v6:
  - patch 2: event handling is serialized with a mutex in the Fn keys
    driver, held across the notifier chain and the key report and
    shared by the three event GUIDs. ideapad-laptop had that through
    ideapad_shared_mutex and v5 lost it (sashiko, Ilpo); dropped the
    redundant input parent assignment, devm_input_allocate_device()
    sets it (sashiko)
  - patch 4: commit message rewritten by Marco from his own
    measurements, Co-developed-by and Signed-off-by Marco, the
    Suggested-by and Link tags dropped; no code change
  - collected Rong's Reviewed-by on patch 4
  - Rong's Reviewed-by on patch 2 kept, the change is the lock and one
    removed line; please tell me if you want it dropped
  - rerun on the Yoga 9 2-in-1 16: microphone mute, the Smart Key and
    the Smart Connect key report the same scan codes and key codes as
    before, and the FnLock (0x02), Esc (0x03) and keyboard backlight
    (0x40 to 0x43) events are ignored without an unknown key message.
    The airplane mode and Fn+Q keys were not pressed in this run

Changes in v5:
  - rebased on review-ilpo-next, on top of Rong's lenovo-ymc series and
    Ciro's keyboard backlight hotkey patch (Rong)
  - patch 1: LENOVO_YMC depends on LENOVO_PLATFORMS, so its selects of
    LENOVO_WMI_EVENTS and LENOVO_WMI_HELPERS cannot produce an invalid
    configuration (Rong); lenovo-ymc includes the events and helpers
    headers from drivers/platform/lenovo, which it needs since the
    lenovo-ymc series. I kept lenovo-ymc under x86 to keep the move
    free of functional changes; moving it with ideapad-laptop stubs can
    follow if you prefer that
  - patch 2: the 0x19, 0x1a and 0x21 ignored entries added by Ciro's
    patch are carried into the moved keymap; ideapad-laptop keeps its
    module init and exit functions for the keyboard backlight LED
    trigger and only drops the WMI driver registration from them
  - patch 4 is new: the remaining Legion keyboard backlight level and
    lighting preset events (Marco, Rong)
  - tested on a second arm64 model (Yoga Pro 9 15)
  - Reviewed-by tags on patches 1 and 2 kept, the changes above are
    what the reviews asked for or follow from the rebase; please tell
    me if you want them dropped

Changes in v4:
  - keymap: "WMI ignored events" and "WMI keys" separators as in
    ideapad-laptop, the 0x40 to 0x43 entries grouped with the other
    ignored events (Rong)
  - ideapad-laptop: dropped the duplicate dev_dbg() of the key code, the
    Fn keys driver already prints it (Rong)
  - collected Rong's Reviewed-by on patches 2 and 3

Changes in v3:
  - driver renamed to wmi-fn-keys (LENOVO_WMI_FN_KEYS, lenovo-wmi-fn-keys)
    so it is not confused with wmi-hotkey-utilities (Jackie); header
    moved to include/linux/platform_data/lenovo-wmi-fn-keys.h (Rong)
  - patches 2 and 3 of v2 merged, so both drivers never bind the same
    WMI devices between the two (Rong)
  - lwmi_fn_keys_ prefix, per GUID struct lwmi_fn_keys_info with phys
    name, event size, scan code base and keymap, dedicated keymap for the
    Esc GUIDs, MODULE_AUTHOR (Rong)
  - keymap taken over from ideapad-laptop with its scan codes (Fn keys
    offset by 0x100, Fn+Esc 128) and comments unchanged, so userspace
    and the hwdb mappings see the same events; the new 0x40 to 0x43
    entries moved to their own patch (Rong)
  - notifier: the event type is the action and the Fn key code the
    data, ideapad-laptop keeps its switch statement; the notifier is
    unregistered before the DYTC and LED teardown instead of devm (Rong)
  - ideapad-laptop: imply LENOVO_WMI_FN_KEYS and IS_REACHABLE() instead
    of a depends on, so existing configurations keep the Fn keys (Rong);
    dropped the ACPI_WMI dependency (Armin); #else/#endif comments
  - collected Rong's Reviewed-by on patch 1

Changes in v2:
  - dropped the WMI core Kconfig patch, 884d53763d30 covers it (Armin)
  - notify_new with the wmi_buffer, devm_kzalloc_obj, drvdata set before
    input registration, KEY_PERFORMANCE for 0x3d (Armin)
  - notifier chain called before the keymap lookup, NOTIFY_STOP
    suppresses the key (Hans, Armin); input device named like the
    ideapad-laptop one so the hwdb mappings keep applying (Hans)
  - camera lens cover switch and Fn+Esc GUIDs handled by the new driver
    so ideapad-laptop registers no WMI event driver at all (Armin)
  - 0x48 (Smart Connect) stays KEY_LINK_PHONE as in ideapad-laptop since
    ccc8c8481c1f (Marco Giunta)
  - collected Mark's and Jackie's Reviewed-by on patch 1


David Cemin (4):
  platform: lenovo: move the architecture independent WMI drivers out of
    x86
  platform: lenovo: add WMI Fn keys driver and use it from
    ideapad-laptop
  platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level
    events
  platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight
    events

 MAINTAINERS                                   |  11 +-
 drivers/platform/Kconfig                      |   2 +
 drivers/platform/Makefile                     |   1 +
 drivers/platform/lenovo/Kconfig               | 102 ++++++
 drivers/platform/lenovo/Makefile              |  23 ++
 .../platform/{x86 => }/lenovo/wmi-camera.c    |   0
 .../platform/{x86 => }/lenovo/wmi-capdata.c   |   0
 .../platform/{x86 => }/lenovo/wmi-capdata.h   |   0
 .../platform/{x86 => }/lenovo/wmi-events.c    |   0
 .../platform/{x86 => }/lenovo/wmi-events.h    |   0
 drivers/platform/lenovo/wmi-fn-keys.c         | 321 ++++++++++++++++++
 .../platform/{x86 => }/lenovo/wmi-gamezone.c  |   0
 .../platform/{x86 => }/lenovo/wmi-helpers.c   |   0
 .../platform/{x86 => }/lenovo/wmi-helpers.h   |   0
 .../{x86 => }/lenovo/wmi-hotkey-utilities.c   |   0
 drivers/platform/{x86 => }/lenovo/wmi-other.c |   0
 drivers/platform/x86/lenovo/Kconfig           |  70 +---
 drivers/platform/x86/lenovo/Makefile          |   7 -
 drivers/platform/x86/lenovo/ideapad-laptop.c  | 214 +++---------
 drivers/platform/x86/lenovo/ymc.c             |   4 +-
 .../linux/platform_data/lenovo-wmi-fn-keys.h  |  32 ++
 21 files changed, 543 insertions(+), 244 deletions(-)
 create mode 100644 drivers/platform/lenovo/Kconfig
 create mode 100644 drivers/platform/lenovo/Makefile
 rename drivers/platform/{x86 => }/lenovo/wmi-camera.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-capdata.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-capdata.h (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-events.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-events.h (100%)
 create mode 100644 drivers/platform/lenovo/wmi-fn-keys.c
 rename drivers/platform/{x86 => }/lenovo/wmi-gamezone.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-helpers.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-helpers.h (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-hotkey-utilities.c (100%)
 rename drivers/platform/{x86 => }/lenovo/wmi-other.c (100%)
 create mode 100644 include/linux/platform_data/lenovo-wmi-fn-keys.h

-- 
2.56.1

