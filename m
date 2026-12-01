Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121088;
	b=n7RbXze44X2FIJ8m7//pz6zxg3Cplh6n7aWB32XbzUpXqEjnL1qaOqh8ShJxMZ4nkrMV
	 9RO+0exe4uP38IuH2BovW3vIMkzJXopZ5XwWE7F5DG92otqxF/LthSAIUjtQ9dWy8FKRB
	 1GCdclIqBcsIpvmbxWoJDJQ/2V5S8PhSPkaQIXUNPydwbQJw3IbNV/k7dZsZRS1AhYxhU
	 8vAqtu0lI34wHuE+cHkKk9L192r/aJQMbtWzY+n7XL5PjqasOypLxQJVPS2acPQRLgY9Q
	 9VGe6KxCXlEbmCeEekCQG1wiGKskAL49odRubceU+a5JDFP7e4qIKry3n1ITH9JB6TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121088;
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
	b=vt3Lo+5KJXJRB9hszsxf30Ce8O5cZUijTOnmcqAzC+CUmSz2i5cv7bvPun15xHS614Ml
	 C/2Le+fSI+BmnOHLG3Ky+4klLBjTzx4CgdPw6RVxde39CZwSur9KJgsfVAf6ZfmXqJN34
	 g6YRh0HGn5M5IskarbjUdQ6jdN/DR1DipZppFGNj6wDYRGxPVlkLwsN5dr8BeihFJzqiG
	 7dB2V0AUa0IAMB+NwX3zyzCuQfaaZUpysFU/oovahye4oE+LzvtD8pYGvvqJGBpkRYEf+
	 C1bBPCtP51IdxHPqPir+sxb8DldGAPeKhDFEq72FcpXDJ27UMEmENxZ2ZzMbqxz8gNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E8ZFau+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013050.outbound.protection.outlook.com [40.107.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D2D1606A31A;
	Tue,  1 Dec 2026 10:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E8ZFau+R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lAP6+D63ZFzV6lznHaw8Tz7OFnYV1/wKX75c5JH6okX9pt6A4TNqVr7oL831ononPuHveqO5IleeAiKtbQiV5UArtDpcezccA2EaC8v5YEZkYqb6+xtcYjdRJcjd/++Dbl4oT75onQ9sAoSnjOtoWr5ru6vncD5j848dExe395CHhhaiPZEV1wLmikNk++YD+ZKOyvosS60qKQPNVBIY3YFjdfpgUNHaO63weoivc2TCw0RpSiOGccXH2YNsyIP3yXwjRX4CXfdKsAccvovNfNqmhdZVwO1mIGzZXwv/RRyeYUU1aNhR6COd4T4/zQgC4Ha4fxlImnBYb6lBetnRpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8VAc0DwSXgxHs8JpDcnPtPL4p6iPRbi8S87sk3g4ZMI=;
 b=h0pdz8q5Id94qxNW+3m+gmD9XiQh4CHrT8zSMOuD0YXs1J9PlwGyZ7mDQ1UBuvkZxbIpzGVwP9CFHCr2gK+OQQaHI2LOq2SMShkw2ABv7bdds/fyuJS/Kt82KYpZJtVMfKZ71meatIeeNkt1M8L3EbouMAC8jq5Kd5jaT0MFXOuuVAIKzn+j7/61Iz7mT8iQvAjrktTko3rzUmMM3ro42RaYNS6Wsy8T92i32opCwA14atChnM2sic9PxcBq2tvVLBslPnOucej2BcgJuOHTjkk9vUR133+Zt6jE9xjIKGRxNMGBhUoo5Ym9xMjW37DUUZlAfN4rbsIWB/qoGyepww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8VAc0DwSXgxHs8JpDcnPtPL4p6iPRbi8S87sk3g4ZMI=;
 b=E8ZFau+RrwVSVdPNxveLsxF+FK7iW6DkWfgETVbQOasqmEm3yamqjXtougl3JzAU+TKyDbBN461PEaz1WnuZBzKW7TcGtRzMd+dV7jQQq1ppuuxf0StecxbTEgCW0RNEuEpwRCiW+T+zj/ET8DHn2SlYQQr2DJD7/sn9qn3Fw54=
Received: from BL1P223CA0013.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:2c4::18)
 by LVUPR12MB999138.namprd12.prod.outlook.com (2603:10b6:408:39e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 10:31:24 +0000
Received: from IA0PEPF00000044.namprd04.prod.outlook.com
 (2603:10b6:208:2c4:cafe::68) by BL1P223CA0013.outlook.office365.com
 (2603:10b6:208:2c4::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 10:31:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF00000044.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:31:23 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 04:31:22 -0600
From: Muralidhara M K <muralidhara.mk@amd.com>
To: <ilpo.jarvinen@linux.intel.com>
CC: <mario.limonciello@amd.com>, <platform-driver-x86@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Muralidhara M K <muralidhara.mk@amd.com>
Subject: [PATCH v3 1/2] platform/x86/amd/hsmp: Validate num_args before the fd-mode gate in hsmp_ioctl_msg()
Date: Tue, 1 Dec 2026 16:01:01 +0530
Message-ID: <20261201103102.601993-2-muralidhara.mk@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201103102.601993-1-muralidhara.mk@amd.com>
References: <20261201103102.601993-1-muralidhara.mk@amd.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000044:EE_|LVUPR12MB999138:EE_
X-MS-Office365-Filtering-Correlation-Id: 0be73713-a2ed-4453-6319-08df4f963f93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	/rIeAJGQtZPU0EYGTyg9oVYh0oDJsjMHpTB6MsiCWbNBENIWfM/bMPFNQ/9LgbUwmuDuoMi/NL61usQvuI0EyVJ/q86d9OwTN9nKJCJNnz4oFHjDQnqVtUDvT/+NEBal16JEqtTPYtxCWatVH1wnyoXZTLWR/SIrErAJzTC1sBbme+tBygWN6cN2nC+aLoHwz6FqeSZf/vgZiNIJT0nhaCiP5mQOlVDv/JClofnuNgsKZWTWnEBmMDsJ20Yls6XklGD5AOq1R3SGGHBRnPsvtCFChuxSV37Ocdr/DLzbwZG7o7Y2yuHKOFMdwPhp7gysxwbPRcxGLmt/MtdR52PRu0ted+1GH27TeO1X+sZqx3wpDpj/Tp+JqWkc1AahyobEqU22BZW3IECKt1WybMFsGjWLpHKjUQ3hcNhrz567W2BHzm2cSIMTitxonERVyBckbF8rfv3wukAZ70YZyuzjzlBTYEeMOM3arJAAGYRFLO1ghHSiAQEzgz3Lzv8rQgjWqMj0OvviUfH562hQjPYAw7q5Z8ul4vGfFwFDUX8eHRRLMq1qwYF8pHKLgW+Sxv6vOAhL2QSeImgbHk9HtdDaUEuiXpIODcW/9wxYTse33tQVCz1zb65IsZnbeO+t4jN6gtfUq0ep9d+hUvOi1z6Tn58WUtofb192+Jz/ZoJdonJ/gDxjYi+KCJIHQI2LUgTJ3fQMLlppnuZHt5MUcB43PQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sGOthZqTbD+KNPyJC0UZ3M/dWMUJGCvyn0Ajyv6upUzprqd0yL7FNR586RX4aprvOwY9O9J2PwclKpCMeU37GMbcnY8CsFk0y9DVYdsJ8GR+FAvjnK2sOS+JzwiC9+PGud/sUjI/7qOR1XohNvCrfXcPQpI7PdTWMx5rzXanmGJ94YKTF5T+ubevRSeNJMpVOMO7kGQQL3J6Oj/nFvu9vFz35KrNIuQPfOYieCXcigLrUmC9lENa7r0nSDmFFBuonzHvkEQLZ22arQaaU4QM1LELeP9lmg+/Be6ADAj9t6kcrxpgU1SG4rud6/ErF14YHLaBrZLGOPHPpyMMjJHLKAtGqre6hf3wjHFuer0QkKY6Qnha+LL69ZNWmq/tfodVC73M4g294RLjhoodvobY/jSQD8hbF9GQuT+Qvj2FKW/XV6wAgUsEMzNOMldL2X3/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:31:23.9853
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0be73713-a2ed-4453-6319-08df4f963f93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000044.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999138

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

