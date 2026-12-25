Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216206;
	b=MRrNWkHYTnjcLWuQp//7gjz6j4bNqXBelKV5jlmpA+OeKqmXcnH7VW1C214cFZLw6W8S
	 SsFl9PAMi1dQoY86HVd382nnzavW0BmuFf798NcRcqE9Flde3ZtdJPEu/SedmiFR5FwMl
	 cgEZYGSXIFtqLxrcov5Dfd0n+1nZoHAl0aI9ROels4yP51TqHAS027vI+shDa6J7dm4eK
	 awrIBaVffSK7s4qOyiUGEODTCmdxG+egq69sSOUsFIirjkjxA2YZP63oOZGlZE8e3cUw0
	 o+CavTlFOknp6yqUcfbCnH6oUXQRoJ3P0HKMg927KD6JLcfw5pbjrgaK2CTmnRIkLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216206;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=LIzuVOXQxng7Hx94oEDScFKb5pTDZu87e9J1Aa1JcCo=;
	b=DQrDLd87GVjWjJDhljki6B4a45HaWo+wUBbP8/dbBz/1Yog1wtPuXbQiayIQEe3PQ8q4
	 l9muiDnP5I5q/xccLtbnBZWxMce50sqsmyBLCI9OAdgHGmIr2kbS5amuKmWq+G0eOT8bT
	 I71GTkgY1puOUNevEtrUTLZ8X20boO9ZoUesie0fh91gkSb9dSCAZAqtJdZC79fZSGm/Y
	 l2Ly5fL3gfSqsknCJPpCDHsbljuKbW0vU23xeqqbVA5hn7MM26JoZjZxCC+qr5xKlhvO6
	 NAlNZ0cK9i9KUDXqB3XfuQtiEmiwKAG+QD0DHKYNGqjIH4y7uQ3HSHBkgCLI37dbv7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69C6606A31A;
	Fri, 25 Dec 2026 16:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B69C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpsz6t1798216131t08ed6853
X-QQ-Originating-IP: /DM/F9r5YQ4ntTNVTZ/ilZP3+lkxhm+ZZ6uWi/gEmo4=
Received: from yoga14s ( [113.246.118.206])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 26 Dec 2026 00:28:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4864087372457192802
From: Luo Qiu <luoqiu@kylinsec.com.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] platform/x86: ideapad-laptop: Fix DYTC profile use-after-free
Date: Sat, 26 Dec 2026 00:28:42 +0800
Message-ID: <DA72EC727754554D+20261225162842.4041-1-luoqiu@kylinsec.com.cn>
X-Mailer: git-send-email 2.98.0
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
Feedback-ID: zesmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NULd4DJcKZL/Kw8r4CddLKIjyatcFsoCJnFUydhP5FBv+Npy9qx4Z3Ws
	0+QnIL6WiZt6g4WkLkluuYYrjmJI4JxVijnEUdnekYalI9YxWhCyPsacmVjrZHGiDd3QyI+
	gZUnNsGgKxqfjMI1Z2d34f80kpC7AmS+hpd5tBE3AW3GOB20ISmA2yArYaVRmfmY8RbarDW
	eVqwb5mDEh3B8BjmBzSbod35NY0pLlcK9rnAuiwxjUehV0hmx+qTUeohLwxntvE8VnptHFa
	a/W/V+CV5bjHlebJesJgD2F5RF4Ty5FgSWFNN6JVsXE6jJy4CNHmW5nvxk8iKJ1m4e2O/uN
	Cma+ptnmjRDY0AVMh1btzoGKOHf2BKDwh64dV14ToxKI7/LaZOmV4te+VIJDyUVioFHKjwL
	dDaKVSQ5X7SU0O3CMD6J2l4E2MWkb33WSBEYm+U7xnLMElaXO/eTw97l3TQlsBq8cb2msXU
	B70TmX+EpwumnOd2AZwE+iAi7ix6XIuZZx24EJeZA5AU4tro86N6251LUBh8STCiPuaZDfa
	yACUxTWF1di54zYK9cvVQ/A+DY4DHdIfyJuCrPzEQG7hkNvBZElOi7OtBcuFT+6BxNllRk+
	fgCNt3cE73v6S2koe6+vGg7TktvsSFbQCwpor7YhgeizGT7CtdtHpO+WGyJy/lp9RG8ZCAX
	RV++0/K93owUNCbJGBZk3i7fJUMm7+iCF51La0m0kRKh5Q5n7sUyaJXV+N4NT9/ZY62/klE
	WBMP46psZlMA/HqTFrX7nxuOneL0eUMnHNICo2GP+9Qius8qyJOLl3g+hJAtvVecOeU0JhF
	tL0BcJYqkpKJIxnBe+Y6Pb4GXi48sTqTwQ0BnOKUQ3p7kSH+FjNtIaNNNLi6Gh3KDo1T6Rd
	m91MQJoWrYXaAycUjhgcEUSkNwOv2XGZqnRiSYSK5wunaImqW9DZUuy5YvK0NAQZheyWb78
	NNOr65Du5wtQIZjR095WXbaJZ4Qc5F95SVK7MCDGjUxxP/6UM6b9vVUS5
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

ideapad_dytc_profile_exit() is called from both
ideapad_acpi_remove() and the probe failure path. It destroys
priv->dytc->mutex and frees priv->dytc, but the platform profile
device is registered with devm_platform_profile_register().

Devres cleanup runs after the driver remove callback, so the profile
device remains registered after its drvdata has been freed. A concurrent
read of its profile sysfs attribute then calls into the driver with the
stale pointer:

  BUG: KASAN: slab-use-after-free in dytc_profile_get+0xb1/0xe0 [ideapad_laptop]

  Call Trace:
    dytc_profile_get+0xb1/0xe0 [ideapad_laptop]
    profile_show+0xe4/0x1d0
    dev_attr_show+0x4a/0x90
    sysfs_kf_seq_show+0x29e/0x4a0

  Allocated by task 411:
    ideapad_acpi_add+0xd1f/0x2420 [ideapad_laptop]

  Freed by task 7150:
    kfree+0x1c7/0x500
    ideapad_acpi_remove+0x148/0x3d0 [ideapad_laptop]
    device_release_driver_internal+0x35c/0x560
    unbind_store+0xde/0x100

Subsequent reads through the stale drvdata also observe corrupted
values. They trigger WARN_ON(val >= PLATFORM_PROFILE_LAST) in
get_class_profile() and fail with -EINVAL.

Keep the DYTC allocation and mutex lifetime under devres by
registering a release action before registering the platform profile.
Reverse-order devres cleanup then unregisters the profile before
destroying the mutex and freeing dytc. The caller continues probing when
DYTC setup fails, so release the action immediately if platform profile
registration fails.

Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_profile_register()")
Cc: stable@vger.kernel.org
Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
---
Changes in v2:
- Manage the complete DYTC lifetime through devres: register a release
  action for dytc and its mutex before the devm-managed platform profile
  registration. Reverse-order cleanup unregisters the profile before
  destroying the mutex and freeing dytc.
- Release the action immediately if platform profile registration fails,
  because probe continues without DYTC after non-fatal initialization
  errors.
- Assign priv->dytc only after all registrations succeed.
- Add Cc: stable and Suggested-by tags, and update the commit description.

 drivers/platform/x86/lenovo/ideapad-laptop.c | 57 +++++++++-----------
 1 file changed, 26 insertions(+), 31 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 391d282113f5..d6c9319ebf00 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1203,8 +1203,18 @@ static const struct platform_profile_ops dytc_profile_ops = {
 	.profile_set = dytc_profile_set,
 };
 
+static void ideapad_dytc_profile_release(void *data)
+{
+	struct ideapad_dytc_priv *dytc = data;
+
+	mutex_destroy(&dytc->mutex);
+	kfree(dytc);
+}
+
 static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 {
+	struct device *dev = &priv->platform_device->dev;
+	struct ideapad_dytc_priv *dytc;
 	int err, dytc_version;
 	unsigned long output;
 
@@ -1236,45 +1246,33 @@ static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 		return -ENODEV;
 	}
 
-	priv->dytc = kzalloc_obj(*priv->dytc);
-	if (!priv->dytc)
+	dytc = kzalloc_obj(*dytc);
+	if (!dytc)
 		return -ENOMEM;
 
-	mutex_init(&priv->dytc->mutex);
+	mutex_init(&dytc->mutex);
 
-	priv->dytc->priv = priv;
+	err = devm_add_action_or_reset(dev, ideapad_dytc_profile_release, dytc);
+	if (err)
+		return err;
+
+	dytc->priv = priv;
 
 	/* Create platform_profile structure and register */
-	priv->dytc->ppdev = devm_platform_profile_register(&priv->platform_device->dev,
-							   "ideapad-laptop", priv->dytc,
-							   &dytc_profile_ops);
-	if (IS_ERR(priv->dytc->ppdev)) {
-		err = PTR_ERR(priv->dytc->ppdev);
-		goto pp_reg_failed;
+	dytc->ppdev = devm_platform_profile_register(dev, "ideapad-laptop",
+						     dytc, &dytc_profile_ops);
+	if (IS_ERR(dytc->ppdev)) {
+		err = PTR_ERR(dytc->ppdev);
+		devm_release_action(dev, ideapad_dytc_profile_release, dytc);
+		return err;
 	}
 
+	priv->dytc = dytc;
+
 	/* Ensure initial values are correct */
 	dytc_profile_refresh(priv);
 
 	return 0;
-
-pp_reg_failed:
-	mutex_destroy(&priv->dytc->mutex);
-	kfree(priv->dytc);
-	priv->dytc = NULL;
-
-	return err;
-}
-
-static void ideapad_dytc_profile_exit(struct ideapad_private *priv)
-{
-	if (!priv->dytc)
-		return;
-
-	mutex_destroy(&priv->dytc->mutex);
-	kfree(priv->dytc);
-
-	priv->dytc = NULL;
 }
 
 /*
@@ -2975,8 +2973,6 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	ideapad_backlight_exit(priv);
 
 backlight_failed:
-	ideapad_dytc_profile_exit(priv);
-
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
 
@@ -3007,7 +3003,6 @@ static void ideapad_acpi_remove(struct platform_device *pdev)
 				   ideapad_acpi_notify);
 
 	ideapad_backlight_exit(priv);
-	ideapad_dytc_profile_exit(priv);
 
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
-- 
2.98.0

