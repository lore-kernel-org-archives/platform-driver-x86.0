Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679819;
	b=i6ZEsOdIcBKpKYGyS5S44qW8UjFUfa9xJoou7tR7JiLq7C7JRMe8zQ9zge0HLLcKgh/L
	 zB3yzvAs4r5wPdaz8Mqs6sa5pAnzV9gx93U3qt4qjYp4EjY3eSjcf/5+3POUEqruftG1n
	 p2WogAt0X3zdXtLnMmgascCgRCmOK4TyVOi0B4dpJVxEKBqolf+utfGD8KTeI/n1CgoID
	 VDg9RYBAhy47wTQ/mn6Ua7smq9/nonVdddgKkxZhkU64dGeekrWIy8A1e3o+zYCBUFbOF
	 OYenYTGOJ0dqD7h2wZLjb4139zSv7XTE15k5HeIbzeyJNTaTKUN0vUJfpfVrd8AZwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679819;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fds54MCijW2lx6tPS21dUg73IN+FXMB6waAH3EsQ6Pw=;
	b=foJVrjULP4UKNqp0LwWhz6guXy1XK5knhNuW6CDH+1rgs26HhyfjG8E6e5wXiYnubZVd
	 Yr37KLs3XOClKvurunNoCK8bPZNHPgvHwXUaiLHPUgD5ZgSir8JDZI/h5l8YLKMJGGI8N
	 qA1udJJburwftDLmg6eAnsiL1BkesbftFkx1/8y+dxysqOJJ9bMtaZbtJsbm9YcGAd0uV
	 9DHnIyEOWWLv9wB5b88LgHptZEz4QK6cbW9S1LAx98YstjBN/5/bUpNpCFh7j8nyAUmL7
	 Dlwtjs7W44lP+BFHzaQnGd2+6h16UErUEsRpehkMxo6BmVZSSlFl/3jh7lZMUqsB2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E572606A683;
	Thu, 31 Dec 2026 01:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E572606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: dc0e7cc004b711f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:971f380d-227c-45c2-bd43-a0fc4cc1f8c0,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-24
X-CID-META: VersionHash:7db8b62,CLOUDID:087471b86ebd7db5d5fdcb8a2964e903,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: dc0e7cc004b711f29a56ed5b684f684d-20261231
X-User: huxiaoying@kylinos.cn
Received: from thinksys.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <huxiaoying@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2070420129; Thu, 31 Dec 2026 09:16:51 +0800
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
Subject: [PATCH v2] platform/x86: thinkpad_acpi: Preserve sensor presence on transient errors
Date: Thu, 31 Dec 2026 09:16:47 +0800
Message-Id: <20261231011647.3290940-2-huxiaoying@kylinos.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231011647.3290940-1-huxiaoying@kylinos.cn>
References: <20261230131424.3285025-1-huxiaoying@kylinos.cn> <179864963270.1183290.815984509013227095.b4-review@b4>
 <20261231011647.3290940-1-huxiaoying@kylinos.cn>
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

Refactor the getters so they no longer receive pointers to the has_* flags.
lapsensor_get() now only returns the sensor state, and palmsensor_get()
reports presence through a caller-provided local variable.  Only
tpacpi_proxsensor_init() and the refresh functions update has_lapsensor and
has_palmsensor after successful queries.

Fixes: 1ac09656bded ("platform/x86: thinkpad_acpi: Add palm sensor support")
Signed-off-by: Tom Hu <huxiaoying@kylinos.cn>
---
Changes in v2:
- Refactor lapsensor_get() and palmsensor_get() so they no longer
  receive pointers to has_lapsensor/has_palmsensor; only the callers
  update the flags after successful queries (Rong Zhang).

 drivers/platform/x86/lenovo/thinkpad_acpi.c | 22 ++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index f9231a2..e9a3fe3 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -10380,16 +10380,14 @@ static int dytc_command(int command, int *output)
 	return 0;
 }
 
-static int lapsensor_get(bool *present, bool *state)
+static int lapsensor_get(bool *state)
 {
 	int output, err;
 
-	*present = false;
 	err = dytc_command(DYTC_CMD_GET, &output);
 	if (err)
 		return err;
 
-	*present = true; /*If we get his far, we have lapmode support*/
 	*state = output & BIT(DYTC_GET_LAPMODE_BIT) ? true : false;
 	return 0;
 }
@@ -10399,7 +10397,6 @@ static int palmsensor_get(bool *present, bool *state)
 	acpi_handle psensor_handle;
 	int output;
 
-	*present = false;
 	if (ACPI_FAILURE(acpi_get_handle(hkey_handle, "GPSS", &psensor_handle)))
 		return -ENODEV;
 	if (!acpi_evalf(psensor_handle, &output, NULL, "d"))
@@ -10416,7 +10413,7 @@ static void lapsensor_refresh(void)
 	int err;
 
 	if (has_lapsensor) {
-		err = lapsensor_get(&has_lapsensor, &state);
+		err = lapsensor_get(&state);
 		if (err)
 			return;
 		if (lap_state != state) {
@@ -10428,13 +10425,14 @@ static void lapsensor_refresh(void)
 
 static void palmsensor_refresh(void)
 {
-	bool state;
+	bool palm_present, state;
 	int err;
 
 	if (has_palmsensor) {
-		err = palmsensor_get(&has_palmsensor, &state);
+		err = palmsensor_get(&palm_present, &state);
 		if (err)
 			return;
+		has_palmsensor = palm_present;
 		if (palm_state != state) {
 			palm_state = state;
 			sysfs_notify(&tpacpi_pdev->dev.kobj, NULL, "palmsensor");
@@ -10493,10 +10491,11 @@ static const struct attribute_group proxsensor_attr_group = {
 
 static int tpacpi_proxsensor_init(struct ibm_init_struct *iibm)
 {
+	bool palm_present = false;
 	int palm_err, lap_err;
 
-	palm_err = palmsensor_get(&has_palmsensor, &palm_state);
-	lap_err = lapsensor_get(&has_lapsensor, &lap_state);
+	palm_err = palmsensor_get(&palm_present, &palm_state);
+	lap_err = lapsensor_get(&lap_state);
 	/* If support isn't available for both devices return -ENODEV */
 	if ((palm_err == -ENODEV) && (lap_err == -ENODEV))
 		return -ENODEV;
@@ -10506,6 +10505,11 @@ static int tpacpi_proxsensor_init(struct ibm_init_struct *iibm)
 	if (lap_err && (lap_err != -ENODEV))
 		return lap_err;
 
+	if (!palm_err)
+		has_palmsensor = palm_present;
+	if (!lap_err)
+		has_lapsensor = true;
+
 	return 0;
 }
 
-- 
2.25.1

