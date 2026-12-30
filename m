Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640869;
	b=d3HPoOkwXneNmZrPD4InQgVNwqZKfNGQY4riB9cgaP0EoSwyfaatfwyaJvXaogGUCFX9
	 FEYCxW3DJUckcZYsdg8To/1DYKNXuOiBjbcAEAIBWuAIT0PmQVxMM8crXZMmvgJ5Sp+BZ
	 4kfsXqAHnQwby3sxDd9soNp/8t/5v2xvvA9mi+FxiYzpPjPjsZqRna27uT5hXN3HE7Sx3
	 6EHyr4vAZORmq4GUy5gOkaeU2WIlrgooyt4d1D2pI86d/OcO/MapkhmY1IXChBRRuzxiw
	 kd/86zamNI0ovTsPp45XiOPJ95bIPs9o6t/ne1FTk0YLg3VaQeKG0dY9cyjHnoHqJ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640869;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=mcyeIHQKKW0XRvBbb+Zowh7O9lKnGld2INKlyGySOrQ=;
	b=PY9g+2bG3047Pw4Lz/RsFukAZnbekISDcWzf2vhSyv6acOglNlrOdwt9UemCbZQRqv90
	 bTWeXanC69x5YQMV/8InLX1prsQI0pPnFGoJJXXeQoRjvztc/xW4GSx9ISqS9EQ3t42Ca
	 jc/fhoVASbQaHt6aBLdR86DAxDp9md2Bz9q+lAQ1MsdwzsXA3u+cDCcjzi2D7gBvuOHCd
	 CRSpicBShOzjPDBa7Ry5/dS9Ssu8Gsk1kuFOFu+gyV+3t/avUgWvOUKmJ5rEIIgLH1jcw
	 PUx+OkbiJGuffPCa3g9Gj2qcFPtmp1we9anfkVxGW2CdfSXf2cNbPW/xHhQpVlqgl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CD6606A31F;
	Wed, 30 Dec 2026 14:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpgz9t1798640804tc31ac6ef
X-QQ-Originating-IP: GYQTK/Xx7E13hhflR0bx8Ui14sXxVzFJ/2P5CjjIiDw=
Received: from yoga14s ( [113.246.117.9])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 22:26:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10547750851877755690
From: Luo Qiu <luoqiu@kylinsec.com.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ike Panhc <ikepanhc@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] platform/x86: ideapad-laptop: Fix DYTC profile use-after-free
Date: Wed, 30 Dec 2026 22:26:22 +0800
Message-ID: <EFE29470181B5E10+20261230142622.2566-1-luoqiu@kylinsec.com.cn>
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
Feedback-ID: zesmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MCgjijbiu62ThJkUqYiYWTxLVwYvp+mGIquxVs5kseidPPIWLqROlD1w
	zwwAPORCc3COyX6reWEtOEoduz92xtu5yktL0EpSLfH7NNTckYu3o+M+0/PKkOyL/1HU5I3
	lTRl/X+XEKNldwKYD+9DsgQLDw5XpC9pV+oU1c6Zumtlbl9nk9DAyvDxWy+BnOyf1WXpSd9
	2RQBcu3YpKxwCzoshZkEVGS/jnokA6AXCN9HF3Z/Opl5yAAKIbHx2qqe+hbUxV27K7IoLcE
	mIgzfb6R8Av1vAeEhJJw+pg7Qb1UYJ3KwrZWFX7wXZ4CrSkX7dL9fU67aIvNF1fSBZkhuMk
	H/b8M7iXdeTRpm+1q0xKMH5xVT5M2om698gl8Vx+TWdcNaKi7R4wlf8H4LkYIuEsUbdsVAw
	y1c9+vZqKd0FVNSPE+Mhoc5fE97yYEl1NWTAc3AC8D3xPVye+sVhl3eYwBNmJlcp4TRq6e9
	ZKBhdNcU6I8muaIOmxCdQh9TMDM6NUTpPKp8pOxPxtuB4P/E1LvfLjjKJkU5rrWGYp7Xmse
	ea/oCLQZlhlg4kTwQapUXN3DKCIvVgY5W9SHG5pr1loi5WJSyNjyKxffnpfuM9ym6iXcwi3
	RuJlvyMAg94xJOxbQEoQlHLMQZW5cPHggWaLjeckXBwNY9ECa9nt0t/dnIo5M+IuzcDOGSE
	msGkCJ0emxG/hzIATLPUO+0I7rDVYijBgkgoVMzMP7Td9TTULvdfev8+NcH+fRHQRWj+5it
	7MKDCW5ygk3lE9QpM2sAExRGTT0LoSOHXuwiAEifBrTa8bSRxOeeHoBDE+EnFH8oTNrnD+1
	XqrgVtek35pxC/pgM8tSf7evQunEezfKEpLfhJFmn+QVLFZWwAlE//Kc/cIGZFHUS9yTRCW
	Sb5wV2niyf5Kyb6WWQylEeHlyyPHHpLdRSoAJuGBiz6ByenWbbRnbWngPpxqDPpMXx85HfL
	v6I1xNyIA5A69w5Cq95b4JVGNXh8tKWMF7qVv9Ul1erz7FDpiYJ+ZM7/+Ccchc1WWAihstL
	PciS1Kx90Tan1ncu/cvnaIhYbMZSp3/rKMpM4c+/1b39gkV5Sf2I29Pl0zeRYX6IFTjZbz+
	U/L0AYJIx/WIHsHoBfRNuaItfq9uwfEbQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

Move the DYTC allocation and mutex lifetime under devres to match the
platform profile lifetime. The allocation, mutex, and platform profile are
then registered in that order, so reverse-order devres cleanup unregisters
the profile before destroying the mutex and freeing the DYTC allocation.

The caller continues probing when DYTC setup fails. Use a devres group and
scope-based cleanup to release partially initialized resources on failure.
On success, remove the group marker so the resources stay under devres
until driver detach or probe cleanup.

Fixes: 0d882fae334b ("platform/x86: ideapad-laptop: Use devm_platform_profile_register()")
Cc: stable@vger.kernel.org
Suggested-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Link: https://lore.kernel.org/4130b5c2-34e8-8a3f-562a-a39f64a314b7@linux.intel.com/
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
Signed-off-by: Luo Qiu <luoqiu@kylinsec.com.cn>
---
Changes in v4:
- Replace the goto-based devres group rollback with a DEFINE_FREE() and
  __free() cleanup helper, as suggested by Rong Zhang.
- Release the devres group automatically on error and remove it with
  no_free_ptr() after successful initialization.
- Update the commit message to describe the final resource lifetime and
  cleanup behavior, and add Rong Zhang as a co-developer.

v3: https://lore.kernel.org/F06BA9926C942537+20261228023508.182979-1-luoqiu@kylinsec.com.cn/
v2: https://lore.kernel.org/DA72EC727754554D+20261225162842.4041-1-luoqiu@kylinsec.com.cn/
v1: https://lore.kernel.org/E3DE35B39E153ADC+20261122133456.48054-1-luoqiu@kylinsec.com.cn/

Tested on hardware:
- Lenovo Yoga 14s ACH 2021

 drivers/platform/x86/lenovo/ideapad-laptop.c | 55 ++++++++------------
 1 file changed, 23 insertions(+), 32 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 692408886933..cd6625a4aed9 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1143,8 +1143,13 @@ static const struct platform_profile_ops dytc_profile_ops = {
 	.profile_set = dytc_profile_set,
 };
 
+DEFINE_FREE(ideapad_release_dr_group, struct ideapad_private *,
+	    if (_T) devres_release_group(&_T->platform_device->dev, _T))
+
 static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 {
+	struct device *dev = &priv->platform_device->dev;
+	struct ideapad_dytc_priv *dytc;
 	int err, dytc_version;
 	unsigned long output;
 
@@ -1176,45 +1181,34 @@ static int ideapad_dytc_profile_init(struct ideapad_private *priv)
 		return -ENODEV;
 	}
 
-	priv->dytc = kzalloc_obj(*priv->dytc);
-	if (!priv->dytc)
+	void *devres_group __free(ideapad_release_dr_group) =
+		devres_open_group(dev, priv, GFP_KERNEL);
+	if (!devres_group)
 		return -ENOMEM;
 
-	mutex_init(&priv->dytc->mutex);
+	dytc = devm_kzalloc_obj(dev, *dytc);
+	if (!dytc)
+		return -ENOMEM;
 
-	priv->dytc->priv = priv;
+	err = devm_mutex_init(dev, &dytc->mutex);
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
-	}
+	dytc->ppdev = devm_platform_profile_register(dev, "ideapad-laptop",
+						     dytc, &dytc_profile_ops);
+	if (IS_ERR(dytc->ppdev))
+		return PTR_ERR(dytc->ppdev);
+
+	devres_remove_group(dev, no_free_ptr(devres_group));
+	priv->dytc = dytc;
 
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
@@ -2491,8 +2485,6 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	ideapad_backlight_exit(priv);
 
 backlight_failed:
-	ideapad_dytc_profile_exit(priv);
-
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
 
@@ -2520,7 +2512,6 @@ static void ideapad_acpi_remove(struct platform_device *pdev)
 				   ideapad_acpi_notify);
 
 	ideapad_backlight_exit(priv);
-	ideapad_dytc_profile_exit(priv);
 
 	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
 		ideapad_unregister_rfkill(priv, i);
-- 
2.98.0

