Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628536;
	b=FHoLoAok+i+2xFbagKLU1xBqX6JXz4rnVw7SN0i1xlynWpJlNDP+Z/HnJOoGnYqqr55a
	 M/WdxerURMFUSAb8tKk0gRy5+yW/7GcmwgJf0gUQtioCj3p9Dbl1Gpp0O6PT0sw5PaFnT
	 tYVR83rxBNyVoXy9+6vRIWWQnchTqYy78V6BwC6m9u9IoLXH2K6FDML4zn3Z5mqfA4Kgh
	 HDZ8NTf2pIeFzqxYpTXDOOfkyR1KB2N1r6eNC8tio7/GYSQlmc4HY3joMNY+66kvxRVff
	 VEVRF3HaBwEB9STWiZQeu/lkva2ZijpZdEIC8AOck9GRkHcNVTH7ikvhFjrsbCmzGOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628536;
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
	bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
	b=fEY2kM9BEsZIN+UAFV7GP4xV+oqK99VQuMrtAN7M8M6WRMI2Xn9PjPJUIZ3UaxS+I7wS
	 r+xlMuBow68DMe4k2/LqJJDUUzLspCAfkv7RrdAC0dGDuHHIn4BSCf0R0XOMuu4ANbdTG
	 ofYwshZFhqrhtdOScVYWkpTUxVDYoYtNej7wwNU8fG9IXEwNuIC1js712fQSxww9x0B+t
	 Vx9eh2n3LuhVY3wru0zrdgOLlxZYmNYRSowy+giWmCTf5tRInV5+jr2npRrYOOhk1Byu0
	 yuRmk2HMZSSvj4FieBXNdcPTXVynpBbE5LXXktzZcldA5XsIMjOzwuwC2mrKcnAT4lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bXhRKAXi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.58
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33CD606A69A;
	Fri, 18 Dec 2026 21:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33CD606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bXhRKAXi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NF9Kqh391SJwEMHg2GoeV4ohR6DhyYPe2ocvU8zy9qoM9UhLeRdFm4EuDi3QGDF26i1qWjy99SZArKsUnzP3Apaz8Chk4v458vP8Mz5E5SkB1CSntaU9xkSIQbPXviPk7lk7QBI0Ylx428VMisBlNJ6rnmVqDryHm0Agb8FT3qmWm2CBBrd3XAAL4JCVTJdzsTXw8NIYcuAHhAGUSXY+zZ7vRA5DSQ135Is5cHf9jqiGeSWyH8LrFfw3bVAGZAAHE7kAQQtjmgADiZDG3Btu0pGAMdB+CCaZoqfXb+9yKSpa+Mexk82lfDefbKQ0yURQSTTBxoxpZM1cOiXiNnNwjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
 b=mDidY6NHa4f55RJI4mVaN6aisSygLiox+KS0rHYcc2ByH4rFGk7SmuOMUS1N/e0+E/oQ/ZG8Iac7i3TvYcai/CgzPGMmrwR5z7IW7AdxfEU2srgNTD5csEkwvLKBadNf7R6/lz/fA1O449ZUKnTGEHdkQAdcfhGVFyuMawyeJKnhDLo+Stn6IdrLFpSPiV9nRZ/ovccg4Jf5drhO5Q6LBYQCIzAJlUbVkxH9GbrxVC003Mp+FFioxKfpUSaR8NqiVonS27e4HAhHSjUmbcz86vZG0Wu1ZjMbcbL2TvwPowNReGsxqV7hISwkSlHhvEMcEW+tbcp1zRV1cF4yaH6xuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uFGfviS1AOtzvXO+aXFmNfgUalXAQvVo8BnF4fEYVFs=;
 b=bXhRKAXivPoP2PyjxFqYRW++QW11YTfqdylqTbrSWjYZ0JR6Dd74te1ozyxHxaR9ChUICqEOEReHViDHvkhtxTiM+w3eWUJiF2BffrT4pGfdiivCCQMQIffQ6FqA94/+4xq6VTqyAHSM7/jjTYju0IH9FG0nOggkbaTq0uPvl6SwroCoOALQlSOzJcfNyDxuPh2RXR5r4tu2eX5t5dPHwA4u5BMvoH0EozRFMY6TGFAnW/aCxcJwGV3EaH0w5QpkVAvzAy9pDgnDrrBXbJpLc9cvPNlxNLT0VgEDNl5tnfiI4XAKIHVsgeXhao9rp1SROFGF8GWOhIT7sTKGFgsfzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CH1PPF4CBE7339A.namprd12.prod.outlook.com (2603:10b6:61f:fc00::60e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 21:15:30 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 21:15:30 +0000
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
Subject: [PATCH v7 4/4] platform: lenovo: wmi-fn-keys: ignore all Legion keyboard backlight events
Date: Fri, 18 Dec 2026 13:15:19 -0800
Message-ID: <20261218211519.1993558-5-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211519.1993558-1-dcemin@nvidia.com>
References: <20261218211519.1993558-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0235.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::30) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b4ebccc1-5ffb-4d6f-d8eb-08df5d4c0b5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|261026121527099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9RKL/g4sFVI3LU/ZJ7oOy7OqDLHXyTcgjCHqmEOTug1iY3MmE5yU8elPt5Wwr4mJUaLUgemQAt4L1+phz1M/CKAL+WRHZC0OiDB52r4ziVmxveUCAsebg1rYD8i6JcLZ/TzS/OqPK4oRBAd4iAGYAM/sJkhVgXUnpzu5PlPyH4jqsHTAvWH3x9y2iMsqjG19+INDKZISJiEA9O6+AHGeg8IDh1dZdI6Mb7EofrZCdei6cPlRzZBWkFbRvl4PkTM68p0Svc4uO1P3zFY14a+Zvsmsn0rxSCRBlYelRWuX2sdCg9+i9tjDd+IulmuB517I5H7owmsfPdtDDoRlDpa0jCzc+f9/fxqi7HduExHcO0KxbjvY2oXOiYJ5pte+US7tyWsbbkDn+ZUOIwbXbM7Jg5SCB36EPQUwq8Kr4WvrDbqI37uLXdhyBobJ9l5/iFrnWxQodTlZs+nuUuVtFH9fkg4s7BDviJPzAwKRjhDnziWjthFCa2O0nWT9reUMd6xlt6jhXyZBq92zXP0RFEm24FAUlrTrHa9aAye380CBYzYJvf7p0pJgiOyafra3ZqRoCtrkVFcdKjdDbvLu+Inm9Hz92YLf5R1zhQKToEJAVrpaICrXgsVAc4di9B4IlFJQrcilY1oA7adnAlaDTLGyIXnyIxTqFtv/CHgDr45uLZo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0zWSvXZHBOEUPRrVpVN/f77KRUkA+HSFGYZY+dPn65wQdoajPx6DC1/lgkoo?=
 =?us-ascii?Q?eMSQ/8sUeoEfRyV4RCRyoIKhCyZHKuroZB9LuPtS7WTpllVnmQAqpvxrv6SJ?=
 =?us-ascii?Q?NPln+CYWL+WsdYeNL1/TH297YN+67FaizZGE0Lk+Z8cQvrYNB+jVmMql/gEg?=
 =?us-ascii?Q?n/cJwOIZg80JJfyWrqJWpOLC+0Xq+cjTYlkNINOOCaJT9TSKCoihGc3CV54D?=
 =?us-ascii?Q?Ti6ZxrMi2Q2EtkNARbFPiMnEG45wBXxf7DNEUldSh5UYyGB9lB+kAid0yx+p?=
 =?us-ascii?Q?I9JcXdfPJmxoYC8rSPW+6O6pgspI6dPxpFsbATt+B0E8TaTwY2UASw8hpmzf?=
 =?us-ascii?Q?rSd56a4j5WRXcYYD47SA+vRqSP3yhsUfded+muO4s2DXCQjcj1D7T54p8LFE?=
 =?us-ascii?Q?HJEHRcDWeKhK578NL5gIHsiMNTd++IPvH/Qid7ehLUCnBi0sekU8WtBGdV0p?=
 =?us-ascii?Q?c///Wyic0gdsU1N3bv5lcyA3iXxvdx0Ud9+GoQrhllkP71puZMp7RHaRpwor?=
 =?us-ascii?Q?ZtkdAll0eFzcyYYK3Jd6Nz88CZC8CMXIotNL7lXPsRjPZH+4STWySZiPQSEp?=
 =?us-ascii?Q?tEynijaduTAsSmY8oc81T1g82oNJmkqCiGjBKLGfOInw4K/2nlAatgVEvA9/?=
 =?us-ascii?Q?yjfaw6+khoYp9y2JsmCUxJl6UNjwfc1tgth/Z1Zp15g6Pz2EPG4AGXoDJibz?=
 =?us-ascii?Q?og0dOWN70sRfgpdd/EfZYCmaaQl+G+l7XXL6wsRnipFoqL6bCn+a3meoFBv2?=
 =?us-ascii?Q?oArjDqRmXIQLEsTc0jaP0/el0c/+IcTpd6Gkwy0P8hqmhpE+SrJv8Ri1pmN2?=
 =?us-ascii?Q?7UG2At6UQ7DxZmfpDmchQn/cXv5FXo0uCUz14huR3Gt0DLuIP4g/2V/qP8vt?=
 =?us-ascii?Q?UpSQGwKuo74w0TmbTd4B1a0NBIklQ0yvJ9C20inkiFxOIVs0TY2sLV3R3q3G?=
 =?us-ascii?Q?bQe9Ipoz3TQ9Bk7qrsWRU6sNKPwfYNS6pGf95bBabEZzC4sNKLsGHRuZfDPf?=
 =?us-ascii?Q?MqcMI8d119M1WeCaXmS4r0drScBezBjWxrWVcvKTTLXzfnTJ/qysbpYxvQ0W?=
 =?us-ascii?Q?FKYqobZHg7c53J9PCBsCNEOuN+3Tzn3l6IjPkQtEwk+GT/d1ivn1Gxo26r7/?=
 =?us-ascii?Q?9AXBkmNTsa5eIH6tXeo7U2HQOdMcjbe1WsQ/zxI9AMx2hP9wixsfEdsJu0yD?=
 =?us-ascii?Q?IOGkdKvvjsh7QCbJBl1gJ2kKx6u8LMUOn1quTe7fMQy2pqa4Eg54ex4fgJjT?=
 =?us-ascii?Q?NTysNSJjUHpBqb6E7VYikvvb/wGanGkRqVNPbWEQYvm1pT1hI44Iaf7SEJgm?=
 =?us-ascii?Q?MCj5R4dtfNM7wDLBVDdV7NexLnA8MJfV4f+5fHFZImt1MsdwXcq7SvZP0HIh?=
 =?us-ascii?Q?Nwip1Qa2oI78NGCMcycDxFvbEk23HCrYf//G/iCXeuNAzouSu5c4Qdswr1A8?=
 =?us-ascii?Q?RAc1fIpu2vdDifai7luwmx8fZB8XtdQLihuuvYQpTyJIAwFETFNwOd+kdx9f?=
 =?us-ascii?Q?zD6DQetofEhkzzpw1SYr5wgy8atCbqS8NxmxHEWSe18/DVtJvNIpDP6PaeDR?=
 =?us-ascii?Q?uH7jY+235HMKmSZhESQU82w5Kp9O1s4nAyIAyPUAJf3DCYofQ9qVDKkXsjK2?=
 =?us-ascii?Q?Iw3ViKYiPjhUtJOFj+/SNaBkuPDiNkN4I6WZuyZtkzhX4hLz1Kxy7FFvbdF9?=
 =?us-ascii?Q?7Emk0sqvcZYZoR3y+LmV4Grwq7GEdLjdT1HFLQaLS6QK3ybo53l9nzVEkPe5?=
 =?us-ascii?Q?Z9hi77JPtg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4ebccc1-5ffb-4d6f-d8eb-08df5d4c0b5b
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:15:30.1449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TQmBNWzWo1LNP2C1u9mlGUxmZsyS9WZlDAf7vL+eEa4J9WdiYq4ntmJyk/vBLESquaOHZ9LLlkYQDHRDPHtP0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF4CBE7339A

On the Legion Pro 7 16AFR10H and 16IAX10H, the WMI events emitted by
Fn+Up/Down and Fn+Space do not name a key, but encode the state that
was reached: Fn+Up/Down report the new brightness level (0x18 off, 0x19
low, 0x1a medium, 0x26 high), and Fn+Space reports the new lighting
preset (0x20 to 0x25 for presets 1 to 6).

Commit eb119fefaae6 ("platform/x86: ideapad-laptop: Ignore keyboard
backlight hotkeys") ignored only 0x19, 0x1a and 0x21, so the other seven
still reach userspace as KEY_UNKNOWN.

The keyboard controller handles these keys itself and reports the
brightness on its own HID interface, so none of these WMI events
carries an action for the OS. Ignore all ten.

Co-developed-by: Marco Giunta <marco_giunta@outlook.it>
Signed-off-by: Marco Giunta <marco_giunta@outlook.it>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/platform/lenovo/wmi-fn-keys.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/lenovo/wmi-fn-keys.c b/drivers/platform/lenovo/wmi-fn-keys.c
index 2bf5c3b80eca..ae1749e5d939 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -79,10 +79,24 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
 	{ KE_IGNORE,	0x02 | LWMI_FN_KEY },
 	/* Esc (handled by the firmware) */
 	{ KE_IGNORE,	0x03 | LWMI_FN_KEY },
-	/* Keyboard backlight down, up and effect (handled by the keyboard) */
+	/*
+	 * Legion keyboard backlight level after Fn+Up/Down, handled by the
+	 * keyboard: 0x18 off, 0x19 low, 0x1a medium, 0x26 high
+	 */
+	{ KE_IGNORE,	0x18 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x19 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x1a | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x26 | LWMI_FN_KEY },
+	/*
+	 * Legion keyboard lighting preset after Fn+Space, handled by the
+	 * keyboard: 0x20 to 0x25 are presets 1 to 6
+	 */
+	{ KE_IGNORE,	0x20 | LWMI_FN_KEY },
 	{ KE_IGNORE,	0x21 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x22 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x23 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x24 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x25 | LWMI_FN_KEY },
 	/*
 	 * Keyboard backlight level after Fn+Space, handled by the firmware:
 	 * 0x40 off, 0x41 low, 0x42 high
-- 
2.56.1

