Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033600;
	b=ySGq0+VnFSlUnQAueH9gkH1ekpYwqBfG/kz8FKaoDS3dTwRwaScbZmMU/zwHRTLPTc35
	 HRjZijVDoxeAG1nj0O9Z4Nm2XjIsctSSk6ds1pWUTq/4Wu4fCjz4h0NGS3WVczhmqz6/s
	 l2mQB688X0BI4vuYRcUFxdoGNDoPdHv9/WObvJp10GhmwP8v4flCz7HEj2iNKQF8tG5fI
	 WCKidUsqMNYL27K1rvkC7MyHyHX/t7MlHmkudqqFLCf720z51NmEkqa0J3JTZVzTPJUL+
	 tvHn8HdtlgIjIUhIPGMR09YihYNCfus0slMvzHoMzGe6X8YUZRro6nDYq7jVBjPyUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033600;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=umues63wH7jbsbumI5KNs6T4Yj4M+7oybHqjPtUUOIk=;
	b=gGum4cwCiWNsXFH5qURD1ULH0iUBAG3iCjXHbyWNy90+8iyp3zemNyjme22trMXE1975
	 xxGK4tnJrGcc0J+xDjMypuJrCkAfXjEdQ4tMQ3c3KmfMNsYIScqsd4+6BohLXos4OrLJX
	 iZBjxkAPe3ncGWcD+0coq/Js48T7VxkUDzTp4rDZYH8IA6qXXj/pl4/IwkEhm4na83H0B
	 /maMkGTE1+cDrCrun4J4dQKLKnitvqtHYxYkzRu6eFOVtt2Ee2iP8/6urPhwmv05/UxC9
	 xpNDlAPiFY9JJNmtwxnb2sJ0/BmCfVm0uMuLwVEYjv/cJ/72ofg2Q2LSsGylFhxLPGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=S1AEAhcQ;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AD4606A329;
	Mon, 30 Nov 2026 10:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AD4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=S1AEAhcQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796033554;
	bh=umues63wH7jbsbumI5KNs6T4Yj4M+7oybHqjPtUUOIk=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=S1AEAhcQpHdg2B7d4ec3V7HHDyzUXlVztg/NF29XSwqhQipd0AMwlR7pwist6hA//
	 a/dqyjYrtG/rFsSu1qPfIwU16mQKl3YBEb7eQ1Ae01IzPGtNW8FyQp2Y/hHiA5f7Br
	 mngAArsSdOeTT/SwvXVG1jtggSEtVottBCqWDwGc=
X-QQ-mid: zesmtpgz5t1796033548t800bd872
X-QQ-Originating-IP: NplSiUAXkzWfGBWiC/+Xcj3AtJpbU6XF89BOuKVxApQ=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.244])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 18:12:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2655614935422876674
EX-QQ-RecipientCnt: 7
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v4 2/5] platform/x86: huawei-wmi: bind the Huawei method device
Date: Mon, 30 Nov 2026 18:12:11 +0800
Message-ID: <F4EE7D34C4C37A5E+20261130101218.243426-3-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
References: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OfWmDiPF3NtuEsG+GA5BBV32CEeEqzWpfoht2RYSI+URgSuahwImk2f5
	gaqxndNnIL1beZ+XOdsrDaVgZqbIqJN0l6yzdXRDd3tp+Md4FZePu6YO59gSOLTeveThR27
	FH7GYrjub7UwnOydp9WzWYbFV9D1fHspOLDEAET2VBmgcFKiZFd9WLxo2dirqASf51THtqz
	2RJiTYB+AsP34mwXUmc0USGMlPUU3g7urEQDzGWFiSagNbbWTlXtodOpRoAitFwkyl08jPi
	ncjYOIzDr9JMVbosrGpnihx3RhsuE3PQZmmDae28URdACdUvX5OdoS57hpOJmxNYuJREAyr
	1tQMH3ok5NMcR3X6jI8WL1CmEgq2TnIr0CNTbYUFvx9SHxmABQAH5HG3A5m74RYjIK73U1A
	aFyKVgxzXQgulprOaygzKj4l8ijYNYRo5aoNswzVecBgXq0lzBakwQu1d4xZqxRUtk7qPC5
	A6YO4qtW6ktthHxxHHaO9q2tVKzUlnvojoaZdViLzCAYqhMpLccE9RGqPiSeevtlxtUurEe
	Y2ugo5R9vtw1WpcAXd0zm9cw8iniEX+kG5dvrbAdeOKLRIaDi67KPXPjFjNiMv6SgyvaM9i
	o3Qei0l6QzWVnPzVbv5ktHDylJYbClZw8iVE+jCR1dTshDDEe1Qeop0vQYRTpvEGjfdwPdu
	AICiGMz4if6G6vxVlM7riJzvL4f6zOk90YYdnJmjfuIuiZBOgLjXbfnkLVAk6L0+Qs32vkK
	v6Ta54FdYnQME4ZVkZyo4QgJrJAUp/r3cqIhxdjIkMJPJ5MflJhoMJiOBoRqf2ELBcdBdUf
	JnPOPsibRYtIA6QJzCxN/kGND/DbzCjQzGHNqNq45Q4wAd5c4soe9YLZJso4zZ1cuNWf9qs
	Zemx48+3iNU3u30MKUlRSS11qveKs8UhU08TnPJs73gHm1XSd8t6QsMn2zOY8hfEqZM/f/5
	lfGMBB8+N/hSA5joji0sO74SQIW9eVKSBJggPmusXOb/UfkHb0bve5ypVILkQPwrgrtWAe8
	0o9Jo/hgclBotQaXjPAQn6sMrqNnV29GzKpiI76GnLGtiTJ2bE3U+XeRlt91Vx6frqj2Lgo
	AmzeNxa53QT
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Bind the method GUID on the WMI bus and give its platform device the
bound wdev for method calls. Unregister the platform device before the
method driver releases the binding. Keep the platform sysfs location
and the input-only path on machines without the method GUID.

Allocate platform state on probe and unwind previously registered
input handlers if a later input device fails to register.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 109 ++++++++++++++++++++----------
 1 file changed, 75 insertions(+), 34 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 559731d15..690bd0abc 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -60,6 +60,7 @@ struct huawei_wmi_debug {
 };
 
 struct huawei_wmi {
+	struct wmi_device *wdev;
 	bool battery_available;
 	bool fn_lock_available;
 
@@ -156,7 +157,7 @@ static int huawei_wmi_call(struct huawei_wmi *huawei,
 	acpi_status status;
 
 	mutex_lock(&huawei->wmi_lock);
-	status = wmi_evaluate_method(HWMI_METHOD_GUID, 0, 1, in, out);
+	status = wmidev_evaluate_method(huawei->wdev, 0, 1, in, out);
 	mutex_unlock(&huawei->wmi_lock);
 	if (ACPI_FAILURE(status)) {
 		dev_err(huawei->dev, "Failed to evaluate wmi method\n");
@@ -880,25 +881,36 @@ static const struct wmi_device_id huawei_wmi_events_id_table[] = {
 
 static int huawei_wmi_probe(struct platform_device *pdev)
 {
-	const struct wmi_device_id *guid = huawei_wmi_events_id_table;
+	const struct wmi_device_id *guid;
+	struct wmi_device **method = dev_get_platdata(&pdev->dev);
 	int err;
 
+	huawei_wmi = devm_kzalloc(&pdev->dev, sizeof(*huawei_wmi), GFP_KERNEL);
+	if (!huawei_wmi)
+		return -ENOMEM;
+
+	huawei_wmi->wdev = method ? *method : NULL;
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
-	while (*guid->guid_string) {
-		if (wmi_has_guid(guid->guid_string)) {
-			err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
-			if (err) {
-				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-				return err;
-			}
-		}
+	for (guid = huawei_wmi_events_id_table; *guid->guid_string; guid++) {
+		if (!wmi_has_guid(guid->guid_string))
+			continue;
 
-		guid++;
+		err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
+		if (!err)
+			continue;
+
+		dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
+		while (guid != huawei_wmi_events_id_table) {
+			guid--;
+			if (wmi_has_guid(guid->guid_string))
+				huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
+		}
+		return err;
 	}
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+	if (huawei_wmi->wdev) {
 		mutex_init(&huawei_wmi->wmi_lock);
 
 		huawei_wmi_leds_setup(&pdev->dev);
@@ -921,7 +933,7 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		guid++;
 	}
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+	if (huawei_wmi->wdev) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
 		huawei_wmi_fn_lock_exit(&pdev->dev);
@@ -936,14 +948,46 @@ static struct platform_driver huawei_wmi_driver = {
 	.remove = huawei_wmi_remove,
 };
 
-static __init int huawei_wmi_init(void)
+/*
+ * Keep the platform device and its existing userspace paths on both
+ * method-capable and older event-only machines.
+ */
+static struct platform_device *legacy_pdev;
+
+static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
 {
 	struct platform_device *pdev;
-	int err;
 
-	huawei_wmi = kzalloc_obj(struct huawei_wmi);
-	if (!huawei_wmi)
-		return -ENOMEM;
+	pdev = platform_device_register_data(NULL, "huawei-wmi", PLATFORM_DEVID_NONE,
+					     &wdev, sizeof(wdev));
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	dev_set_drvdata(&wdev->dev, pdev);
+	return 0;
+}
+
+static void huawei_wmi_method_remove(struct wmi_device *wdev)
+{
+	platform_device_unregister(dev_get_drvdata(&wdev->dev));
+}
+
+static const struct wmi_device_id huawei_wmi_method_ids[] = {
+	{ HWMI_METHOD_GUID },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_method_ids);
+
+static struct wmi_driver huawei_wmi_method_driver = {
+	.driver.name = "huawei-wmi-method",
+	.id_table = huawei_wmi_method_ids,
+	.probe = huawei_wmi_method_probe,
+	.remove = huawei_wmi_method_remove,
+};
+
+static __init int huawei_wmi_init(void)
+{
+	int err;
 
 	quirks = &quirk_unknown;
 	dmi_check_system(huawei_quirks);
@@ -954,37 +998,34 @@ static __init int huawei_wmi_init(void)
 
 	err = platform_driver_register(&huawei_wmi_driver);
 	if (err)
-		goto pdrv_err;
+		return err;
 
-	pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE, NULL, 0);
-	if (IS_ERR(pdev)) {
-		err = PTR_ERR(pdev);
-		goto pdev_err;
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		err = wmi_driver_register(&huawei_wmi_method_driver);
+	} else {
+		legacy_pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE,
+							      NULL, 0);
+		err = PTR_ERR_OR_ZERO(legacy_pdev);
 	}
+	if (err)
+		platform_driver_unregister(&huawei_wmi_driver);
 
-	return 0;
-
-pdev_err:
-	platform_driver_unregister(&huawei_wmi_driver);
-pdrv_err:
-	kfree(huawei_wmi);
 	return err;
 }
 
 static __exit void huawei_wmi_exit(void)
 {
-	struct platform_device *pdev = to_platform_device(huawei_wmi->dev);
+	if (legacy_pdev)
+		platform_device_unregister(legacy_pdev);
+	else
+		wmi_driver_unregister(&huawei_wmi_method_driver);
 
-	platform_device_unregister(pdev);
 	platform_driver_unregister(&huawei_wmi_driver);
-
-	kfree(huawei_wmi);
 }
 
 module_init(huawei_wmi_init);
 module_exit(huawei_wmi_exit);
 
-MODULE_ALIAS("wmi:"HWMI_METHOD_GUID);
 MODULE_DEVICE_TABLE(wmi, huawei_wmi_events_id_table);
 MODULE_AUTHOR("Ayman Bagabas <ayman.bagabas@gmail.com>");
 MODULE_DESCRIPTION("Huawei WMI laptop extras driver");
-- 
2.55.0

