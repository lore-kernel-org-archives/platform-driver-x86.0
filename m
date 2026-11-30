Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025202;
	b=mQ45z06C7mgfDzALwyhSH6oYTRCLIDbOAhaxdESKOECh16ok0Qm0JGj9HvhQYcnwL5tY
	 py8ucT+D/JeGjCxImEnZOF7AbTBMy/yDGn+0jzZXwcJdJUhmwHLHQbr5lNtclbnm4Jph3
	 ruM40KuoPDuqHfevqBCnx/AB+iSAlHFyVsc1+HHP9iW9LXuYXoyyR7EE0qHRfV0eF3Gab
	 J+w72GGF4YALNeBBZ4XfRBTB2yyxzoxTbPBJhkDmf9x3gcVs8HvBzTkFWnioJtfZqKG+v
	 loOMWxMybdKnLNZPexOEZtgBVxHCm5ojtccFJMJGIcgAhkieJQcgaoKJS+BP9+yctyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025202;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lnTJ58Lmue0jDgrn0Ia87SSjHX/1td9a5nL+4Bss+xY=;
	b=G+x5DA4dUQ6ShPB5NEX3lFaFh5CioQl9DhuXjZ3PDHV7AEcJE+NjxO0jUVQoPI4pHAly
	 b4JmScvH+wCtlLNXEnziLHcBQsaFKV/ZfrOQ1rHC2YmT/VkIB7Jczy2mwmv1+vrjdGNYW
	 XHB90qTZNcnVI/Sv0I1LVR1PB2qHMFpB7PE5yfJZ7aNo6aZQXB+tNaQfVWJAkXas4vPn8
	 Kop2fQ5gVeEo5+6ZFjRGlCUkjM5xuXE1oqm13TXPEPOLTg0pSEaZpGGB0xhWczRscx9ei
	 H7FE0vtWoUWBwZBbs6ADxXc1gdCF9YNFCYJFvKP5eFkG8a48qg8ZYd4w1P6WrGxZ0YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZjjLKfKh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.33
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010033.outbound.protection.outlook.com [40.93.198.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D0E606A327
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZjjLKfKh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A274EHBaRaMfkR0MfBGIGDDvqGuPd7y5eVCWkP4yJaU4E9EMsubInssnwapzuzilfIf37fz6f/FnnSh5YvFdMXGvXVJUbP5U35tIcO/87FZNFPkXEulUCFqaU63N5SVVtuCr9fsLWKl9XjsXIsUXQrvwiEUuopFTtyPUcAH/XAA4pOZW4eHA8V4OMyhtQEZXITGG1Y4wABzxLFE3IEo7m+DnpiXpTIw/qOj08enNGytHaHvTTBJzaK+fQTZwLrLGkOc2kisEgIJJZnW2tlozqTPZrdJXmmC9dCwyMk5RSXDFDroJp9I6L0d8sgko+EkzWGvi7rU0mgWQj+GPGMESZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lnTJ58Lmue0jDgrn0Ia87SSjHX/1td9a5nL+4Bss+xY=;
 b=HMi0uSkHDVFIMAOH6ZTuDoHRkzAzyU99hfEahxSCdfl2YeWgWMzdE+phfAd51OByN8a1G3UyGq0+nhI0YUt8e40qKR5owmtG73mBreM8/cgKYxeG9mtfFp+4wdu3eKWPIv8rFoL4/vR2rNCQW/3YboT/s4KRDGjk6ra6cncD+7em+y2lUZkkdCpcavb9pC2tZ6CFz3b2rjgczaSoHOlw4dFhy3x5tWdgPQPFyMriZwNO4iAFcGlajuv7wFDmusYG7qELVndxOEahG1KMFDX1OU9SpiL/iKCup7z+1ZG0Hs4Nn9WBG/GCWDYSRvB4xYQ6eRMDZwmePueZdy0cYaAMUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lnTJ58Lmue0jDgrn0Ia87SSjHX/1td9a5nL+4Bss+xY=;
 b=ZjjLKfKhvfbx9756PeG80RM2oRdv9mo5ikQyHtacc+7LUI7H2CZ07HyG3nBhWTRc/zwNgpt6htwgq1GWWjfegNYfU+0VK0hXZk6OHWS2VUfMHyU6gDDQJxmxWNwQ8/sE08KaKFYKSQJ6R7dkTX0NRv1JfVRaEcgfj+7ap3aXB90=
Received: from PH8P220CA0025.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:348::9)
 by CH4PR12MB635819.namprd12.prod.outlook.com (2603:10b6:610:509::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 07:53:20 +0000
Received: from PH4PEPF0000B611.namprd21.prod.outlook.com
 (2603:10b6:510:348:cafe::2b) by PH8P220CA0025.outlook.office365.com
 (2603:10b6:510:348::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:53:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B611.mail.protection.outlook.com (10.167.243.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Mon, 30 Nov 2026 07:53:19 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:53:16 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v5 07/12] platform/x86/amd/pmf: Use enum system_state for the TA system state action
Date: Mon, 30 Nov 2026 13:22:20 +0530
Message-ID: <20261130075225.3173698-8-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
References: <20261130075225.3173698-1-Shyam-sundar.S-k@amd.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B611:EE_|CH4PR12MB635819:EE_
X-MS-Office365-Filtering-Correlation-Id: f48a2199-5b73-4264-d1b0-08df4eb70022
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	I5ZmhhwXf1nWMVbqh8GF6FJizCrZnY/+9mHAhxyRby0K5jyPRE4yllDcfRaG7ISIKl11nGP0RzG06Fea7mLBWXX26ZDJyQeODoOq50VZeBfgwPpeNRptsHIYAf028p7O6ShSLN98P+zfnMS5qsWBTGEPHBAucaquDDCGS+uWb3frPCYB101IGtptPmqSHHW0wG/O5v/j1WKwvtfEhy6HOgydkIFNdopSGrXqyjUIO9yuz9tCgYHOFHKQceASFElm/QAsrWRIbR3I3AsdgzScA3ZHdukENVyTHziMCi3TJmPZOvqAEanTq/vJE+ECtcTvWFym7sKTNCeGgnb8uLELUK4hwU414L2stQCBnzJVDWpXLpCWvRYzzEnLC68UUMR0kckU8XKsdkzbaJSdkt+4N7txoiZ/9FL42SGoBoUDE7lZ+w6jGunqfi0NEJs6C/7dHYdJKAccGKwcH+hyi6FuUf2EDK5JZQ8dYxlA2/JQjMm0sOhMZfK2i76lpF/y44T3Ip0lJfnYxNaxbu8TF+y9j0UOMPpdCi3HLTopbCH5CcEgJUxgPf9VWUlQOwwzvIY+6UMm7BC5YZHg5d/k4Wdgao67uSM0l/4hzDBiDrZfVFAjesT1khS2jWbIxsgjalOpG9xjsWMjQiXZp/j8W/Vr/5q9RafkQBYaPb2nGgSg9Jm0LgHYzyuEMKJwvf8FnDvPE8Z9XinHrBiiAmfgBYkzIg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I7oavyM0OVEhVyZuHQ/QZ5zoRNuUpRwMycjBOt0PCnNTThXsMj2H88dvb3gPdEEI4zY+qYyqXYjUNQn7Rsc9wlLIglDOQJeDNEKB9UZcb5RBzE+yVR6uSpNTYO0lNIgbxxUwaYunaseO5g8Bt4nrxQAAT9idl+asvWjsmejU/aJLqgvR6gCtdr9AKMsu+rVuYfv7+ROXMlN2QJ+SALm+icnwrtQe9j2utw5qvxxLtrapbZR9BBIFsHsTISXMOVTFGhAGqwx0Ote1pokPCRNZl4u+nWdDUXxBDAUeTDws+BSQ5VXqHKzmSZCdqNHhk6tUgu2fBW/o7ocJP6abp8NJHCUYDj9wJ3IM79dY/7FxGP4HlMyczuDs+kpnm/sLZEXKR1Hhj/OdW8bwvPAsWXjxpiM8bKT962HBH+VoHw/Hdu5f1rGc8KdyBkfw8PfjSPLt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:53:19.7402
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f48a2199-5b73-4264-d1b0-08df4eb70022
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B611.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB635819

The TA reports the requested system state as 0, 1 or 2, which are the
values of enum system_state. Use the enum names instead of the literals
when handling PMF_POLICY_SYSTEM_STATE.

No functional changes.

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Co-developed-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Patil Rajesh Reddy <Patil.Reddy@amd.com>
Signed-off-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
---
 drivers/platform/x86/amd/pmf/tee-if.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 3c26296a5815..c0ecfefe0f1d 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -209,13 +209,13 @@ static void amd_pmf_apply_policies(struct amd_pmf_dev *dev, struct ta_pmf_enact_
 
 		case PMF_POLICY_SYSTEM_STATE:
 			switch (val) {
-			case 0:
+			case SYSTEM_STATE_S0i3:
 				amd_pmf_update_uevents(dev, KEY_SLEEP);
 				break;
-			case 1:
+			case SYSTEM_STATE_S4:
 				amd_pmf_update_uevents(dev, KEY_SUSPEND);
 				break;
-			case 2:
+			case SYSTEM_STATE_SCREEN_LOCK:
 				amd_pmf_update_uevents(dev, KEY_SCREENLOCK);
 				break;
 			default:
-- 
2.34.1

