Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636478;
	b=Z1tBI3J6dsJA5gVr8RepjdjIx7Qune8wY09JQToCXicL2b0JWwarhOZMZ+dt9kXJMS9u
	 ZA0TXj+i/o0zh4eCpGHryZLYoKb+vGcEugQhnsPpM7Ano8Ej7omfbzBscWYjJ45tuq/pR
	 wtrIA44TYK8CpxQGB+BKay8D2RnVjvhJmOBPf2kJSmGDs+Ff7p1rKP1fjPixYn5WukHZo
	 f13iOTUlyrHnMdJDA/Qd6WpreIXDOKBsKdD+ijwiQCFfzk/V9GS24P98vgFffxcs9ADlB
	 KxuLPRTrVy4XAquSq6OmnSLQ2idIpIepMkTyXmEjreicdHZSdnbqNUtVTZdw08lxlog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636478;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KI4iImCV4rP849nkwpEcJBrL8NNvs2y8B+Hvdh1Pg7E=;
	b=Z6fOa5slN2JKTAOq8H3G/9k4l1YJcXNXzvsdK68EFmhnjKaFNOXb9FOkny0IoP4QU9Xf
	 ojtK3rM+PhXiLsOb4h4DH5qelRhSbal4dRt/Zxk//Em1olU3/hawLRk8AewlJB9gWS/tW
	 y3xTjoQGWOdKajzDngk5pSKBsop0OgUMKKwflBpumU0YXmODPb3Tei+fwRv55GBcGxAuM
	 83KMarVLeHpXCCzL/MEEkQ2XEkeFf/Eq6ZI1YeQF5qnW+80+0/BGVY6P3JFVaG5j1uEVG
	 GXO0PQOzUyQk4PHGoO/RYLDa2e+jp7ULeY9Vu47eF1stv34B93kF8GWy1yK7XUB4QYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14386606A31F;
	Wed, 30 Dec 2026 13:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14386606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: f0a35666045211f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a4029b29-eb93-4cd0-8260-e2d77214dcf7,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:2fe9b6ebbb210e69c037697c81b1c0c2,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-
	100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f0a35666045211f29a56ed5b684f684d-20261230
X-User: huxiaoying@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huxiaoying@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 557590318; Wed, 30 Dec 2026 21:14:27 +0800
From: Tom Hu <huxiaoying@kylinos.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/x86: thinkpad_acpi: Preserve sensor presence on transient errors
Date: Wed, 30 Dec 2026 21:14:24 +0800
Message-Id: <20261230131424.3285025-1-huxiaoying@kylinos.cn>
X-Mailer: git-send-email 2.34.1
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

lapsensor_get() and palmsensor_get() clear *present before evaluating the
ACPI method.  lapsensor_refresh() and palmsensor_refresh() pass
&has_lapsensor and &has_palmsensor as that argument, so one transient ACPI
error clears the feature flag permanently and prevents any later refresh.

Only update the presence output after the query has succeeded.

Fixes: 1ac09656bded ("platform/x86: thinkpad_acpi: Add palm sensor support")
Signed-off-by: Tom Hu <huxiaoying@kylinos.cn>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index f9231a2..e85b204 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -10384,7 +10384,6 @@ static int lapsensor_get(bool *present, bool *state)
 {
 	int output, err;
 
-	*present = false;
 	err = dytc_command(DYTC_CMD_GET, &output);
 	if (err)
 		return err;
@@ -10399,7 +10398,6 @@ static int palmsensor_get(bool *present, bool *state)
 	acpi_handle psensor_handle;
 	int output;
 
-	*present = false;
 	if (ACPI_FAILURE(acpi_get_handle(hkey_handle, "GPSS", &psensor_handle)))
 		return -ENODEV;
 	if (!acpi_evalf(psensor_handle, &output, NULL, "d"))
-- 
2.25.1

