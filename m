Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796273952;
	b=xPtnVofEoEnjq4h0+txLEE0Y4GDLJLMoHn1QcpebHqdWWUBYSdWelQAIt9zgPG2F7xkl
	 sKthQn0FDVlZUy5+2x89fftsI3nNdofirMhlo6FetwX4k20yOO/DKveUrkMPawZgc64SD
	 vFvaotHm9P/jAoImTTintUDuHCZut0CDTTL7VYvYoAG1CY+7pwixuWhKGDR4opg1gfmKu
	 rnz3v5vOAPg9UNcaaZMGc0Dm33QBEAcd3zlh4qPG8RfOlZBgb1k8v4fpqGYgjaicAsZcZ
	 +nboZwTUbyPMsIZRjgfhluUEHJW/sOF6vxro3x+hP4QwN+hRRDApdDh0pFvQFftx1rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273952;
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
	b=DS7Lk/qFVYOM3gkrJxWU50CNyHk9MTtAnRydgZE6sfmtcnVyIawl1cNooZFkmAyVLhqA
	 f5QGt56I2iJiTk+3eI53D/hS7/PueUhJeo6naE+6w0fsVhW4jTy97XugaxYybKHmLiAXm
	 iW0xfR+G1auZWTR+g6/f793oiGAtJucJqt99NYUj8TzZkOZMLs1BW+w4Q2C1mAAuDrywD
	 UO8Al3oVGeoi47hOwV9tSPfO4PuDa9VmklBZxZlrhGdJJU7mjMRIyZdja2AhL9/aCPV8N
	 MXY/vf7kPmBNB7g2ftUtd1kep1ZQZ/XGopSZVTTP0huxel78Ua+acDrq4uofUKaB0ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hxczGwrt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.14
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012014.outbound.protection.outlook.com [52.101.43.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C551606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 04:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C551606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hxczGwrt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZD9BCs4/XdMvZLegoRvZyAlGuHaY6r2gZFVLXVIwDpN3ecr5LT/hp8GqZdn9tp7hjJPuyO7NMzvXOuV5VFj+JmNQ4Oq/nqx7LnyZQJZhsx69iPvlBERuicc0DZvlXrY2fjQRQzwGa9ARDpuaWgFj8Aa0X7ejiiSNcbSZ3yfG1nKl36GhSfERnPFztCdNlw/zJNuTEw6GZ8v66Yk8jgxXMGweVdwaR9Ep4wMQG5ZCD4UwGZcLe5iqKQ1t/7eeRp5eYlpEXhdDL03O9Z9optBoaXD2VkmBnk5Moo/9ORPvOkYr7ZEXVzc1cXVf0YWCMglmLOLxrr5scNMfQzt35JdY5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lnTJ58Lmue0jDgrn0Ia87SSjHX/1td9a5nL+4Bss+xY=;
 b=J3uOInxeUPQDLJUTkfR9LD6taQQhjK0fhcbUKtvlrr0eOYxpqrkbumMaVGZol43ocpFhKqRCSXT3vHARw0sk2AdAP+zxwvXxcIAFZskvgd69PCiQrxPGyDd8GCagQ+IqAfTC1rNLXK1kZDKj0poPZN5FdkjvxQg+dRqTM8KMG7MhiLDl+ZAsLME/W1M8UOvSYf83gyn5v/qsyxQGEWXoA3okPZCsnT4WoWoKNq5HB7H80/5zpY+ra//GJ6Zt/GTR+IjIfcpcjheNqEIwZL3R7yL6Otf36/mES8CXJI6L7AIksL4iCRG7FyzM23NwR4fBQ6UfcNnDPV9i3xWEsuhX1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lnTJ58Lmue0jDgrn0Ia87SSjHX/1td9a5nL+4Bss+xY=;
 b=hxczGwrt9zWKKTepmqUiSJZE+tACQNk2Q29hOXYVOjMmM30eclB3yAII2SEb6vrEtCFO3nkeKnbuNh2QrNMo0QfUlNlWJQtn00rJW2jjpQOLKNK+UAfn3h3itVhTackCWHUKxSmr0nVa3rj6wHs+NZWqXC1i+Aaw/UJ+8at/sl8=
Received: from CYZPR17CA0012.namprd17.prod.outlook.com (2603:10b6:930:8c::16)
 by SAWPR12MB999270.namprd12.prod.outlook.com (2603:10b6:806:562::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 04:59:09 +0000
Received: from CY7PEPF000000F3.namprd05.prod.outlook.com
 (2603:10b6:930:8c:cafe::35) by CYZPR17CA0012.outlook.office365.com
 (2603:10b6:930:8c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 04:59:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY7PEPF000000F3.mail.protection.outlook.com (10.167.247.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 04:59:09 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 22:59:06 -0600
From: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
To: <hansg@kernel.org>, <ilpo.jarvinen@linux.intel.com>
CC: <platform-driver-x86@vger.kernel.org>, <Patil.Reddy@amd.com>,
	<mario.limonciello@amd.com>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: [PATCH v6 07/13] platform/x86/amd/pmf: Use enum system_state for the TA system state action
Date: Thu, 3 Dec 2026 10:28:29 +0530
Message-ID: <20261203045835.2332883-8-Shyam-sundar.S-k@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
References: <20261203045835.2332883-1-Shyam-sundar.S-k@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F3:EE_|SAWPR12MB999270:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ae5144b-1745-451e-a49a-08df50fa2a89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	nkJ76cJzIIX0wY5fHx+UNfd2f5ucJGtlL0DtIfKz4weFGd4l94v3XMfW+rpZ+VH7n4WPQFJd597Iuzd+y61QHWIE2u/BDFSX2YWJ6g3NrJZq528A+Acj2ol8xXhxq7mmz2r8tY4FMFjz2trXcJHlZ18fBwfRr3146F932bPTQ37uD2WOoIuwoJwr73vUr7hSxFanrx48YB8Hvu9fRtlvjl6kRC2AS0e2D8CkcuXRJNBK9Wx92PkqMSkxsqwsQ5h8uFu9Jfjb6d1MKQPOUnLbsA5J/AeukdIhpvLcn8EWy/2vtuwOXzPf71+qCN2kJ3+pjXqYKcrHF+ACV6TFVrkJQor5zPn+kyELlP8Asa6JTqGeEz7cKCCM3YoDMlP2p1mD8ZARMy/b85nCGqP+4g3JAqrP5c95ufWPC9SFOZraJ86LODVqazUi2ArKtC8bLTYyzvT1E/QulVRzyGS98tBfvIsHVszV9+rLoQbGuKMP/DR2Kjsrbph/NI9xkbSWWf1EoH/j07XPKiYeDn0NnSLeimwqbP9H37X8hEPN+QzZZUO9RP0YyDJdo/wQp+i1MDLq4q8+tL9+cibSkPmp9XsV1odMa1lLM1Wr4JtKJNZODKLRgZbw9/3Q9pe7bZC9YS///zWMT9UX4MvaETL0XI18F+rnZJY50BsOno1Vk+kaMrhqCKNM0U4HGv8XEbMfMpIb1K4bL07fRMEjd2fCB4OM9g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Joipi0Ql2GTVXqZBRMgOTuJ5BidNmnAjaxK4lskXKNHRq8v7pWxuk8u4+uk+NgvdVj9g9on3wWwNdVEVLii9jsyC049EuCRN2b9AlN/hooS32Fkf14COMbyVjVZicwaQGDcLR2spl1rcMoXmtgEJRgWuLjEzRm4/s42EhbYwzqqiqD2cVzDVBrTNoqa12CqdtPAsu1+iGdBKxyRpqp3RUnG5wdo0JA+EelxIx4N/rQby59Zb0aaPEke2Pab4i/MN35635JlBm7xgyMMi+xE+spSMsLhPsBAMGUWhguv0kvVJgq+hx4bjrwPBWaZNRt79I47rK35TNw9ObKxCIK4D3ySPGaVJBQ4Fr+/GaG6wTef7/2KMw0G2Dnsu2i5QScjl7HJUVU/uUuxXzoMuD0btwcKapI5wCbi150Xwwr1fitOMg9qm+hBDZH2/MI3XXV+0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 04:59:09.4722
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ae5144b-1745-451e-a49a-08df50fa2a89
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR12MB999270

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

