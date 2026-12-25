Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196855;
	b=qr3NuoMbndwUkFRC5SWQrYdxVZaqSqvBF1jGCc7zOBDzb8EAM08tD5Q4yQL5suPq5XCL
	 F1rpRMGckUiGIy7O9X+J0b+MpK4jX++n4ezqNU79jzLLjFYsOj6Xd0P6e11pXnQSgMebQ
	 WSNdDogABkJjVPFoiM9BaVSI8c+BdH3Oaszsk+yHKM2ujUiKw7yYpR8o75k8Qpvn25SEc
	 JK4MLBveXxt+AJS/GztUN5Wbax25EM35aIx5lyFqT9V4gOmelE4NeB0LB/gXnxx3bK4p6
	 kJRo0e5HBgouzZ3WQK9eB8S/E9cCdELsSTESbzfREHjolQoZ0r4ga31YzA42VGO2QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196855;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aAHu3v2ykPDjluG409SCOtnijWCIt9gNxYJucXeADZM=;
	b=kAHAcicEWCYWTasB9GG76lFGdVt3e4/CQoV+YqVXfgdpgW/BWfMBSGuUhVjXDQDEUG/w
	 wXjFUFhBxdiLh/pOy+kuQfKigiARm1dcpXJU5ylZGwO8/YkwMhVRZzU91Wadklbn+04Ev
	 tmHj5cyo18O18pg8qVIoNX/htHEsUgCOu/XQncJbzxwqlRZXYK1OJjWhWoXeGINfvJeiB
	 p7aFjabhhRmf5nf0ujMAkqt+7JH0DHRxzoDjFrEQ3d9GNy07vYI8taYTntJOhb5+BY9tN
	 e5XwDl1dkSMghn2gPsuhtDY3Aaz5mA8vVLMEZEfks36mCDx98poEsBZgBH+Ki2bPOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DjYtJzfg;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A021606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 25 Dec 2026 11:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A021606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DjYtJzfg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=aA
	Hu3v2ykPDjluG409SCOtnijWCIt9gNxYJucXeADZM=; b=DjYtJzfgHTmQc0YNSW
	G2kvBT0lGuilgPd9ahERdLjrsmOANZsXN/khPqjvhrLEDLMV84zjyNuy/pu53Hbt
	hVaqf9a46qbWa6Y2/R3GH2VGEVhxyvKf3FLa2bEPJiHzvRPZANaSPFKZAGNjyIJy
	I/k25kN3LrDmVtnmPfs1lp8+4=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDX_yBXTi5rznjrRA--.38263S2;
	Fri, 25 Dec 2026 19:07:04 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Shyam-sundar.S-k@amd.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH] platform/x86/amd/pmf: validate policy action count
Date: Fri, 25 Dec 2026 11:07:03 +0000
Message-Id: <20261225110703.158563-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDX_yBXTi5rznjrRA--.38263S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr1fuw4UAFy7GryfCry3Arb_yoW8Xw1rpF
	Z8K34fCrW0ka1fta17J3W09FW5Cw1vyFWYgFyxAwnrAasFg3Z7Kas8t3WYyr4qyr4rA3W7
	XrWjgFZ5ZF4F9r7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pENVywUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BgQHmsuTli6TwAA3g

The PMF trusted application returns actions_count through shared memory, but
amd_pmf_apply_policies() uses it to index a fixed actions_list without
checking TA_PMF_ACTION_MAX. Counts above the array size make the loop consume
adjacent shared-memory fields and sufficiently large counts read beyond the
shared allocation.

Reject an action count larger than actions_list before applying any returned
policy actions.

Fixes: 7c45534afa44 ("platform/x86/amd/pmf: Add support for PMF Policy Binary")

---
Tested: ASan reproduces a heap-buffer-overflow read for a large modeled TEE action count. Patched counts 0, 1, 32, 33, and 100000 pass, with oversized counts rejected before indexing.
Reproduction material: https://gist.github.com/shaos26/f6cae3f9cf705e89b6fbecc3ba716de9

drivers/platform/x86/amd/pmf/tee-if.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/x86/amd/pmf/tee-if.c b/drivers/platform/x86/amd/pmf/tee-if.c
index 2ed2ea4abeb6..ee6a742ce2f9 100644
--- a/drivers/platform/x86/amd/pmf/tee-if.c
+++ b/drivers/platform/x86/amd/pmf/tee-if.c
@@ -119,6 +119,12 @@ static void amd_pmf_apply_policies(struct amd_pmf_dev *dev, struct ta_pmf_enact_
 	u32 val;
 	int idx;
 
+	if (out->actions_count > ARRAY_SIZE(out->actions_list)) {
+		dev_err(dev->dev, "invalid policy action count %u\n",
+			out->actions_count);
+		return;
+	}
+
 	for (idx = 0; idx < out->actions_count; idx++) {
 		action = &out->actions_list[idx];
 		val = action->value;

