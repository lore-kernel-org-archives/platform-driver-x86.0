Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141513;
	b=Ho66cbiV0PmZ7nWUos8607RJ5aCnaKf0RI2qBBKPyNabK48Dsmn8cfXzvc1runsGLcwK
	 Ew8nVIqK9PEE55hrBQJgtDeecA7wg8iCyvQF5H9hBfRWtevfquKe+xxLcDmhVgF9wj2hz
	 21mOwAu3f0q9FGBN2R1+RmPLzf1Xb2e3w9tXFxIbmdQjaevRTHgUwmJZ58/gxVTjq5S93
	 4/ujOPnRch/heat4CD7pVfy+wH5p39KZkIUx7+mhR9BsuUqdBn/1LJi4Ke4Dn7M9Zeip6
	 cqzH9AmBP5FSGkIEvoIs5LBdIg+5YAoReBtkVukWW9yVzphqMemSlvT8O6TQmMBDGsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141513;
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
	bh=8VAc0DwSXgxHs8JpDcnPtPL4p6iPRbi8S87sk3g4ZMI=;
	b=uQlrW2koJJUk4k+WMuu9m6MSXcDtvuO7od4+LqOGZImLJ/8V5S+y3Y/6ZeG0fWYIM+fF
	 niOBAgbl7eI7ySkzHYLa8xGU4FzOY7akcxHjmeRLdmpvTSfndMMrRLy1+p9d2RYfW4hCG
	 fT2HhPdfUtHIe6JOPh3pxg7OwDlQr+3r2Lcjc8bAyE+wpINDzw2Eel/brDWmxV1o+K1cY
	 GEDcRjqCAOtVr3WyW5B0YVcHnWFss78mhcCHvNfwNWqPnzq52QeCDSDfUOrqVEpZaA5rQ
	 45EUOU0Lyj4uHPyh9YVY0wNHspV3HycDUkxVLC+4GMXauY8IR9LDWs2sJid9WfwjEFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3xKuLcwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.7
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012007.outbound.protection.outlook.com [52.101.48.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0D8606A31A;
	Tue,  1 Dec 2026 16:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3xKuLcwZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TOZRlEUwS4xcQBnKy0JvxqXw70xMAFv0RZhjDleuvb4xxgB7Utd5UwH1KCi4e523lfljx1SGSLG2iEki0+yccWSZEfT10WJzwtF9kf8cOz9vojh0HjNIOjnx2iQHRa7T+ogtz65WceuvuVxdG6pEp6t2XzCJf20q0n+vH+wJq3FRpY+uaUS8+/OJ1IKRjFTAZuhvh7LD/fYtwa/mbkD0F4WWhDiXmrQSaJbjQq8ktaAkqb4m37Lt3BfESDd8wxVxob6cz1CtdlOOWPC00yBVAGMI2rUzCNsRdRzuNimLDOxLR8NUGlTbrd98jd0Q2rSBT3sHyq5/X6b3dJKFy2M7ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8VAc0DwSXgxHs8JpDcnPtPL4p6iPRbi8S87sk3g4ZMI=;
 b=Pg8+IwEf9GTHF1GUyGmwqzIAb/Om3HtiJ3nT0mTg6Sda3yD3X6KhATDaZMPUAbBzsNtFxT3L/a57zkBz6DU6/omoAFMkTaC1QuBhdrhk5e6+XjLn5yFlyT1tgBtgP39EtRHu6vDyWGC28/CCN2PBSGgXjHrt1t9Fp0Rkr94wBR0BdIFeWj9lmfU3DoIJxDjchBGrzYf39l9c0lNeexML1Zs4yU6U76Ug/RYTyoX9bo84o18rycZVXx+46fZ6PCjKAXsBikT9BxwXtXq+VuqdBX0yK8T3smToEtLzyIDxkQ/omlXEMsZa6eiXux64s4daxJiPyXOfgLv9Y+aN6zKBiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8VAc0DwSXgxHs8JpDcnPtPL4p6iPRbi8S87sk3g4ZMI=;
 b=3xKuLcwZXt25NLco5Z8lcVGeer6CFqZJwmHe9wn6wK1iGGH4ocQCgPj6sQifmX60OHL2XTQPlO9Wpr6jGxX+4yh8p/A+88QPQZkqmUowEC7Ua+wdmA4LNIsygnnnUGZBI1WCHqbersxqYw3Z+J255OUH0R3UBkCzeUGcBkZdvv0=
Received: from DS7PR03CA0123.namprd03.prod.outlook.com (2603:10b6:5:3b4::8) by
 CH9PR12MB966865.namprd12.prod.outlook.com (2603:10b6:610:315::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:11:48 +0000
Received: from LV8PEPF0000005E.namprd02.prod.outlook.com
 (2603:10b6:5:3b4:cafe::78) by DS7PR03CA0123.outlook.office365.com
 (2603:10b6:5:3b4::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Tue, 1
 Dec 2026 16:11:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF0000005E.mail.protection.outlook.com (10.167.245.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:11:47 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:11:45 -0600
From: Muralidhara M K <muralidhara.mk@amd.com>
To: <ilpo.jarvinen@linux.intel.com>
CC: <mario.limonciello@amd.com>, <platform-driver-x86@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Muralidhara M K <muralidhara.mk@amd.com>
Subject: [PATCH v4 1/2] platform/x86/amd/hsmp: Validate num_args before the fd-mode gate in hsmp_ioctl_msg()
Date: Tue, 1 Dec 2026 21:41:28 +0530
Message-ID: <20261201161129.767731-2-muralidhara.mk@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201161129.767731-1-muralidhara.mk@amd.com>
References: <20261201161129.767731-1-muralidhara.mk@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005E:EE_|CH9PR12MB966865:EE_
X-MS-Office365-Filtering-Correlation-Id: f331117e-3fea-494b-7c62-08df4fc5cd32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	xR0lM7FOC78YIEP/4kzW1dFB4tlVO43BreQWhK/9k1FXQ82ZQoCwQDr4q5YE91ML8emMFvgJQ1cM9iyKGLygSlGZPDJToKQiCFdCl7EQ064xtDHEMWSR3lSgP8QSAFj0MvfCBOauMZhuVXb9BAICjoMob8HUse7CI38dTH/cBaNsn/pJvEysuWpym0VHtyEuvyhpMOUldrFW3GaZac6Xu0oQYkwFQWMAzOYcavqTQGUqUm5thWplxip5Sbx17MRP7jLojZUepLDGKaudJk7ybmMH5UKVn01EMiI9iit7TOqWkCKR9NOaMuuMKwz3vLOJK5JWm2FLRKihwfXZsG9CqkzQeC+6RtTYXDE4ANV3UOs7P1To7IR2Mx6sPPjzbbU2wmsEJL3Qf5uY4B2lOn4QlzoqshnTS6D9BLOwy8p5O708C/bQROzHa0UTQpYwU6jkIDVmFWczduIMat2QKRuotjtLcQ9yBJYPOy9+gq5mN3XQ5/RO+2+vOOn1T8HcbaGqr1+h9hY01Quz8SgsCvb/pjExumFilPMa90GbwSiaLDxBA9PX5bv5CvxYbV9VDIfYvVyaDuT2VolvI36Fg4werZt3ISXuxTtBo8jpRKwuAw5fdKytoCW82AGRfVLeu70DU/xM3RxtQ0qHK9rfFzkwfNPf8Kx0FOMOclDdPFBLQ7x9KnvY0IqitcC+bsftbmJX8jVkhGUAK93RjYSeSOxRvw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jHn+D32VUnQWJLdnhB6AGDUh+R0Upq2Lgq22Up+uUrV5F+K/9oxTrNw/JbQzHVRS8vFncG+Qk1l+21C8Ox78BW/hEGoh2HBVorOUYhM4GMTxDwPaop0pgDEGPZnkJ2U75tVoihlyhPTICv4DhWWKY9+ilXkerGlwb6vUtfFFNp1z0OAark/MgLNfvVKWD5h2oW4KL27lmQsqrT4MEdHy3jzLRbEy+9jVLDakEg23oA2wTd3XxSM6C1ZV8fquDthnmmvHy+I6+XhAXTHtVJmqHLk25KQYxfg5cypuxIM+iuHVYTYvyuEDo0JLI7590OVU1s9eFtq8AJgQyKrZSE3orAnpeurWDvb5FfS+lCHLgT+qEObPMJMVmZsVBakxSr0HZFfLlkDA08WOYzM0DeyB6kuo7N0N20JYIbct3HqAQxwXK9Rt20/cLYySqmXv8PwV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:11:47.9244
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f331117e-3fea-494b-7c62-08df4fc5cd32
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB966865

is_get_msg() reads msg.args[0]'s CHECK_GET_BIT to tell GET and SET apart
for HSMP_SET_GET messages, but hsmp_ioctl_msg() calls it before
validate_message() (reached later through hsmp_send_message()) checks
that msg.num_args matches desc->num_args. A request with num_args = 0
for such a message reaches is_get_msg() anyway, so args[0] is read even
though the request does not carry it.

Check msg.num_args against desc->num_args before the fd-mode switch, so
a num_args mismatch is rejected with -EINVAL before is_get_msg() reads
args[0], rather than surfacing as -EPERM from the fd-mode gate.

Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
---
 drivers/platform/x86/amd/hsmp/hsmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/platform/x86/amd/hsmp/hsmp.c b/drivers/platform/x86/amd/hsmp/hsmp.c
index 45d20beda946..635e6d5723ac 100644
--- a/drivers/platform/x86/amd/hsmp/hsmp.c
+++ b/drivers/platform/x86/amd/hsmp/hsmp.c
@@ -485,6 +485,16 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 		if (!desc)
 			return -ENOMSG;
 
+		/*
+		 * is_get_msg() below reads msg.args[0] for HSMP_SET_GET
+		 * messages. Reject a num_args mismatch here first, so a
+		 * malformed request fails with -EINVAL instead of letting
+		 * the fd-mode gate read an argument slot the request does
+		 * not actually carry.
+		 */
+		if (msg.num_args != desc->num_args)
+			return -EINVAL;
+
 		switch (fp->f_mode & (FMODE_WRITE | FMODE_READ)) {
 		case FMODE_WRITE:
 			/*
-- 
2.34.1

