Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013177;
	b=e92CY/x8rcrZeeIntutv0krqjt8va1+Bph5G9zQJ0TlOUdOgCsf2DYNqmOxRkF7ipA36
	 +lQ+/DCvSLgku1L7T9NYoRI7yDPLH3nY7jHed3p2L8OGZtp+A81ai0YN57YSG0CCmSvYP
	 Ud3Ypyh/VZg79Se/zhn2cFadb1XzBYLkSl2yBXbCUd8cRYUsrVi6Gz418Y3MXnNEGy/Uw
	 1q9Xv5cQfj1fWUQeZpobI2D5klCbTBrfhVKYHASeOgCR9h11X7hbtKcluxzCoN65JL79d
	 Ll56mMW7IO8eRshhoDgRcHBcb3EbB7zC2XxmSt02seiJqsJ5L8VgyoNNd+f3Ajf/6/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013177;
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
	bh=z7IAaMDYKOBZJ6eGkdM1KEN2er5bNP4+Xy50meM7cN4=;
	b=B0HfJW1v4LZqr+dTaHonaRrooUUYi17OQN0qF9wn67a0/ThD3wEw/7CcplOBRSqjUwoS
	 5Zgp7G2qlRaqFcdXrhszwBNTCzvmYN3qN87b8WxAAyJSlAR3QkUD/397RYITaD6tWxl+s
	 xjJzwgh2IhAJ0UThRQ/38ylxT8I3HbRZ3Nehj82eQNGWMnDyqhIpXOwbK5+ogf4xoVkl1
	 G853hP0i+emvHrug9jBNvUrzrIEY20XsI3D0e3fFtlSAdYIAPZq9UrspuVdaota71eG6J
	 5Qrgz8Sday+vEiVUW0ZgCzQNlkziLDH/ynCa3eoXr2zLCVD9SNWwcKbSA0Q7H/n6lBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PTYlAbKh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011060.outbound.protection.outlook.com [52.101.57.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56E4606A331;
	Mon, 30 Nov 2026 04:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56E4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PTYlAbKh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jx7LWWsORmAAQ6eOXIeZUGrTrvrwdrPhKXTHHBrbSLGaoqCiHaO0NK4yW4cjFiRUGvm/RAmHqeairGHHyVaRJIbKFnoUAVB6+iwvYrNLtmnfSHjMiFAYotYhlvC+eMxYnTvIl1me630bBDme7xz0YdStH+S4NTSztFkM8U6XtDDSMGQyionXJp45O3uGdNXsQe19UhepHqnYyO14hPOEIEMsLqtDEqYOFA89Jz1pL6dT7wyGNffCIRJl/JopwzFW7T7wvBcZXMMdPROutp35+fAl0KHF5KrNXxuSExJzrzF4z7ScfeaB25ltxbAWr7xh68xZryoYdxao9IFEkHIcNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z7IAaMDYKOBZJ6eGkdM1KEN2er5bNP4+Xy50meM7cN4=;
 b=XRKNGr+PIVmvm8Dab8/FHkLp0ZCwR7bPUExK6aiA0VPJcATU88rj16cEH//83K+s4MP6FszrP59TFHLa5eDnrWXDRIBssqfBad1exjzRY+AKD4D46hI5a84O+TZJq/5VHDkkiVdujGSPC1/rqeH7UMUQYm490RLdu87ezU1IFAodbzQZ6n+18iCKs9X5Js7pZo5Y6pMV0K7slG+j9/ixi/X2RXKV4EwYTYp4NXReW9OVdR4nmU5ZIgN9uJBYcJtHeM+V9JhiQ6WRCwKEt2RDeZ6ir1Dg1/opUA3+4rRursZEn6LCtCzaEf4Lbm+btKAPQ3KC4Z7q7kvJDoNWeQ2bTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z7IAaMDYKOBZJ6eGkdM1KEN2er5bNP4+Xy50meM7cN4=;
 b=PTYlAbKhD3jpt3RCCLCUvAGhsXw04DlXvMMu7KY4m3hhTV1g/lGU4gGLDyLIYv/e/jhl+hKPK+syrpIcn1PaWRQh7o2EFjdEVZjLq23uVrv+Cid6ht90wQlirRG9eUe7ipyum+CxT2+SBTx+0EJ2qO9jULPrCQtAiU+MnCljc33yxh4sYoOaKQi5qeSxuSR2C/4V5ZijKENOTe52wTZi7ejSlp4Ww03tOmHPtZuOxpwQHws0lJczjJNLff9CfHO0GfsghYr/FGyPN7JGfesJPivcTxhp+htSC9E0cHSUGKwsvoJ8RhuWf522kSRUjFfGZ3FaKdOPVMHU+KxXUmHOEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5102.namprd12.prod.outlook.com (2603:10b6:5:391::21)
 by SN7PR12MB8436.namprd12.prod.outlook.com (2603:10b6:806:2e3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:32:52 +0000
Received: from DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4]) by DM4PR12MB5102.namprd12.prod.outlook.com
 ([fe80::36e8:500b:ecc:e0f4%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:32:52 +0000
From: David Cemin <dcemin@nvidia.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	W_Armin@gmx.de
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	xy-jackie@139.com,
	i@rong.moe,
	marco_giunta@outlook.it,
	ldemarchi@nvidia.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] platform: lenovo: wmi-fn-keys: ignore the keyboard backlight level events
Date: Sun, 29 Nov 2026 20:32:45 -0800
Message-ID: <20261130043245.758932-4-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130043245.758932-1-dcemin@nvidia.com>
References: <20261121033322.974635-1-dcemin@nvidia.com>
 <20261130043245.758932-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DM6PR03CA0092.namprd03.prod.outlook.com
 (2603:10b6:5:333::25) To DM4PR12MB5102.namprd12.prod.outlook.com
 (2603:10b6:5:391::21)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5102:EE_|SN7PR12MB8436:EE_
X-MS-Office365-Filtering-Correlation-Id: 4849ce75-7c2b-456d-9ad6-08df4e9aff6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	mchI4wU/Xk7eTRXddtrZFPNT8GfE1+9bOwIZz4rukxvO/DDk90LPoDfKC5sbIQ2C9h/B+fHW7IXT2QbPMb5XSc627V72YnttXpQR16IYFVSUOv94fPO4NSswbB4GRYMeRX1ZaSgr9J3/FBgBUvZE5EsOmZk63OGShaJdyAtAUybooPDMg2svzfVcE8Uu7fwprqNu91dOWdkvDiu6sACppsAbqR0Vlyd4xK7M2iTwUp/Yc3d/BwLeRyF7IHl4x7grTq5n9cctN3h9EQL/NZ3IRHVIDAS2OQDfmI+DuDbXiu1c16XLqtU2o7DirhuTfQJ/V7lcEHTZ7kWRwqBUpm7HOGvozK3ld8Y/hWTbZvk6lxrEZqBz4mSxcd8J/yao2oeCAb1/cEAOC0Wgb3Erlr740qoxhmZaP27YzZSM5j9o57n+fp2zl27UawlFGAtACCJjCNNqmIeLvfK3Q0PrKZ5UzR4M29a5BzQtOODz0RyzQi4NogcxKk0zgGZQH0vileq4zuTW/utIFN81TaUTO9UjbgnaqWGIYMURsZgWaaD2SHfaK3i2oYphYdiDWl0tMbV+Oide2dUlXILoJKzGd4ogjlP9DWlc+lVtt6w6gBoKjx75mY1kTaFTmnu/4qe4esJD11KhMGloW+ymMA3vOXDHwRcaby5nVDkns/w66Y0LQYM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wSKoJZQ0KVcTZysT9GJuGILuZjKElXiyWLscUUsI/uUKy+AgZThn43oK6HD4?=
 =?us-ascii?Q?ndUMNS+FFfLINmBGuzxedgOEXC7mkNxwSMmrbfWhTYuGWHXBHUHgt+iUiVeS?=
 =?us-ascii?Q?akcZ3i70TCVk6ddwrcfNI23oMWpRAYS3NtvHupIB/akYLPrndZnqT+uL3Q3x?=
 =?us-ascii?Q?dn8A4Lr3AjPwpLr8AmwVtMzIVfYZ+4Dwffnq0TdXcZVu/6zRVlJ1aqjVtd4u?=
 =?us-ascii?Q?sK9vJOamw743KsDxrLn+EtyrZOE43X1vAiJW82+AjVRa5Qv7V3D/bwGaZIgn?=
 =?us-ascii?Q?hRqcyUNlGSNo3mba+q0fpJZOIYrRywFnEYafxhaXPHfgJElx3GxUH53eiT+R?=
 =?us-ascii?Q?tj/ZUT8CYOFg1EbO5ery7YtN3WsaJphdzoPCx5d5pNkuA6DVEX/BRrpUyERG?=
 =?us-ascii?Q?yQMBwg0xwF/a/kOv7Mg7aFiYrj9TCO+/BYpnqkiifwjD8RanMAubVV3Qr50G?=
 =?us-ascii?Q?pqeR07JKhpmFrAP4RAp/QUgR5ImKadGKYRH8lsktnSo604cIe+xW6oJTHCIM?=
 =?us-ascii?Q?ECOD4ocS0V+6BDWNcQcIL2O4r9NVHcyujhORkILTG53LWazs0v/VF2stEQNT?=
 =?us-ascii?Q?dl+KfSOYeCdOVzfgoqJRNolVoWdCh8uTsVpUYQVb3ZYUPjnFQDTucvpxqAjc?=
 =?us-ascii?Q?tBYnzGJNlWsx6dt2H5tQutksRg6RkHN8DKUq4cRjBTphQimfWO7Q7gsa9n8d?=
 =?us-ascii?Q?78K8ERyZtqihk9Um3czgCh5yazPPVbadMstrGqrm+DNgUWQqKD1VdCOBQa42?=
 =?us-ascii?Q?6yerNiVeS0xdo61RHV4kspv/prsLqu1v2tW6gG/vh8I3KLyeakiiczYkTAdN?=
 =?us-ascii?Q?arZDxuBlrimItlS/LBOOjU8LLztm6O6t+i8jYfY7twXkNiOj7BLWDX8PPh7x?=
 =?us-ascii?Q?KCmMhUgOH/3QJlk/yT/WZYIeGYA+uP1+xmWW7n97CvsG+aRJhZgpNSFvk+OY?=
 =?us-ascii?Q?U0YUIR+2Sb9jNCIHvnygmDejVYJjyik8zmyVaGcH/cFTViPYpk03DoppcnMa?=
 =?us-ascii?Q?QYDdAaC+9QemdIdos0s7+Z5lWbM5oBxEA0eQmikjA3SAQoSNOn4HbElhxZPQ?=
 =?us-ascii?Q?9yyjXwKc9i0NaVe6xolNofPfxWVCFNEkgcjATRGTMCJitSsQ+5Wxeotx2EEE?=
 =?us-ascii?Q?wBzB7Ab8WxdjHgOyUSD0bNlyf3jUj4Kaw462MFpBGiygyrub3AhefyPsGCPN?=
 =?us-ascii?Q?zRalhgbXxUGGhZ1+FHsjqgflFdgvqul6WPjf5oT/jCJUzyDKNSc3/qNWzqVt?=
 =?us-ascii?Q?eDIpj8YmP0B/aP3cEtN5y90hWJRoDVNKtUh7Lof95aesGRy/DIeeNRCLhEHa?=
 =?us-ascii?Q?ma1AXs0UiAWj4HLhvFxE9NedqcbLo7txw0EN6+YTz+/IfyIhBASwn4POXkRC?=
 =?us-ascii?Q?xfJmZYpg7p4nHhtiXAD2zg3npqkbSPquMlmlEBmFhwQZCHAUIJuHXtA6/TJi?=
 =?us-ascii?Q?gdkfBmpMUKW3XzOw6U7kOLf11GDPN8FIzrhKPpGBfoEBWcxBRnceE/RYxeh/?=
 =?us-ascii?Q?YP3D+Q9PHioDujEH/jT4GCxEO4BXEWbhNrRYZjSVG0FW+th0sg5eP1521WCA?=
 =?us-ascii?Q?meqKnKoZ8iixnV1L1WGH0Nvm/lolDXTOstCvcaSW+mG/njTTTG5XHoooYncp?=
 =?us-ascii?Q?Q3LCNbtzDjWY0oBgglq4EyQ5lLatNqjGUjHnjBp6xOlXeJVUWwyKgxK2yjXQ?=
 =?us-ascii?Q?h0h0rXE3dh/7if7SoIxcZdgK/b6Gj4sXjSpuU7ReBfOluNVeChnHByHKNhwv?=
 =?us-ascii?Q?u5hTwJle7w=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4849ce75-7c2b-456d-9ad6-08df4e9aff6a
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:32:52.8032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dV5n+ulYtR2IeMToa/4oBS+lbWA1dNl6I/46Vc8VpBBx/eSZ436P7xMcIREsfKZ2dyVKlq5EPo4r9+lFbXQPsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8436

The Yoga 9 2-in-1 16 reports the keyboard backlight level selected with
Fn+Space on the Fn key event GUID: 0x40 for off, 0x41 for low, 0x42 for
high, and 0x43 was seen once while cycling. The firmware changes the
backlight itself, so these events carry no action for the OS; add them
as KE_IGNORE entries so they stop being logged as unknown key codes.

Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/platform/lenovo/wmi-fn-keys.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/lenovo/wmi-fn-keys.c b/drivers/platform/lenovo/wmi-fn-keys.c
index 7c701e6dd255..95be423e57c8 100644
--- a/drivers/platform/lenovo/wmi-fn-keys.c
+++ b/drivers/platform/lenovo/wmi-fn-keys.c
@@ -71,6 +71,14 @@ static const struct key_entry lwmi_fn_keys_keymap[] = {
 	{ KE_IGNORE,	0x02 | LWMI_FN_KEY },
 	/* Esc (handled by the firmware) */
 	{ KE_IGNORE,	0x03 | LWMI_FN_KEY },
+	/*
+	 * Keyboard backlight level after Fn+Space, handled by the firmware:
+	 * 0x40 off, 0x41 low, 0x42 high
+	 */
+	{ KE_IGNORE,	0x40 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x41 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x42 | LWMI_FN_KEY },
+	{ KE_IGNORE,	0x43 | LWMI_FN_KEY },
 
 	/*
 	 * WMI keys
-- 
2.56.1

