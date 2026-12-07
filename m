Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682087;
	b=GS3/UqqMgRoeZrhUrBq2umN4ioyH4n693MuKjnPWhYIT6kZCHd5ehjDMsbyYHhBBRRyx
	 RPE6TfILxxQPFLnAm2wwlF5+UAKIPAJWlk72ADWmWRAGxggVgs0RymYXB2TagdqKFb5zp
	 VDKoBGkKac1ozhx48m/6o8wUJIsaGcNNLfk87M/t8hYoHe7HZu2fNaK1uHAHEQ0ICOOI2
	 x2wn2E3FQqFgb3AVY2AKiztis6SBuFuhpH5VhBDFJGCg7Y46/Q80Qo9uAKzoqhg2M/oJw
	 ncKRk94cTuw4BiVNq1fc+nXvxEhnOnrquoBIZ3M/xt/8fv6Fx/bp4xZ/6fTji1CR6dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682087;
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
	bh=oDpnPDz11b1ACoFbyakjOtlN6tXAGhXB67WHDTfP2JE=;
	b=Tef38j1pS6mzNtg9QGTHmq0/pD14fT55DJnanrAnvZ79cZg9pcKBsVFk+M2Mqk0z4/3Z
	 wCTlsARHrcpiMQXK3e7lZQ98VLnDK4AZV85g+APEQWpMTCOJu/TJrXECfrKgWynB7laAU
	 CGVmQ1y2aJybIcOMEp1GVN4RIn+uw8d2iDPSdV819tiIG3C4cb+/I6MsqDfB4qpuxps2i
	 CWMe7QwbmoDww+K9/E72CpgaBYj52ss1+YsvuBaadZC1G5cVBc+h3BYsqnnYXS6m+Pryj
	 sOmvnahvZodqYb5BHv/z199zXJVZXaSyaM0ddoaU1weMQKX5lCjOa3dEy3VdvhwZ63w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Z/i450kl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011065.outbound.protection.outlook.com [52.101.57.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB7C606A69A;
	Mon,  7 Dec 2026 22:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB7C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z/i450kl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dv+ktt8b4onW2QdpiLRq3TqCPZLbhKkfliSR6zkuaDxOlbHADGQhFPbnyoXsjZQhfDLnI2yPvzu7hz2f7aerwK9j6bo1f1YfRz1/Nr0/qbW2WAFU7C7cIzK1dDAl04cla5kYupYIE6X/5DCy+Icd14b8Y59Fm1QPfhrz0lsY3cEEvihSIlEzCpPzWVIAeMEwWFSrE2VoOKSUQiSdcMwSP1z5oJNj1FAT8umPk5RlJzuuGpHbi1I9pCltoeV/w1dMtq70Xh1wrEsrmRlcMZ61bVrA9xmzK+6gnf22KouEVbxEejDXAKG+aigKlCfNpEmCbKcDHO3BJ6cKvLEY2TKnIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oDpnPDz11b1ACoFbyakjOtlN6tXAGhXB67WHDTfP2JE=;
 b=JOu+RHN9h85jJCoTdWCUEQYBtYy/kTy0+32gfqzEtR/PAvXFRuzbcYfoDVsI/LzUBuJK5h1z86zVSQKikd8V1ki0kyXEpTWh/8EvirtwZv9NWcs4B+erJnY2Hz31bW9ToTS5L+Syye72x/XPuLcB91jn/8DR7QZfusf71Jk1b7B9u+PNwCE1xepSbEWCUbLzIoZabWXOvVhEtJ6PfxQ8SjIf0H1vwT1RyJczz24mpkyZASm0BrAahZ/TfpjJNS6eu4vz7jgSKS4FcKdr/q31cainupnS8EWB+VfMl3+bdfuPTmv0zsAo4fo753afewPUL7s6vF1sKK7mTys7cfmUjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oDpnPDz11b1ACoFbyakjOtlN6tXAGhXB67WHDTfP2JE=;
 b=Z/i450klAoi8Ua2/ai12jHDyowj8/0Wx/Z59w5V87rhHq0J1MC9FC3V+FqVRpc0k7/qbUQ9zwkRxGLi822/EGfQ6rapOCOsELD/NFzRVEgNwbkc0+sZ7CJ0WiX+XnTon5bYY6kMeSJs2mrTWCV3sOXeIRH7yWe6x5G/aOI+fQxdbjMuNal1AVt4JUCGk9CBXX3S7UBUJScL0maiGXzM96Fuk8oDsYh7nP4KLhqmJW8+cUtXFiImLR+xgiZOG1Cs3rplQ7dRL+TjXPLRs4SFFu8z8Exri+hsRFOIHm+RXyVwDsA6h6OCpz0BCiOW1B4rpuewnGJg6qXDMDaIMMz0jog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB5786.namprd12.prod.outlook.com (2603:10b6:208:375::13)
 by CY8PR12MB8243.namprd12.prod.outlook.com (2603:10b6:930:78::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:21:20 +0000
Received: from MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854]) by MN0PR12MB5786.namprd12.prod.outlook.com
 ([fe80::ae61:c9b4:847b:4854%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:21:19 +0000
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
Subject: [PATCH v3 5/9] platform: dell: laptop: Compile out i8042 usage without SERIO_I8042
Date: Mon,  7 Dec 2026 14:19:45 -0800
Message-ID: <20261207221954.74225-6-bmak@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 34e48500-575b-4b0d-5bdd-08df54b06ae9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	XwrSx9OLTTTUiuOZ0aZtICT2Jv8Jtvf3Qq5Pf1wOxqKlhUHcySWRGRwk3Crmi1oPrfGO9Pc7DaPHyCaq8QhK66CKhovqDYc9qHmk9UTPEYtEzEWD0/hS+QB1yDL1k5NepDFkXq6dZeolwYa8uhbvtvJ1r42y1on+LQc/VOuyWe/W+k3kql+7Yott69fJAbJSuZEwUsZex3r5EMi/FSRuYhnMZXNoDnem/jzuiqr4An4OMBpjdLIQOGK1+dAT5O0YvrSxPYmWm5MUYLlgrdzG8iKPvyyj3pyC+Sc/wZhpyrtSPhw6H/O0GcnOqESpx5fzIHd2nUQG6zDvnoFS48QPYOlLzzcpJhi3VHZJihyjqxTPw4zJqPZPgvw5cntHM87jNJaPvYV41al122KFskqvKXo7d4sxagtpDYPZ6h0hKs94wRnJwmOLialbuG8zGHd6ztOC+GYbIAA7m2P0TrWPTczptYBShWQspb8sU5ra75PwAmS111hk9QeleRZ22bRogmAnRyA+0U5lusggi65qKJfyItC+TfB/A3266mLRxOU3FrcSnNCS7ahQ/YSpo4tJKxnXtdE1ZaAlUOR7c9/MsOY7iMyG+EOwKex5Zr4Syg8p0mv8edTi8DR92h6hsk9/CnzzZxlPtk8vYUxrIVcmyAAgg9lSqk2XrsaI1VSc26c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB5786.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Rz8P28HWTt7fu3U/phDT2+YzuMqc3WJyRJPf0xkg2P7J7vQIfrzAXApfpiFD?=
 =?us-ascii?Q?KNMBLwfHsEl+driAwe1pEc+FA3ln49cHYR4NOKoy3xrhvvwbWqjp2F9GFKVH?=
 =?us-ascii?Q?u4h2P6BTIUbiOJ5Ep+S3j2ObUSTJwRgpkA1U8WAwlaKmfGX8anXq8koyZtsC?=
 =?us-ascii?Q?k1VTQaW/BjVFNhAX1rrVKltA/qG5o82sQMqFyHAX3OXJOzHQaw28gdgA1HSU?=
 =?us-ascii?Q?peXBrEW9pfWaaVRFgmphPHVvn6aoSNM0whnOXlZoyAfqH36+aOcMyDRXUxuy?=
 =?us-ascii?Q?4u35WjLE/rrgQYGkH2ZWybNOONcemLJuUK0l4vPj9M2KlewwjRQrzVBSNeJq?=
 =?us-ascii?Q?vwxYr/j75HMjkMCiT7M/y+UY5/q4EWKeyILvkPgKccInhSvgklfUK6MEa0DM?=
 =?us-ascii?Q?ZeHIKZhab8ngnUz9FZvZ7q/bRMiDn3Mj+fyHqKLw3jUh95x0sgr/NkOPcVtB?=
 =?us-ascii?Q?FXjum3E5b/lw7YgSTGl4DKq0wzQBhI8TTlWOeWIqTurmPtAI0GKJCIcJ5ObL?=
 =?us-ascii?Q?7Zp2Uq1TBb7Wqazr4RdRddzzAAb5L0exg4qF0PotUvRSP4T7MUXgygQSlN+g?=
 =?us-ascii?Q?fq29GvoqqBaSbVbGku+jp5diyzsyXK/GF1JcfeFoEmRBQCxxXHd4BqlRTdJ2?=
 =?us-ascii?Q?1d9woeg7wGNPam2ZLstof5PRhXdRYolt77D+GKqFzNIk1YXkVP5LDCO2xwzh?=
 =?us-ascii?Q?fjPLOdolFKcDmdCQ8kdv2K5sQPKw9W4znuij9dA90DtjG3mN1HnB/r/5F6aP?=
 =?us-ascii?Q?Bmrf1XDQ8vAS+xj3qq09bQQRPDt7ZQd3PaBTJ1cC0M1JPeCoddA3mVKuwoqM?=
 =?us-ascii?Q?r1sWh0RbLi5jWMK+nRXOZaxJsE2r2udI6wXkmeLkghM+SVj/3v9sZyv8KnrX?=
 =?us-ascii?Q?haLJ926n+mP5kht9A7SweJjvS0K9n4Z6UTMMP4ZX6qdjt7V6aPbPGXKBKItH?=
 =?us-ascii?Q?P4of+e2x3DYfP1tB2ZaAXibQfcamUCDia0pXHisACw+rBPf8/15W5zciD94d?=
 =?us-ascii?Q?/zegoQBxAwuxDJMf2hwJWqi27edW6lLOjLU7dF3K/pkXHFr+ps65C+NO+HVi?=
 =?us-ascii?Q?7zurwifvYuRCvPLFYF0WPrKHto4AMfgpnWoqga5cLbUB4lJO1542vZHrSgF/?=
 =?us-ascii?Q?e/BXX36qCGUDDAiRNcOA7X24bK/VCTbb93LVhrse7Kj+g9G36++kJpxX7vg6?=
 =?us-ascii?Q?JZvhH4CM8njWGbYIasRrNQq9ZZkZy8+tZ5U7xtFx3n5xXOML4NXEbr8fdSy3?=
 =?us-ascii?Q?MnOqR5DyjjsmRSXkRgog1gNC6kvNMHFCMiXk5GJK6s4PfOBe7GnNn/y/f/b7?=
 =?us-ascii?Q?MnFyULtCf82F7clANYcU6N5TQvbRm8DNDj0b4Lnmo8HJFSje0UqMJcxqrOl7?=
 =?us-ascii?Q?Z8x3YHxgsqD7GZmuY6qL/OTnWNbAkZ7YCjNw/5/p/f69D6i2FOTMUGAwuvVk?=
 =?us-ascii?Q?hV1giTAAaU9ltf2rzDqkoIzH9+34XduHkpko2THK8PaOES8nxXmlJkR90hqY?=
 =?us-ascii?Q?/yaOS6XD7YVFh1qV+Lb6/Cfhyc5eo2tcCNbg9/NCTNvhb8tTLRlxrMyVJj02?=
 =?us-ascii?Q?/5vT8MJF2aLfTenS3s7nK/QnKCayR8lEAA+2SSjdem103eGafMW21lO66Yse?=
 =?us-ascii?Q?tVoyt5oCs2DSOwn86UfMQy12iFIrAIkYTjowl4MRE0yMTwQ05gNoR40QI3Nv?=
 =?us-ascii?Q?c8I+wxMpkdl+RYLy/gQNJ+5z4IMVodORiQc7s26uBRilit70?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34e48500-575b-4b0d-5bdd-08df54b06ae9
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5786.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:21:19.8752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SPD9KA8YrulAwERMHijYhi9R6TpMepg7gZnV7bu5m/cur1cPCNz4eMEBBIdM9HZI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8243

dell-laptop uses the i8042 controller for two things: controlling the
touchpad LED on certain models and receiving rfkill hotkey events when
dell-rbtn is not available. When SERIO_I8042 is disabled, the i8042
stubs return -ENODEV, and neither path handles that gracefully:

- The touchpad LED is registered anyway, and writes to it do nothing.
- On Latitude and Precision models with a hardware rfkill switch and
  no dell-rbtn, i8042_install_filter() fails, and dell-laptop fails to
  load entirely.

Only register the touchpad LED when SERIO_I8042 is enabled. When
neither dell-rbtn nor i8042 is available, skip rfkill instead of
failing to load, since there would be no way to track the hardware
switch state. Clear the rfkill pointers after unwinding so that
dell_cleanup_rfkill() does not free them again.

This prepares for dropping the hard SERIO_I8042 dependency, so that
dell-laptop can be built on platforms without an i8042 controller, such
as ARM64.

Signed-off-by: Brian Mak <bmak@nvidia.com>
---
 drivers/platform/dell/dell-laptop.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/dell/dell-laptop.c b/drivers/platform/dell/dell-laptop.c
index 89e85c7f7132..514449fa6e05 100644
--- a/drivers/platform/dell/dell-laptop.c
+++ b/drivers/platform/dell/dell-laptop.c
@@ -892,13 +892,17 @@ static int __init dell_setup_rfkill(void)
 	} else if (ret != -ENODEV) {
 		pr_warn("Unable to register dell rbtn notifier\n");
 		goto err_filter;
-	} else {
+	} else if (IS_ENABLED(CONFIG_SERIO_I8042)) {
 		ret = i8042_install_filter(dell_laptop_i8042_filter, NULL);
 		if (ret) {
 			pr_warn("Unable to install key filter\n");
 			goto err_filter;
 		}
 		pr_info("Using i8042 filter function for receiving events\n");
+	} else {
+		pr_info("No source for receiving events, rfkill disabled\n");
+		ret = 0;
+		goto err_filter;
 	}
 
 	return 0;
@@ -915,6 +919,9 @@ static int __init dell_setup_rfkill(void)
 		rfkill_unregister(wifi_rfkill);
 err_wifi:
 	rfkill_destroy(wifi_rfkill);
+	wifi_rfkill = NULL;
+	bluetooth_rfkill = NULL;
+	wwan_rfkill = NULL;
 
 	return ret;
 }
@@ -1014,6 +1021,11 @@ static void touchpad_led_exit(void)
 	led_classdev_unregister(&touchpad_led);
 }
 
+static bool dell_has_touchpad_led(void)
+{
+	return IS_ENABLED(CONFIG_SERIO_I8042) && quirks && quirks->touchpad_led;
+}
+
 /*
  * Derived from information in smbios-keyboard-ctl:
  *
@@ -2487,7 +2499,7 @@ static int __init dell_init(void)
 		goto fail_rfkill;
 	}
 
-	if (quirks && quirks->touchpad_led)
+	if (dell_has_touchpad_led())
 		touchpad_led_init(&platform_device->dev);
 
 	kbd_led_init(&platform_device->dev);
@@ -2564,7 +2576,7 @@ static int __init dell_init(void)
 	debugfs_remove_recursive(dell_laptop_dir);
 	dell_battery_exit();
 	kbd_led_exit();
-	if (quirks && quirks->touchpad_led)
+	if (dell_has_touchpad_led())
 		touchpad_led_exit();
 	dell_cleanup_rfkill();
 fail_rfkill:
@@ -2581,7 +2593,7 @@ static void __exit dell_exit(void)
 {
 	dell_laptop_unregister_notifier(&dell_laptop_notifier);
 	debugfs_remove_recursive(dell_laptop_dir);
-	if (quirks && quirks->touchpad_led)
+	if (dell_has_touchpad_led())
 		touchpad_led_exit();
 	kbd_led_exit();
 	dell_battery_exit();
-- 
2.53.0

