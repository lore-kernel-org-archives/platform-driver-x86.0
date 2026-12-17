Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496881;
	b=XG6AFkEltKR/pW2RyN+cJ1THr4bmxlVpv3a361AWzFSiajIh4yQxuLcFIxw6J72c4rAd
	 XtgnRIvcoe2GdAakDx96T/LLY5iGwDd1EKgmwLz0ViPed+PkzvoMpDD2DDOpLTeRVF3di
	 dWIa23m/3I/kL2Jsk2qJl21UBr9XS3/+c4o//ocKBdrOQ/rNU4I/rjwBevzEoLtrp9YcG
	 EPAVoZ3DBtDXzxqAJ25/ffEgJWt4epBc4aOb0JICK+iqjZZiiQoc7kTx8MXM2Z6t4/YmL
	 3Uk7cze1+E2LT13fT10PbU6g85JRhLHKqGd+5pGEg4AD52Wf7FIcHpSmS2/z3uXAkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496881;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=fuDHWDyALZ0SEAP+Sv1zj1GuNYGV1zE2NktZC193cA8=;
	b=GUfciHwTido21KiDNvX/uBtShJuflzk2VrGAb/E1+51PNkgY73GZb7ixb6bKg0nm40I+
	 QKlAGU2jx4xZtSlaDgZqc8xrDAHZXH5EfIjTXBrUcs9rj0Ie/3cXcQOIqArvqlJY6hLEx
	 /L5mDkobva1OodO+hjXv+oyrWQQFUQO7Uv2zz7sfUw+cLPUvBBtgS6YYABhbKE3nioHb0
	 MsndQuGCD+IFR9/getZZBFsaWYnVZWi/DQi+pZDP9oMgP9Gd7PnGQ/BRY+udr/xKz5qLv
	 VYos15MBhexmKMQDtpNP1jXzeb0bymPRgD0EDnJTT6qWpsddZKHMdg5W5OQ1aZCH4xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=yRb8bD+E;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF95606A33D;
	Thu, 17 Dec 2026 08:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF95606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=yRb8bD+E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1797496813;
	bh=fuDHWDyALZ0SEAP+Sv1zj1GuNYGV1zE2NktZC193cA8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=yRb8bD+Er41huZXCLKa8p+RTcAfiEUZYiK3kKDpTL72aOs/Q1mF6Getg6GZ79Fakf
	 PB5ULkAiFfI15yOeqCsIcKSrbmApS/tLSSQVB03LtrN5+AhSWJaUL5mvViC2gJyoUN
	 hVXfuIMTqtMvvV//zoaXsT+SikrqO2AtTI7YD7VE=
X-QQ-mid: esmtpgz10t1797496803t342da462
X-QQ-Originating-IP: j7c+KQY/mHvg6CCNUfrDGMgxKmqnPzo4roSEQYkpGt8=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.242])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 17 Dec 2026 16:40:01 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8774373412921336310
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: [PATCH v6 3/6] platform/x86: huawei-wmi: Pass the controller to battery attributes
Date: Thu, 17 Dec 2026 16:39:50 +0800
Message-ID: <3DCE2916EA8C7FB9+20261217083953.231837-3-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OanpiDkno5AWm/S2sL/gOxM0yUBOz28PjgX2aYhFWWAsjdEtqgZayMnI
	+t0Xd44qLj87St55FQXcKPUoh+BYR24hTAvjbK6yJC5C0X8XzzE+T5IH3Zx1fPaq2v0IFCL
	zqnta+Ku4+nwWauJTfJCme936E3viVj+P2rEtlvPqQK+bcxTZXHZc4fxVyrfTipIbZNftqB
	171RWONmUlhBblcj1sq4TYJ5vVMNn906OEtKXT5E1O/ybWfsCZA90uFubD9aaqJrhICXF0I
	WX97eCr4zKbcwWiXqZk2kSOw7zb+iAGz2xXOQqr3VXjPmcq200YqyW5YSf1U3WzCUMXbNXB
	qsyRc4UUtagEjghuOiqY6skhLnQDGvId9vkbHvKrBK9NTEX1CDvvSBphmkOlNb+IVOfHWjN
	bOhLYS5Pr74jcPfEUg8HIBFfW6ZjeZKf0He+EK82MIt3zHC5AC6T3jWNrZrvvfN58a8z9YX
	FZY3LGY3MIgeG8K9Yv3fZeFVUgwRBt+LdLHJz4kCMbof59n+Xk7z0AjZB/kRdtjtwEUZaIH
	433oJCSTWT45WZu+wEicMIgof9wMBi1Tq8yWewcKJ66B/ysTtbFusBLxWw+LtQUOBctdQX6
	UijnPE8P1UBVTI0PppbSC7u3K/u9DSpe9SsaE1Gqw+lxyjTMuxuBqMJvdWoBFX9T4t0dhCs
	sxSZ4/2aYNhiMhLf73q7TR4t7Z9pH7168MCVZWRAHwqTiczdJiHM0f725fwnWNoE5yljpwo
	+RPO+0XUDzvQejehaUpT8mSCyznyD0VQshHJCz90rzavV99Dico4Oj0EfJlRxC9TtpEuWVp
	T7NzGGZu6owaS9IqOZ0S8/wGsjlqFmwJZ1OU5yqUjYPHGG57L9hiJdO6+otyjx4Qeht6BeT
	lsUqoz8shFfwsdN2wdqdSkgizV1X+j1TREXNHtVWnBT1nwpimj3r6Eb+x95+uw5T/L2DKYv
	2bubdGd5YQW2e7MlMY+Rc/RkKrPI6nONoUw0nL11sZTtTqs2S0L+MFSX5bUeIfo2+Fj+RUC
	uPDKmyq9e6r5mMWk5vAXs5H1nT0STU6shYr6OHROI3iO4gWZlO/PRwJaBpnwM=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

The combined thresholds file belongs to the Huawei platform device.
The start and end files belong to the ACPI battery, whose driver data
does not point to the Huawei controller.

Use the platform device to find the controller for the per-battery
attributes while the battery hook is registered. Pass that controller
through the threshold helpers, including the reset quirk, so they no
longer use the global pointer to select charge mode handling.

Keep the firmware commands and threshold policy unchanged.

OpenAI Codex helped with the code, changelog and QEMU tests.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 40 +++++++++++++++++++------------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 7354ed285..d23f32c0f 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -466,12 +466,12 @@ static int huawei_wmi_charge_mode_set(int start, int end)
 	return huawei_wmi_cmd(arg.cmd, NULL, 0);
 }
 
-static int huawei_wmi_battery_get(int *start, int *end)
+static int huawei_wmi_battery_get(struct huawei_wmi *huawei, int *start, int *end)
 {
 	u8 ret[HWMI_BUF_SIZE];
 	int err, i, s, e;
 
-	if (huawei_wmi->charge_mode_available) {
+	if (huawei->charge_mode_available) {
 		struct hwmi_charge_mode values;
 
 		err = huawei_wmi_charge_mode_get(&values);
@@ -501,7 +501,7 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	} while (i > 2 && !ret[i--]);
 
 	/* A 0/0 pair means that charging is not limited. */
-	if (huawei_wmi->charge_mode_available && !s && !e)
+	if (huawei->charge_mode_available && !s && !e)
 		e = 100;
 
 	if (start)
@@ -512,7 +512,7 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	return 0;
 }
 
-static int huawei_wmi_battery_set(int start, int end)
+static int huawei_wmi_battery_set(struct huawei_wmi *huawei, int start, int end)
 {
 	union hwmi_arg arg;
 	int err;
@@ -520,7 +520,7 @@ static int huawei_wmi_battery_set(int start, int end)
 	if (start < 0 || end < 0 || start > 100 || end > 100)
 		return -EINVAL;
 
-	if (huawei_wmi->charge_mode_available)
+	if (huawei->charge_mode_available)
 		return huawei_wmi_charge_mode_set(start, end);
 
 	arg.cmd = BATTERY_THRESH_SET;
@@ -533,7 +533,7 @@ static int huawei_wmi_battery_set(int start, int end)
 	 * make sure these values make their way to EC memory.
 	 */
 	if (quirks && quirks->battery_reset && start == 0 && end == 100) {
-		err = huawei_wmi_battery_set(0, 0);
+		err = huawei_wmi_battery_set(huawei, 0, 0);
 		if (err)
 			return err;
 
@@ -545,13 +545,18 @@ static int huawei_wmi_battery_set(int start, int end)
 	return err;
 }
 
+/*
+ * The per-battery files belong to the ACPI battery. They access the platform
+ * controller only while its battery hook is registered.
+ */
 static ssize_t charge_control_start_threshold_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start;
 
-	err = huawei_wmi_battery_get(&start, NULL);
+	err = huawei_wmi_battery_get(huawei, &start, NULL);
 	if (err)
 		return err;
 
@@ -562,9 +567,10 @@ static ssize_t charge_control_end_threshold_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, end;
 
-	err = huawei_wmi_battery_get(NULL, &end);
+	err = huawei_wmi_battery_get(huawei, NULL, &end);
 	if (err)
 		return err;
 
@@ -575,9 +581,10 @@ static ssize_t charge_control_thresholds_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(&start, &end);
+	err = huawei_wmi_battery_get(huawei, &start, &end);
 	if (err)
 		return err;
 
@@ -588,16 +595,17 @@ static ssize_t charge_control_start_threshold_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(NULL, &end);
+	err = huawei_wmi_battery_get(huawei, NULL, &end);
 	if (err)
 		return err;
 
 	if (sscanf(buf, "%d", &start) != 1)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -608,16 +616,17 @@ static ssize_t charge_control_end_threshold_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(&start, NULL);
+	err = huawei_wmi_battery_get(huawei, &start, NULL);
 	if (err)
 		return err;
 
 	if (sscanf(buf, "%d", &end) != 1)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -628,12 +637,13 @@ static ssize_t charge_control_thresholds_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 	int err, start, end;
 
 	if (sscanf(buf, "%d %d", &start, &end) != 2)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -687,7 +697,7 @@ static void huawei_wmi_battery_setup(struct device *dev)
 					!huawei_wmi_charge_mode_get(&values) &&
 					memchr_inv(&values, 0, sizeof(values));
 	huawei->battery_available = true;
-	if (huawei_wmi_battery_get(NULL, NULL)) {
+	if (huawei_wmi_battery_get(huawei, NULL, NULL)) {
 		huawei->battery_available = false;
 		return;
 	}
-- 
2.55.0

