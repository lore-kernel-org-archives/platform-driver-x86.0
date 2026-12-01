Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141516;
	b=mterKdKeXiErefNO4ihQIHLyngxCRuJjInf9zeyWlLAbZp2eQG2CDo1N20eBlffoBUpz
	 jcTWUh7qba3kVhjlRphr66bNIa54ne/DNREjPX/qL+vSZo3EXW5JJ9L10f8sfdosm8Gfr
	 8MRyN4YzCD/kXHMap9FzWFnLvbLUUhYxzs1x5OOwWttrMuLO/9Hl37fuwH+RR5xrZ9i6h
	 3IlI3y7kjBOtCMfSkm8ArJIhh6i6ZDML/EdyumI4bwZRZ1ryYOlKaqFbGnAbjIkO90WQs
	 CW9rGMAaz6TAQWcjW33uQzSlL1A5dmobO6Xv4f/I6zHo3NgzgJyizMjA2cR7ct+Zlbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141516;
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
	bh=IBO1cStY7//keLvOz+ELe9LBmHoICZRZAxSU6hjAGzs=;
	b=nv7B5sOOyCnQX+C/L3Z2b90BU2kjQteGT8z+nb8bn+XfehY5VBE5v4ehVUUvl517a8eh
	 Cy+snwuDaW64Tfyqaw8XFWkWadqnNg/QfaENh2LiSXPaVGe+MqrJQno8PhndIqQwnh44v
	 jJyh6eDbVJWh43jBba1BgUQay1/9WYr78QJpjM8UWcrwrmMb/ummFdtAoV6LxbOqA/pW9
	 j6nZEAN6DZUtkm6Xk21RBwZc8xGQWA7q7BYX11XfdiEit4MeRth/u5UKBmch1Cep++n1f
	 QocyT3JD51L5k1Mr/R7DNNaQtink8RT0hZ61dhbYiLhRDKTmSSUl6s92HgwuZq/5qyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sP6qNI6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.10
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010010.outbound.protection.outlook.com [52.101.85.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077E2606A335;
	Tue,  1 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 077E2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sP6qNI6o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y/twGl9dGyt//4zLDqiqDZFslul7bDmrJgse/u8KTWaS9Ub3iSM+W8oQF1ZHyjACzDjGk7mYCADcl6fHh6h/hH/bjNUGBhumYC1/cpnSNiPnenIFi9sB8RUwDYrujmS5IW66iLAZu+gqpAI4fCXS5/L9LVjkqlagVXTPLEYu6jo+yMnvh5EIXtXd9Rvt5LgHQsNG9jrtazu90CripMWHM6Ge1kriYkXkTHV0++nB1zLyBFLwLZJ40oeKqJ6VhKzaX98UWems2yAJAGsTNeGudy2Pg6mHcLMTvLw+BSn/YIaap+mdHHnxCXSfPn64ejXtbc5jDgohxrXrhYiC6N4URg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IBO1cStY7//keLvOz+ELe9LBmHoICZRZAxSU6hjAGzs=;
 b=UdPauSif3Vn0YgDH475MA1jLDGph6WuyuZOAo0qR7RQkSecuH+VV7nKS8s/3CHT8L8xyMu6w9vknvJXN6vD7wfp5OjE/9JOoL5cGjEhufYSLO+bSRMppZnQbvHmMud6XzTcOErRdSjbqxzpwIW/9S/cJQJv2DX/WOW/sbU1f0bgdWkN8i5xF+98Nt1KFo7//mVLMjKaKRPqtAFRnrg3iwzoOKxZLNJOeXyoiH5nWAdWLW8ju3Um8R0GLOxvwm1Osgiy2cQhbDa8PK7Y5vwePNLMSn5+Q59CS21JwJYIVgcpmhOfg2uXaQQAOJFMFPXS84tG3Z8VbLpU/3Gj5WW4/sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IBO1cStY7//keLvOz+ELe9LBmHoICZRZAxSU6hjAGzs=;
 b=sP6qNI6onyV/c3sBnDbsxuqwROzsqZQ3TJE62JFmnWif6bIB+h0LKzgGcwCRlv3Pt32pIwVyM24jWnzOj26J0f/WYFeCWF1uVasx0w+XOXtVjIEr4rVNbHb5IpAcz+LrFYqgCFh4lJWD5P1tMewSBCQl/jqqIsO4Q2D1ilNF60Q=
Received: from BN9PR03CA0895.namprd03.prod.outlook.com (2603:10b6:408:13c::30)
 by PH7PR12MB5854.namprd12.prod.outlook.com (2603:10b6:510:1d5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 16:11:51 +0000
Received: from LV8PEPF00000060.namprd02.prod.outlook.com
 (2603:10b6:408:13c:cafe::24) by BN9PR03CA0895.outlook.office365.com
 (2603:10b6:408:13c::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 16:11:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 LV8PEPF00000060.mail.protection.outlook.com (10.167.245.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:11:50 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 10:11:47 -0600
From: Muralidhara M K <muralidhara.mk@amd.com>
To: <ilpo.jarvinen@linux.intel.com>
CC: <mario.limonciello@amd.com>, <platform-driver-x86@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Muralidhara M K <muralidhara.mk@amd.com>
Subject: [PATCH v4 2/2] platform/x86/amd/hsmp: Report raw SMU mailbox status via smu_response
Date: Tue, 1 Dec 2026 21:41:29 +0530
Message-ID: <20261201161129.767731-3-muralidhara.mk@amd.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000060:EE_|PH7PR12MB5854:EE_
X-MS-Office365-Filtering-Correlation-Id: f0cd473e-5611-4255-efe1-08df4fc5cea8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|56012099006|11063799006|5023799004|10067099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261102130727099003|261021133027099003|261021135927099003|261021130227099003|261022113327099003|261022075727099003|261028144727099003|261022115727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	7gatJz/b4QaTMaIvuKzW2mQsVLpyPizCW+nKG8DK3wprFHsECJnAP4wLtqwDPhlqSHhyGtgu5sXcobPUbCISFH9BkfshLicdLsHzppKLi6nofcuHTNen89ce1+rF3bL6Vx4EdKiOe3XxkCravDRZ54O5NKreoUkzucGBieLH3Swd+RBWoa1Ag6x8msDlbh5uyU3k5MiBXdKxhH9xEt0lKdhFv/c0hoAUUfGCYHahteMOQYOnn0PI9fzMcw+9P8DKX/OLcI9Vb9lkKJPWBKe51ly6GknHBnVBMwlpYyXSMr2Zo/9ufj+t3wWd97fmNJMpCJxLDXPPtH3pWqjzNDkbJeH2yh49APyY+doQBjwiEZV3nJSrJenIHvJPtGQJD40LIDrRaViOChXn9QM/CRWeHB7hbf4FYHN/a6UItMyAajmQsX8zX2T6VWVyhcnAQgTgUEM0EsMzkpAGWOCR3Xny/F9Xl95bRPao5rCoR/GcvGlHTx9F4LjdnzBR3oaH6lRh/Lej7i7tD//9usRoPBOQRYRFHxBcbyUXMmyLzmyz3xQJ9MsYoXtTpYgD7ZhdkIlpbGmH0KS8eJc0b+8YIvXZD79AcWllSHaGRIT+2JX3/+mC/5FO/4lwKWSW0dsdwCOFhbq5XG6ycj4K7ZXW3UX89NgGx3WAcD3AkxiHvUD3mcy+aNwAMoYQ0yttQCkLKmH5uz6legunSbf4R3ErWaGz4A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(56012099006)(11063799006)(5023799004)(10067099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261102130727099003)(261021133027099003)(261021135927099003)(261021130227099003)(261022113327099003)(261022075727099003)(261028144727099003)(261022115727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hJ+3R+48/NcDh1NzIU5rOIjvzbCeL5o7iz7n/F72NNH7YkNBxyQuusu3kB+vnshfstZVILt6mE0Gs/qWjNf+yro1S1fzMhhZOzgWLoUOB9JeVcoNhodlfbMffYCohzagqP2FLJ1U6oHpy1RTtq6CDZiD4HIry7DZWUQ/T3K/ACY6+LBlUbW/ie+oSK/TQLDrPMaN2kpmFhfRf4lRub738BbQXesRsMGbqoPm32WP2Dn1APKfHdaMl13D+ec5mcM/atog1C8wmdCwYCW+0bibnQxnwplcFK+ceXBtkSyn3Hlu3nUlyZYiLlABh2JmjU13E1cFQmHlyCGsl0Kte98riXOfEMif8cKxYWT59VsskeNaK+kslNMktPkMnnBIbnT+2eH4z0cTaKKQkuqeB9n3/COS9/B5s6jWLVFSJkkZPs4ygSr9EFUAnc8i6keIHNKd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:11:50.3803
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f0cd473e-5611-4255-efe1-08df4fc5cea8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000060.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5854

Add smu_response to struct hsmp_message and struct
hsmp_telemetry_data, set from the polled SMU mailbox status register
and surfaced to userspace on every HSMP_IOCTL_CMD and
HSMP_IOCTL_GET_TELEMETRY_DATA call. Both fields fit in existing spare
bytes, keeping sizeof() and both ioctl command numbers unchanged.

Update Documentation/arch/x86/amd_hsmp.rst to match.

Signed-off-by: Muralidhara M K <muralidhara.mk@amd.com>
---
 Documentation/arch/x86/amd_hsmp.rst  |  23 +++++-
 arch/x86/include/uapi/asm/amd_hsmp.h |  19 ++++-
 drivers/platform/x86/amd/hsmp/hsmp.c | 111 ++++++++++++++++-----------
 3 files changed, 103 insertions(+), 50 deletions(-)

diff --git a/Documentation/arch/x86/amd_hsmp.rst b/Documentation/arch/x86/amd_hsmp.rst
index c483c68dcfad..081082b9c523 100644
--- a/Documentation/arch/x86/amd_hsmp.rst
+++ b/Documentation/arch/x86/amd_hsmp.rst
@@ -193,8 +193,20 @@ The following IOCTLs are defined:
     	__u16	response_sz;			/* Number of expected output/response words */
     	__u32	args[HSMP_MAX_MSG_LEN];		/* argument/response buffer */
     	__u16	sock_ind;			/* socket number */
+    	__u16	smu_response;			/* Output: raw SMU mailbox status */
     };
 
+  ``msg`` is copied back to userspace after every call, regardless of
+  whether the ioctl succeeds or fails, so ``smu_response`` is always
+  visible: 1 means the SMU accepted the message, and any other
+  nonzero value is an SMU-specific error code. 0 (HSMP_STATUS_NOT_READY)
+  is overloaded: it means either the message was rejected before
+  dispatch (e.g. an invalid msg_id or argument count, or an unprobed
+  socket) and never reached the SMU at all, or it was written to the
+  mailbox but the SMU never responded before the driver's internal
+  timeout (reported as ``-ETIMEDOUT``). Callers cannot tell these two
+  0 cases apart from ``smu_response`` alone.
+
 ``ioctl(file, HSMP_IOCTL_GET_TELEMETRY_DATA, struct hsmp_telemetry_data *req)``
   Atomically fetch the firmware metric (telemetry) table for a socket.
   The ioctl copies the table in one shot, so unlike the metrics_bin
@@ -206,14 +218,19 @@ The following IOCTLs are defined:
         __u64 buf; /* User pointer to destination buffer */
         __u32 size; /* Size of @buf in bytes */
         __u16 sock_ind; /* Socket index */
-        __u16 reserved; /* Reserved, must be zero */
+        __u16 smu_response; /* Output: raw SMU mailbox status */
     };
 
   ``size`` must be non-zero and no larger than the table size firmware
   reports for that socket; a larger value is rejected with ``-EINVAL``
   rather than short-written, and a smaller one returns the leading
-  ``size`` bytes of the snapshot.  A non-zero ``reserved`` is also
-  rejected with ``-EINVAL``.
+  ``size`` bytes of the snapshot.  ``req`` is copied back to userspace
+  with ``smu_response`` filled in, using the same values as ``msg``'s
+  ``smu_response`` above, on every call that reaches the point of
+  reading ``req`` from userspace, including failures from there on.
+  The one exception is a request on an fd not opened for reading,
+  which is rejected with ``-EPERM`` before ``req`` is read at all, so
+  there is nothing to copy back.
 
   The table layout depends on the protocol version, which userspace
   reads from the ``protocol_version`` sysfs attribute.  On version 6
diff --git a/arch/x86/include/uapi/asm/amd_hsmp.h b/arch/x86/include/uapi/asm/amd_hsmp.h
index dcbe89dc4d2b..df91186a7a25 100644
--- a/arch/x86/include/uapi/asm/amd_hsmp.h
+++ b/arch/x86/include/uapi/asm/amd_hsmp.h
@@ -88,6 +88,13 @@ struct hsmp_message {
 	__u16	response_sz;		/* Number of expected output/response words */
 	__u32	args[HSMP_MAX_MSG_LEN];	/* argument/response buffer */
 	__u16	sock_ind;		/* socket number */
+	/*
+	 * Output: raw SMU mailbox status. 1 = accepted; any other nonzero
+	 * value is an SMU-specific error code. 0 means either the message
+	 * never reached the SMU, or it did and the SMU never responded
+	 * (-ETIMEDOUT); the two are not distinguishable from this field.
+	 */
+	__u16	smu_response;
 };
 
 enum hsmp_msg_type {
@@ -644,9 +651,13 @@ struct hsmp_metric_table {
  *             short-written.  A smaller value returns the leading @size bytes
  *             of the snapshot.  The kernel does not write this field back.
  * @sock_ind:  Input. Socket index from which the metric table is read.
- * @reserved:  Reserved for future use.  Callers should set this to zero;
- *             future kernels may begin interpreting the field, so passing
- *             a non-zero value today is not forwards compatible.
+ * @smu_response: Output. Raw SMU mailbox status from the HSMP_GET_METRIC_TABLE
+ *             message that refilled the table. 1 = success; any other
+ *             nonzero value is an SMU-specific error code. 0 means
+ *             either the message never reached the SMU, or it did and
+ *             the SMU never responded; the two are not distinguishable
+ *             from this field. Callers should set this to zero on
+ *             input; the kernel overwrites it before returning.
  *
  * Placing @buf first lets all fields fall on their natural alignment under
  * the surrounding #pragma pack(4), so the struct is a tight 16 bytes with
@@ -662,7 +673,7 @@ struct hsmp_telemetry_data {
 	__u64	buf;
 	__u32	size;
 	__u16	sock_ind;
-	__u16	reserved;
+	__u16	smu_response;
 };
 
 /* Reset to default packing */
diff --git a/drivers/platform/x86/amd/hsmp/hsmp.c b/drivers/platform/x86/amd/hsmp/hsmp.c
index 635e6d5723ac..2b83bd334499 100644
--- a/drivers/platform/x86/amd/hsmp/hsmp.c
+++ b/drivers/platform/x86/amd/hsmp/hsmp.c
@@ -173,6 +173,9 @@ static int __hsmp_send_message(struct hsmp_socket *sock, struct hsmp_message *ms
 
 	mbinfo = &sock->mbinfo;
 
+	/* Default to "not sent" until the mailbox status is actually polled */
+	msg->smu_response = HSMP_STATUS_NOT_READY;
+
 	/* Clear the status register */
 	mbox_status = HSMP_STATUS_NOT_READY;
 	ret = sock->amd_hsmp_rdwr(sock, mbinfo->msg_resp_off, &mbox_status, HSMP_WR);
@@ -229,6 +232,9 @@ static int __hsmp_send_message(struct hsmp_socket *sock, struct hsmp_message *ms
 			usleep_range(1000, 2000);
 	}
 
+	/* Report the raw mailbox status regardless of outcome */
+	msg->smu_response = mbox_status;
+
 	if (unlikely(mbox_status == HSMP_STATUS_NOT_READY)) {
 		dev_err(sock->dev, "Message ID 0x%X failure : SMU timeout (status = 0x%X)\n",
 			msg->msg_id, mbox_status);
@@ -340,6 +346,10 @@ static int hsmp_send_message_locked(struct hsmp_message *msg)
 
 	if (!msg)
 		return -EINVAL;
+
+	/* Default to "not sent" until __hsmp_send_message() runs */
+	msg->smu_response = HSMP_STATUS_NOT_READY;
+
 	ret = validate_message(msg);
 	if (ret)
 		return ret;
@@ -471,6 +481,9 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 	if (copy_struct_from_user(&msg, sizeof(msg), arguser, sizeof(struct hsmp_message)))
 		return -EFAULT;
 
+	/* Default to "not sent" until hsmp_send_message() runs */
+	msg.smu_response = HSMP_STATUS_NOT_READY;
+
 	/*
 	 * The client message set has no per-message descriptor table to
 	 * bounds-check msg_id against or index into, and no per-message
@@ -482,8 +495,10 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 	if (plat_desc->msg_desc) {
 		/* Rejects out-of-range and reserved msg_ids */
 		desc = get_msg_desc(msg.msg_id);
-		if (!desc)
-			return -ENOMSG;
+		if (!desc) {
+			ret = -ENOMSG;
+			goto out;
+		}
 
 		/*
 		 * is_get_msg() below reads msg.args[0] for HSMP_SET_GET
@@ -492,8 +507,10 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 		 * the fd-mode gate read an argument slot the request does
 		 * not actually carry.
 		 */
-		if (msg.num_args != desc->num_args)
-			return -EINVAL;
+		if (msg.num_args != desc->num_args) {
+			ret = -EINVAL;
+			goto out;
+		}
 
 		switch (fp->f_mode & (FMODE_WRITE | FMODE_READ)) {
 		case FMODE_WRITE:
@@ -501,16 +518,20 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 			 * Device is opened in O_WRONLY mode
 			 * Execute only set/configure commands.
 			 */
-			if (is_get_msg(desc, &msg))
-				return -EPERM;
+			if (is_get_msg(desc, &msg)) {
+				ret = -EPERM;
+				goto out;
+			}
 			break;
 		case FMODE_READ:
 			/*
 			 * Device is opened in O_RDONLY mode
 			 * Execute only get/monitor commands.
 			 */
-			if (!is_get_msg(desc, &msg))
-				return -EPERM;
+			if (!is_get_msg(desc, &msg)) {
+				ret = -EPERM;
+				goto out;
+			}
 			break;
 		case FMODE_READ | FMODE_WRITE:
 			/*
@@ -519,30 +540,23 @@ static long hsmp_ioctl_msg(struct file *fp, unsigned long arg)
 			 */
 			break;
 		default:
-			return -EPERM;
+			ret = -EPERM;
+			goto out;
 		}
 	}
 
 	ret = hsmp_send_message(&msg);
-	if (ret)
-		return ret;
 
-	/*
-	 * The client message set has no per-message response_sz to check
-	 * here (desc is NULL); validate_message() already bounded
-	 * msg.response_sz.
-	 */
-	if ((desc ? desc->response_sz : msg.response_sz) > 0) {
-		/* Copy results back to user for get/monitor commands */
-		if (copy_to_user(arguser, &msg, sizeof(struct hsmp_message)))
-			return -EFAULT;
-	}
+out:
+	/* Copy back even on failure, so smu_response is always visible */
+	if (copy_to_user(arguser, &msg, sizeof(struct hsmp_message)))
+		return -EFAULT;
 
-	return 0;
+	return ret;
 }
 
 static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *sock, char *buf,
-					   size_t size);
+					   size_t size, u16 *smu_response);
 
 /*
  * Fetch the firmware metric (telemetry) table for the requested socket and
@@ -558,6 +572,7 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 	void *kbuf __free(kvfree) = NULL;
 	void __user *arguser = (void __user *)arg;
 	struct hsmp_telemetry_data req;
+	u16 smu_response = HSMP_STATUS_NOT_READY;
 	struct hsmp_socket *sock;
 	void __user *user_buf;
 	size_t tbl_size;
@@ -571,13 +586,6 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 	if (copy_from_user(&req, arguser, sizeof(req)))
 		return -EFAULT;
 
-	/*
-	 * Reserved fields must be zero so future kernels can safely
-	 * repurpose them without breaking already-deployed userspace.
-	 */
-	if (req.reserved)
-		return -EINVAL;
-
 	user_buf = u64_to_user_ptr(req.buf);
 
 	/*
@@ -594,8 +602,10 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 	 * which would leave a socket unbind waiting for the write lock.
 	 */
 	scoped_guard(rwsem_read, &hsmp_sock_rwsem) {
-		if (!hsmp_pdev.sock || req.sock_ind >= hsmp_pdev.num_sockets)
-			return -ENODEV;
+		if (!hsmp_pdev.sock || req.sock_ind >= hsmp_pdev.num_sockets) {
+			ret = -ENODEV;
+			break;
+		}
 
 		/*
 		 * Sanitize the user-controlled socket index against speculative
@@ -609,12 +619,16 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 		 */
 		sock_ind = array_index_nospec(req.sock_ind, hsmp_pdev.num_sockets);
 		sock = &hsmp_pdev.sock[sock_ind];
-		if (!sock->metric_tbl_addr)
-			return -ENODEV;
+		if (!sock->metric_tbl_addr) {
+			ret = -ENODEV;
+			break;
+		}
 
 		tbl_size = sock->metric_tbl_size;
-		if (!tbl_size)
-			return -ENODEV;
+		if (!tbl_size) {
+			ret = -ENODEV;
+			break;
+		}
 
 		/*
 		 * A request shorter than the firmware table is served with the
@@ -624,8 +638,10 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 		 * rejected rather than short-written, so a caller can never
 		 * mistake a partial copy for a full one.
 		 */
-		if (!req.size || req.size > tbl_size)
-			return -EINVAL;
+		if (!req.size || req.size > tbl_size) {
+			ret = -EINVAL;
+			break;
+		}
 
 		/*
 		 * The bounce buffer is overwritten in full by memcpy_fromio()
@@ -634,12 +650,19 @@ static long hsmp_ioctl_get_telemetry(struct file *fp, unsigned long arg)
 		 * on every ioctl call.
 		 */
 		kbuf = kvmalloc(tbl_size, GFP_KERNEL);
-		if (!kbuf)
-			return -ENOMEM;
+		if (!kbuf) {
+			ret = -ENOMEM;
+			break;
+		}
 
-		ret = hsmp_metric_tbl_read_locked(sock, kbuf, tbl_size);
+		ret = hsmp_metric_tbl_read_locked(sock, kbuf, tbl_size, &smu_response);
 	}
 
+	/* Report the raw SMU mailbox status back to userspace */
+	req.smu_response = smu_response;
+	if (copy_to_user(arguser, &req, sizeof(req)) && ret >= 0)
+		ret = -EFAULT;
+
 	if (ret < 0)
 		return ret;
 
@@ -667,7 +690,7 @@ long hsmp_ioctl(struct file *fp, unsigned int cmd, unsigned long arg)
  * write while they bring sockets up and tear them down.
  */
 static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *sock, char *buf,
-					   size_t size)
+					   size_t size, u16 *smu_response)
 {
 	struct hsmp_message msg = { 0 };
 	int ret;
@@ -699,6 +722,8 @@ static ssize_t hsmp_metric_tbl_read_locked(struct hsmp_socket *sock, char *buf,
 	guard(mutex)(&sock->metric_read_lock);
 
 	ret = hsmp_send_message_locked(&msg);
+	if (smu_response)
+		*smu_response = msg.smu_response;
 	if (ret)
 		return ret;
 	memcpy_fromio(buf, sock->metric_tbl_addr, size);
@@ -710,7 +735,7 @@ ssize_t hsmp_metric_tbl_read(struct hsmp_socket *sock, char *buf, size_t size)
 {
 	guard(rwsem_read)(&hsmp_sock_rwsem);
 
-	return hsmp_metric_tbl_read_locked(sock, buf, size);
+	return hsmp_metric_tbl_read_locked(sock, buf, size, NULL);
 }
 EXPORT_SYMBOL_NS_GPL(hsmp_metric_tbl_read, "AMD_HSMP");
 
-- 
2.34.1

