Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275942;
	b=vgEVZ6JlT4mED5WXEEGrTsHCpIACDraL4fPWYtBh8BDioRm3vC+24MNoLRNStBATI50V
	 VszpHCjv7KCBqHo38nwAvibIhJA1FD2JCZS2DrBJwSID2C1VWfixf6wQW/AobBx/y8bFN
	 BlYXyIK1SBmzQmHdZfL9Vpl3WOuM84202ALK+8OGN2Ras9JM595FPWK7GR5A2G2KFtCBK
	 AhImCX4m4II9IVeIOAC78tP4RKhs277k7FfgZ0rwmL0RuojZoT8g2Z13by1ADs+5ctZD8
	 TD9NLVbTWy8YdCiHIvMY8tyV/bRc8rOuJ3NzVxMj0otmNw43YP4uiDt6CqHU1qsHnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ecZlQENUfVFVWxPXjU4pc+FhUNElVuFIsKFncY0lcP0=;
	b=IBOoeYFmZtQ0lHN3vZ7rotYrUa5m9EOIK4EMnGW1vQs51mpQKsZoQfDX1y7TzhPQlJkL
	 iKmPg0K33o5lZTBihF6VwgCu3yYpD7DUgd4TpBeK3nabOnKQFFt7StIRNqOpVOtDQAsyz
	 rRYkRhpC7PqUaZg0Kn1hngwKCieqAMfgII866R7ya2iN3vAJd/nE3tPIdOdtNlkb9sOcd
	 KNdVXPDTrYEaACx9VOnABkGGTAZjX0JY+dNpWeuJniunc1Nk6lRrFNHOigsjlKC5HXdah
	 3LdhmthRTxef9iXCEuUUD34O4GVU8p4nWWDNQN+qDmGJyV5Rh7eH1i6lHfNgbbBOGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDpNrzfF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81262606A322
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 19:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81262606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDpNrzfF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso2037691f8f.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275940; x=1797880740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecZlQENUfVFVWxPXjU4pc+FhUNElVuFIsKFncY0lcP0=;
        b=tDpNrzfFx2EguSKrRSNDVAJLtJdSkW5ArWYm5Kp8aYH9IlCEaWBu0fB+sYNJLolItS
         RtwrVZHgYYSvM/QDvOMlIDQH58DgyJEKnnsAZ0xWfaVOzgldxCwrym2lFZ4VcvZhGGuU
         xVuI1MdqdUgt933BIkxvAgW+U5CuOPMtdC/ycRsg+yU7tWTrRBuc5yNjKlDijhdasHsZ
         UftSye63pOQB98MIFV429WstZmgSxgaVfKGa97ZndaMrjXCkOUuODfqrU4oEkpCZosVY
         z7vlcK1Nwl9mEO2R0MtXao8CX0mmoLkcyhUd95PjfoESIlJohslKUl/K9Jh+fO0+AdE2
         2CcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275940; x=1797880740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecZlQENUfVFVWxPXjU4pc+FhUNElVuFIsKFncY0lcP0=;
        b=DN1XYhzpicrbll8OwA/CF8zMPurLGXB6c9IIGMiHus/9lQenW9DTYKqg30LUhQvQuD
         zrINjN5IqDMAlMwNGUXGkjvygO2brDB0K49y++62P5s8i9MtdKM1J0KcMv+f5RA8CFHF
         u2mi896ha3VLnmAtxSR1YVaiT4ycB6iHqvpXI1c2cBaOj/Tbz4vIxjQ8MJ/o5a3eebF6
         mLMZCJDbnuZt8A1LnEvg1DhSwZFhQhDzS9f/USLcVAPj4MkTigSl11u9kGCuRfsXXT0X
         OKqPwiMyWrziQWxJb2sLf3s5X3+B1MFE8T3XX+T9lq/bmIdH5YQCvja8UhnHuQOSBRho
         T1qw==
X-Gm-Message-State: APuU4Z/OVoj7V7mLB8r40J1TnBO6bebE5O8HL4Skk0t6xFve5oWNuUpV
	W52us7oZMHRjoOuaRf6aoiFNDuGZux5sjgcedTESvP1DVa3c59ygpR9q
X-Gm-Gg: AZFdTZfRkUSl5evkzSg5KeUwtXF2k6zp2xIrwtwwPw35LD+CuuEOf8m1q4LmxAhF+1o
	1uoScTK7NmBgQxF0RO2GaPBAe1Vl4MowtWvNAMNvymb2atOM0oBCxD2twmm6OQbBD1SbHFiv9yS
	X4slAaZQVkPLtOFZ+fG7UHZ947LoG7np7jYbu7mRQexx0pWvTs+vArvtJMDwdXTrrmZVBbXErzc
	V2usIP9dRdQLmdfyM5g8vGWVmpPm686JpJaHih3gsIQRCCp1W95a27pQu6RkHQlcHZ8+ZYkX93l
	As8vrHT/TfqqmeeSy5ObkWD2QDmnDIgRUwCGLj/wQHOi3iAeSCFAt7LGg1kL1BOK2z1UJbmBoGj
	uvHD7wVJu8gzQH+4gJz4sJFoTGLMnhKXkfpZkW0r1B2TzDKUYvy3cxVrCueaw56JiuoPvcUG83A
	Ga/R9r/rFrM9Oy5TyxUmQbOgsUDKl6pU6ZFFMIiyJ2Hxy82DJnXeE0YFd1g1kuLfE2j14fQKyfc
	BEw9X1q7ka1xFjIavwz7RO8Qkt4pbEFa+5tytmaVZP+exVSAvSKPWg+Tv61YXNyvqPrtRZNLm8S
	+N/LLkNkvV/3/Ct4XeywB66ocJmZEAd/9BqyJu8SE1uet9EqJ+z++5bMuqHex8hO
X-Received: by 2002:a05:600c:8b35:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bd83e3300fmr61340845e9.18.1797275939710;
        Mon, 14 Dec 2026 11:18:59 -0800 (PST)
Received: from 192.168.1.8 ([109.245.171.206])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm180177035e9.4.2026.12.14.11.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:59 -0800 (PST)
From: Ivan Sharavuev <shriwand@gmail.com>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ivan Sharavuev <shriwand@gmail.com>
Subject: [RFC PATCH v1 1/1] platform/x86: nvidia-wmi-ec-backlight: Add Intel OpRegion CBL1 quirk for HP OMEN MAX 16
Date: Mon, 14 Dec 2026 20:16:30 +0100
Message-ID: <20261214191639.58031-2-shriwand@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191639.58031-1-shriwand@gmail.com>
References: <20261214191639.58031-1-shriwand@gmail.com>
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

On the HP OMEN MAX 16 (board 8D41, e.g. 16-ah0097nr with Intel Core Ultra 9
275HX and NVIDIA RTX 5080), firmware brightness control fails in Hybrid
(MSHybrid) graphics mode.

While the WMI EC interface (603E9613-EF25-4338-A3D0-C46177516DB7) is
present and returns SOURCE == EC (2) and MAX == 100, calling the WMI SET
method (id=1, mode=1) does not update the physical panel brightness.

AML inspection of the ACPI method (LEDB) reveals that the firmware ignores
the brightness argument passed via WMI and instead reads the target duty
cycle from the Intel OpRegion Mailbox 2 field CBL1 (offset 0x208) before
passing it down to the Embedded Controller (ECPW). Because the native GPU
backlight interfaces (intel_backlight and nvidia_0) are inactive in this
hybrid topology, CBL1 is never populated, and backlight stays frozen.

Add a targeted DMI quirk for HP board 8D41:
  - Locate Intel iGPU at 00:02.0 and map Intel OpRegion via ASLS register.
  - Prior to invoking WMI SET, update the duty cycle in CBL1.
  - Read brightness directly from CBL1 to report actual hardware state.
  - Implement dev_pm_ops (.resume) to restore brightness across s2idle.
  - Handle backlight blanking (level 0 shuts down backlight cleanly).

In Discrete (dGPU-only) and UMA (iGPU-only) modes, this quirk remains
inactive as the firmware does not select the WMI EC backlight path.

Signed-off-by: Ivan Sharavuev <shriwand@gmail.com>
---
 .../platform/x86/nvidia-wmi-ec-backlight.c    | 161 ++++++++++++++++--
 1 file changed, 143 insertions(+), 18 deletions(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index 674839657..9e1a812f0 100644
--- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
+++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
@@ -5,17 +5,42 @@
 
 #include <linux/acpi.h>
 #include <linux/backlight.h>
+#include <linux/dmi.h>
+#include <linux/io.h>
 #include <linux/limits.h>
 #include <linux/module.h>
+#include <linux/pci.h>
 #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
+#include <linux/pm.h>
 #include <linux/types.h>
 #include <linux/wmi.h>
 #include <acpi/video.h>
 
+#define OPREGION_SIZE		0x1000
+#define OPREGION_CBL1		0x208
+#define OPREGION_VALID		BIT(31)
+
 static bool force;
 module_param(force, bool, 0444);
 MODULE_PARM_DESC(force, "Force loading (disable acpi_backlight=xxx checks");
 
+struct nvidia_wmi_ec_backlight_priv {
+	struct wmi_device *wdev;
+	u32 __iomem *cbl1;
+	int last_level;
+};
+
+static const struct dmi_system_id opregion_cbl1_quirk_table[] = {
+	{
+		.ident = "HP OMEN MAX 16 (8D41)",
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8D41"),
+		},
+	},
+	{ }
+};
+
 /**
  * wmi_brightness_notify() - helper function for calling WMI-wrapped ACPI method
  * @w:    Pointer to the struct wmi_device identified by %WMI_BRIGHTNESS_GUID
@@ -64,27 +89,99 @@ static int wmi_brightness_notify(struct wmi_device *w, enum wmi_brightness_metho
 	return 0;
 }
 
+static void opregion_unmap_action(void *data)
+{
+	memunmap(data);
+}
+
+static int opregion_cbl1_init(struct nvidia_wmi_ec_backlight_priv *priv)
+{
+	struct pci_dev *pdev;
+	u32 asls, cbl1;
+	void *base;
+	int ret;
+
+	pdev = pci_get_domain_bus_and_slot(0, 0, PCI_DEVFN(2, 0));
+	if (!pdev)
+		return -ENODEV;
+
+	if (pdev->vendor != PCI_VENDOR_ID_INTEL) {
+		pci_dev_put(pdev);
+		return -ENODEV;
+	}
+
+	ret = pci_read_config_dword(pdev, 0xfc, &asls);
+	pci_dev_put(pdev);
+	if (ret != PCIBIOS_SUCCESSFUL || !asls || asls == ~0U)
+		return -EINVAL;
+
+	base = memremap(asls, OPREGION_SIZE, MEMREMAP_WB);
+	if (!base)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(&priv->wdev->dev, opregion_unmap_action, base);
+	if (ret)
+		return ret;
+
+	if (memcmp(base, "IntelGraphicsMem", 16))
+		return -EINVAL;
+
+	priv->cbl1 = (u32 __iomem *)(base + OPREGION_CBL1);
+	cbl1 = readl(priv->cbl1);
+	if (!(cbl1 & OPREGION_VALID))
+		return -EINVAL;
+
+	priv->last_level = cbl1 & 0xffU;
+	return 0;
+}
+
+static int update_brightness(struct nvidia_wmi_ec_backlight_priv *priv, int level)
+{
+	int ret;
+
+	if (priv->cbl1) {
+		u32 val = (readl(priv->cbl1) & ~0xffU) | (level & 0xffU);
+
+		writel(val, priv->cbl1);
+	}
+
+	ret = wmi_brightness_notify(priv->wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
+				    WMI_BRIGHTNESS_MODE_SET, &level);
+	if (!ret)
+		priv->last_level = level;
+
+	return ret;
+}
+
 static int nvidia_wmi_ec_backlight_update_status(struct backlight_device *bd)
 {
-	struct wmi_device *wdev = bl_get_data(bd);
+	struct nvidia_wmi_ec_backlight_priv *priv = bl_get_data(bd);
+	int level = backlight_is_blank(bd) ? 0 : bd->props.brightness;
 
-	return wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                             WMI_BRIGHTNESS_MODE_SET,
-			             &bd->props.brightness);
+	return update_brightness(priv, level);
 }
 
-static int read_brightness(struct wmi_device *wdev, int max_brightness)
+static int read_brightness(struct nvidia_wmi_ec_backlight_priv *priv, int max_brightness)
 {
 	int level;
 	int ret;
 
-	ret = wmi_brightness_notify(wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
-	                            WMI_BRIGHTNESS_MODE_GET, &level);
+	if (priv->cbl1) {
+		u32 val = readl(priv->cbl1);
+
+		if (!(val & OPREGION_VALID))
+			return -ERANGE;
+		return val & 0xffU;
+	}
+
+	ret = wmi_brightness_notify(priv->wdev, WMI_BRIGHTNESS_METHOD_LEVEL,
+				    WMI_BRIGHTNESS_MODE_GET, &level);
 	if (ret)
 		return ret;
 
 	if (level > max_brightness) {
-		dev_warn_once(&wdev->dev, "Clamping brightness %d to %d\n", level, max_brightness);
+		dev_warn_once(&priv->wdev->dev, "Clamping brightness %d to %d\n",
+			      level, max_brightness);
 		return max_brightness;
 	}
 
@@ -93,9 +190,9 @@ static int read_brightness(struct wmi_device *wdev, int max_brightness)
 
 static int nvidia_wmi_ec_backlight_get_brightness(struct backlight_device *bd)
 {
-	struct wmi_device *wdev = bl_get_data(bd);
+	struct nvidia_wmi_ec_backlight_priv *priv = bl_get_data(bd);
 
-	return read_brightness(wdev, bd->props.max_brightness);
+	return read_brightness(priv, bd->props.max_brightness);
 }
 
 static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
@@ -103,16 +200,37 @@ static const struct backlight_ops nvidia_wmi_ec_backlight_ops = {
 	.get_brightness = nvidia_wmi_ec_backlight_get_brightness,
 };
 
+static int nvidia_wmi_ec_backlight_resume(struct device *dev)
+{
+	struct nvidia_wmi_ec_backlight_priv *priv = dev_get_drvdata(dev);
+
+	if (!priv->cbl1)
+		return 0;
+
+	return update_brightness(priv, priv->last_level);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(nvidia_wmi_ec_backlight_pm_ops, NULL,
+				nvidia_wmi_ec_backlight_resume);
+
 static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ctx)
 {
+	struct nvidia_wmi_ec_backlight_priv *priv;
 	struct backlight_properties props = {};
 	struct backlight_device *bdev;
-	int brightness, ret;
+	int ret;
 
 	/* drivers/acpi/video_detect.c also checks that SOURCE == EC */
 	if (!force && acpi_video_get_backlight_type() != acpi_backlight_nvidia_wmi_ec)
 		return -ENODEV;
 
+	priv = devm_kzalloc(&wdev->dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->wdev = wdev;
+	dev_set_drvdata(&wdev->dev, priv);
+
 	/*
 	 * Identify this backlight device as a firmware device so that it can
 	 * be prioritized over any exposed GPU-driven raw device(s).
@@ -125,15 +243,21 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 	if (ret)
 		return ret;
 
-	brightness = read_brightness(wdev, props.max_brightness);
-	if (brightness < 0)
-		return brightness;
-
-	props.brightness = brightness;
+	if (dmi_check_system(opregion_cbl1_quirk_table)) {
+		ret = opregion_cbl1_init(priv);
+		if (ret)
+			return ret;
+		props.brightness = priv->last_level;
+	} else {
+		ret = read_brightness(priv, props.max_brightness);
+		if (ret < 0)
+			return ret;
+		props.brightness = ret;
+	}
 
 	bdev = devm_backlight_device_register(&wdev->dev,
-	                                      "nvidia_wmi_ec_backlight",
-					      &wdev->dev, wdev,
+					      "nvidia_wmi_ec_backlight",
+					      &wdev->dev, priv,
 					      &nvidia_wmi_ec_backlight_ops,
 					      &props);
 	return PTR_ERR_OR_ZERO(bdev);
@@ -148,6 +272,7 @@ MODULE_DEVICE_TABLE(wmi, nvidia_wmi_ec_backlight_id_table);
 static struct wmi_driver nvidia_wmi_ec_backlight_driver = {
 	.driver = {
 		.name = "nvidia-wmi-ec-backlight",
+		.pm = pm_sleep_ptr(&nvidia_wmi_ec_backlight_pm_ops),
 	},
 	.probe = nvidia_wmi_ec_backlight_probe,
 	.id_table = nvidia_wmi_ec_backlight_id_table,
-- 
2.56.1

