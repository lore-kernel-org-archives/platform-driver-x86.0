Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628533;
	b=mkI2truTPW7Y2Q0iGwp3HlJ0uR1y54APTZ6aoGoI6r4v0ILTwAmY4C8Ece5UMFyVzAzK
	 BKnN/g0lz2n13jxbt2cfhN2sv4aFj/aC3wuaaKpEX/tSEkArV6uC0O/mFGDtFfmbqhc19
	 RmYKXYIR5kBuyszQ0C7YbK6vpdKtAvR2hvAzbeN5oPmE+aiZurLob6pk4a9+dN+JNL45I
	 Gx6DUCrc2r3ZaYzKj8JJOw9A0dYvNRHn0ErNqLNzUjxCKYrd8+nxpDH7+3s81WvRXZ0pe
	 y+NW/5aDh0fJ8A2m5VCEI9kPT1Mvq0kuuTojvTchGMdu7gTD5XhPRj9KWLUPrtYK1gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628533;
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
	bh=lMjsgZF4IGfq8k1Ka1LWCY5iZOM307avDKd1Vjo6iyM=;
	b=oW8oTphWXCyZPzItJdmCOMHU1VFUAlgAAeOVQAxeDUEEhu9CDkOT8PuZpqt89nCzDITY
	 ycVZIscikNwh9DJ8RJXGCUoR+AA7BqTzJ+dwyHdGb6YhT4NtmG0ritN/hLjesvCF2TlQG
	 ws8ZM5PAEKtA3Z/0E8Ofhg0n49pwvEPzz++d2eZlnn4HJAlKkDL2MnTn439RManiFkH4Z
	 eztA2YJkjkUT1/4rxc2AUyc3m+p9tgnwEMfq90gfG3bxRfU7X2HCVrixGYExXEjT8GVDG
	 sjuPoGs13jku0x3pmcvb7O3W8vRfDJkHMz/pZWL3FrphNvGgah/JDWj68BoNEL60Cow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eXq6PFPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44362606A331;
	Fri, 18 Dec 2026 21:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44362606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eXq6PFPT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tZWyd0OY7vMbJCnsonUwWnO3nL5ASoAEcZnPRstFSoRA0D4D9txDpYPSwsqyUZ+AKNc1bG+36O7zlle+h3JWThpayjsaGuS7zPJAR/VnJZHPdEQ8ZWfrMPLPwSYuwRE4f9qN71XEHSDX/ogHxzZiw90PlNkYmx1cmqblm7Sz7/o66MeMjkLgoE3+9YbWjdfgNqwMxyhpc3x3AzrYqF3hMjz9w9eTjeE5ALLBqybF6Q7CpSPl8N7lU+p30t4fRUXeZ6KPXBRSpfjgzZyEiHXJMahtwkGMenBqe0ZENr1LWs0pb0P5djZIdvp0dy5xRKWaWV1lwqxIpxELjln1psyzWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lMjsgZF4IGfq8k1Ka1LWCY5iZOM307avDKd1Vjo6iyM=;
 b=OgoWTAbeo62zmocwXoRKpJ12rqt8mFSRkDWxniSvPvh5SJV714zlC1kBAxy7z5/rumgZ/7ck+8dEvDyehZ9jVliIv3JLP3WegZ3FzYK1uZ3Oq/o2ofX4dGwtjZ9MPpeaUVNZbH8OjmzNFPXWXK73Lqm6AbS++Se3M5l3dsaXlxNAs5tR0XB1LGGQyp3kXWiZCMNjxDLDdad9Xsq6PNnEr6X1mpTIEMrgehlspFAWwtAEVYoflROqCK896EFnbOU8XOfWR2gMiFWUb3hSVDC+mLFw/oF1qCO+NTj4FzfTqNB8sD47DBUi1oecHt4eDVmu4tU070P8ptmMFqBhsVmXGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lMjsgZF4IGfq8k1Ka1LWCY5iZOM307avDKd1Vjo6iyM=;
 b=eXq6PFPToYt348650R+nBw4UmQuPuR+4gUlGT8dTXwnjpsKrOVv+AKQuCcW1Yf0NdJ6/S0kv5pA+VD2IKgKNEPFWC03uS5jTz32kQX7FKuh0PKAdqFcbZbmh6RFNdKcEtve0U2+moX+udIepEGIJaQalXaz7nC+ttyGgzUVVp2zwkyW2JhxwA+D5bSGQBd/M2Q9jj4rakuKLgAq/8KTG1BSd8eFGMVhKtGgME35Bk+1rjDEveNU78BHBHdDgWNuh8dgbXpWty8IaHo1dpsum5+pE2uQVljEPk1hHK6ywD3olxPqiWVP9m6dACKoPx4Yj2Z3+fWXM4M24c2IWAXXg7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CH1PPF4CBE7339A.namprd12.prod.outlook.com (2603:10b6:61f:fc00::60e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 21:15:23 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 21:15:22 +0000
From: David Cemin <dcemin@nvidia.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ciro.pedrini@gmail.com,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/4] platform: lenovo: architecture independent home for the Lenovo WMI drivers
Date: Fri, 18 Dec 2026 13:15:15 -0800
Message-ID: <20261218211519.1993558-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0010.namprd07.prod.outlook.com
 (2603:10b6:a03:505::27) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|CH1PPF4CBE7339A:EE_
X-MS-Office365-Filtering-Correlation-Id: c33119ae-c25e-4720-450d-08df5d4c0706
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|10067099003|261026121527099003|261102123227099003|261009223027099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	IAN8sW9FITP9gXJrNkrrM6IJspNMAbWtY2KwarPkyfXraLiPca5cyighgg3GeeeNv9NBxCLP6HsDJPOfF9ngqwvve4WvDzv8cTRlxhg0O4Arv6F+NLgVkChczs27GOoRZ14rUXOzK3VTvDC5380XSovT1rqi4/6G7WfNaAAKaQKJPX3WzkRCZlVvOwuNNWFfUNv/AyApYr589UGzOPAL4dBcCt4AeX1EOts+2Z+JHDOOaWA0DUjoXkFZPWw1zE6kF2CJfNY9piGotlS4DqNP1R96fPjCyNsR4A89vIQIR7ARBb9ldkrNTf2iSjiUFYFJhr4B745t7RqDipmGIwT9wZtI7aE8OE7tRkjJlPb2+zKZpFakS/aa1OOsXyg0aG4VdlyMs2F/jRNjkISH1tBopGUVsv0cULhqWmKJdDnk1R2zkUVFP36wD/zeqLv4GOIFdPlhbNpMTwjQnvGMVEJ40+G/FCsq7w1VGQT+hoDInhIocB0WxlCOZyYpNY8cdvnMf6VGHETqzXKgicOuIjcae9je9y4dK/0F2G9/Mu6299C6HtgzorJrmmbumqgnjWEG7LEHFtXT4CoVoWdjDD5aA6WKLg40cYjqNun3YEQyqlzso5bbiFqz/s1dF3P8yjpdhDi3vgJMShZdxdWBmHY5cIyrOYXducojc3C8CICxb68=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/gu4vlAt8cZESuaGU7a7w8s+43llkD7gJns59eBXOfrWLNXYrI+fjZgB+qWH?=
 =?us-ascii?Q?zzHgILB3Du3hgciY1BEc/Y1NQlpb4eO6+NrxVneqBtpMi9ktiSRHt/8TErto?=
 =?us-ascii?Q?5uImFEuJzr7XF6+wO2WTjom6eOEV63IQ94a2RM3c5OlKu9J0F6eFl0UaD/kk?=
 =?us-ascii?Q?zQWNrioN1HltPcCgXn4gGr8oqB1M8EiMP97Mu43C9u35vb/oSQ0HxpaxA28o?=
 =?us-ascii?Q?UOpeIp4IjhELp/1R5Fy+W3mT7Me4IMO/XnK7pBLPcwDSvX2IdLkmFIMLJx5y?=
 =?us-ascii?Q?zHEm7MGlHzWPUNTAk58ktRKWOf7zdKajXPx8v3E2ygFjKl3kph0eoDv8ouco?=
 =?us-ascii?Q?IvQwMT5rQK4HlPe2C2+KDjZbkafap5/DAfj7sZ+og1J8SERVPW9vJ0XMMGq1?=
 =?us-ascii?Q?KVWySIkqe1XUlhZopM0U24eJGQNeU0Nt2pe0ZazbMnaTVrsoLLEkTphGxhyo?=
 =?us-ascii?Q?8JTJY3cVrGetLSI1xusoziJrsXWvhHovzY1iqMoy60xp7QoiWynCKRtR9fAs?=
 =?us-ascii?Q?NBcIARN3jZiZVMcosRF5vStCEP1gGj0O4eFnje/Rp3nTJ3BFu6y6JelyPD+9?=
 =?us-ascii?Q?LLgeaTkLCAGk9FJWyp6Y1OWawWte3WOHOY7/Y27q6LQvWuTjLAzEgxZmchSS?=
 =?us-ascii?Q?wL+J6Hh4baG7K7EWKnJIo3Ql0Ps7dtXW+WbFED5eZCe54haABBlhFxpd8234?=
 =?us-ascii?Q?MjaVDyscqUWiP+ujINRS7l+1JABa9FTD1Fq5kcDohfCiOPkdohDoYrcbneEk?=
 =?us-ascii?Q?66MHqn5QgmqJnucqDqPIvElerOVxdrx9gmCJqryP2S97eBCE2vKS25/b4qqR?=
 =?us-ascii?Q?LLY4p0g/tgdY72X8j/xuFUWFVGzU/KXv9Px6BsaX6eKl0yturgdEhed5xVx5?=
 =?us-ascii?Q?L0rHrGPKIScvYvnQFRIB3w9NA9nWnFBAQKVb+IWx+tHB0R4c+OE1+0oZVpKy?=
 =?us-ascii?Q?TZnCNbEKQqV7XJnQCkN60jeV3509uAAKN1dQlmuEnOwQYC/LoOkhL5qEEVZY?=
 =?us-ascii?Q?WgCWd2IljT1HjPR0R/QdRbZLhkF/xMV0gf0tPlKdgm5+CL/O/rvQIq4M8fuL?=
 =?us-ascii?Q?ic/nFhpNW/oDQNG053PwLI1Pycc6PsEbwNBLtKXF2lRmmFnUpPgwmkyxzSsM?=
 =?us-ascii?Q?/sPxFqaYNokCkaBGbixiCvgPTUldGC8xd9+Jmn33KNUvOlJW0zWqGAXhpQ8S?=
 =?us-ascii?Q?sy4tiZj6mm2Ghq3MhdoadTrqnhHV9+cgXmj8/Kcfd/kEyicbgl8DU+W9QXa5?=
 =?us-ascii?Q?kIAtkawZRiLFkVAReWf7wpDftz0hGg+pV43EHLFnVoEouozSqlmqwEYPApZ2?=
 =?us-ascii?Q?rX+CFHDZ/KQB7Z+LiuM9B69gsu6b2TcTwbFWzdrfRLONrZcsEphyWQAF+929?=
 =?us-ascii?Q?DV1uPaLRrdLuDekdh9xbxqzUNzrab8zzcPRSdNM01hX3xABIlBvHJzp4Tw8g?=
 =?us-ascii?Q?tVuS3f+Z7PEKoefUBmqiGPPKIzB9QDeqHlB+psSWTOEoTVgOS0LBbrEwpvbD?=
 =?us-ascii?Q?+qJEI61Ts1uzrvl2Psdddr0RvXKcgJTUDD6SXJ6Y46tUdvdaQ/oBMjlLQvQ3?=
 =?us-ascii?Q?4kFzI2NwYflR10T2SB6EVUmwsh5SJbxBIoyWXuutYUEs4OaV0MMLwbXJoW02?=
 =?us-ascii?Q?ByIKgRzXXZFupnE3NVsmXbDFRxlf8BYh8IdKfIcH0epNisYHbWCRX+8zfAfi?=
 =?us-ascii?Q?HPLM1JNiD/ySAnvzh7ea22rxsqgyJb6FN9jqqAJzWrkg51SIbnVTaoY8r1AM?=
 =?us-ascii?Q?j0sOyV2apw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c33119ae-c25e-4720-450d-08df5d4c0706
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:15:22.8187
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yVCZPVhywUMD66sszgPjHTCLUB8b2YRPG4wzBJ25RQD7lmE40Z9NvaIXtsqy7i+0PTmozRDuYZ9SaH8ANfUN+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF4CBE7339A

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

The series is based on the current review-ilpo-next branch of the pdx86
tree (14d4d49ed486), see the base-commit record at the end.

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

Changes in v7:
  - rebased on the current review-ilpo-next, no code change. v6 had no
    base-commit record and did not apply on top of Rong's pending
    series because of the MAINTAINERS changes in between (Rong)
  - base-commit record added, sent as a new thread, links to the
    earlier versions below (Rong)
  - compile tested on the new base (x86_64: drivers/platform/lenovo and
    ideapad-laptop; arm64: wmi-fn-keys), not rerun on hardware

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

Earlier versions:
  v6:  https://lore.kernel.org/r/20261208003109.1218014-1-dcemin@nvidia.com
  v5:  https://lore.kernel.org/r/20261203000251.1006053-1-dcemin@nvidia.com
  v4:  https://lore.kernel.org/r/20261130043245.758932-1-dcemin@nvidia.com
  v3:  https://lore.kernel.org/r/20261121033322.974635-1-dcemin@nvidia.com
  v2:  https://lore.kernel.org/r/20261119022719.3089229-1-dcemin@nvidia.com
  RFC: https://lore.kernel.org/r/20261113222755.1696567-1-dcemin@nvidia.com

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


base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
-- 
2.56.1

