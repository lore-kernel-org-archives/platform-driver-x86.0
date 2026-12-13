Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184231;
	b=g5RyBlW+/wr44ET8cKh3d+ejrCalBabj701J/CEhqXV6crdYrQ6uHaWQzmgsxf/CPjFO
	 FKxBx4TX6innkOHvxffCdZUzzkwXLNR752b353BVhWlUD84aScJw1YGdc+QlHZdnNokyO
	 yJCcAwG86bfWLZqFUP88LWz1XFBMqbWp2B2d3Bpfp2WVNCMCLLiqC/BjbD3NLk/fpfwtP
	 5La84VSLBOPSgqAfNjGJnfr2/cEFPZ/504J1pLuWfCXWfP01EyQ6m0pWRvOpRT5RyrJkk
	 Gjt7HKHfRL53Xv3bxcRm1M8wf6tYsbMkYioVQnaX73kVwwHloa6v9X/slcUMCiBipqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184231;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mFcS5VYMApN9BkDQyhcV35pAzCJ8Vw9mvpgaMY47puo=;
	b=iJNNbxERXRlT5PkIMbpJ9xoPO6qi/nm0QNiqiHeKDlmeBSZ0ePE45qQ0gVxXE7DHnCS9
	 CpDeJegi3dSqzKfA0+bz3JnCxaWTlPqgQiBb6235w0NyOgQ7YabQwhRwawbeMG/4e16Ct
	 5Sz1r1KgaWo5wSMJTMbByuFyyXJprKnyrxq+PKzUNeRHArjUw9AddfITp9pS8VXKYQXak
	 pCNJ8mcNlaVLtl9dFoCCzCTtIMHGQhNJJJKHw/o2GIBYi+vXzZcd295jz6tUpRVC1Tsag
	 FJ1uCc0aWMhF5L+BPCxqkNewQ2+Hjss3u9//2+fG4a+CAptFqVgSKEcAYnrFoekE93g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM48np8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F068606A338;
	Sun, 13 Dec 2026 17:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM48np8i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184231;
	b=SilR+DhjuC20J76Kl4nJZvrRexudJubrtBAs3uDdGsRgyOz0qpbWOGZ72s9BkU32dVkV
	 nMLMEcsJe7yoHkqnInCekGHHzNBEsz+rHjXpqf05v9Xqu3oQJ3162kKJHoFqD1wCxuN9g
	 L297oMaVv1C3z2pgVlJIJrgbjH+Y5Q03lkm/zBs/pm95zVbP/bPM3NIxZLCvEDR9HhLzc
	 ydrbALPXoQbV7p4UufOis8Cwh7Nw5029JUWjb8tTFxMro5bVICeL7BQ2a4d6XfiDTS6me
	 FKftyhOUEQ2v3bW9Xq4Jw8aLcus/aRpbaYxjEBYIcFYjq9E0/gkgBWxorqxhm35GqDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184231;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mFcS5VYMApN9BkDQyhcV35pAzCJ8Vw9mvpgaMY47puo=;
	b=H1iHRrfXbrOEQHecPjX8P3hTgFGiDpjYYBvCi2HdawfFsrCrsi/xk0JAHfsAbaExKssh
	 Q4SojosDPyQKfM3h47TB9zCkGCmRnLvN5Y/yDyK9Iy12uLl0Qs7NK1L73aMffPRvA6cE2
	 mFfbbQHJsLDWMdNuIminp0AueP1msAJ1/y539+e3HgU3Lqo1vboyKrsfkD/VjabRK/t1H
	 rJJxJIGWdEOaMviE9U7G1ZhGyldAVZyto0EpQswGu93SzvYIik7anUi4Ik4dM01imF1dD
	 zi65ispiwmSJW0NL3AXmvfqbOp+VZLoj0vq/LWsLXj+B2AFPyLVdYigdW47FcRHB+6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 057F31F01562;
	Sun, 13 Dec 2026 17:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184231;
	bh=mFcS5VYMApN9BkDQyhcV35pAzCJ8Vw9mvpgaMY47puo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iM48np8in5wxUZXH/KDH6FqVCZoUoJEqxOnYTvvQledNw8s26IecDOHs1Ayzw1L3A
	 fgvYAEfCCHrCcCZuJpaK1vNaIhZMhLCS/y+hJCL/10zNOYz8h7HHEQWUKhndVXTct2
	 M3SIKInecBOuz0rxuP5bIkCKINWXaS7lY0CbG39dg9BJnu9u2l5QHIW5FeC6yUr34X
	 C/lJL1KiR70WtEidrQKFiGgXbv8RNU6R5OzmS61gzkjHf2Gqe1IDatKcPHmaY6epH7
	 Zi76RoNOtRaAp3BXty6nqwzqhHZ1aKAS76g1i2wg4q9KRmggXSRToFCo00gORb4YTQ
	 rGH6MN7EpcDDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 840C753611;
	Sun, 13 Dec 2026 17:50:29 +0000 (UTC)
From: Sourajyoti Basak via B4 Relay <devnull+wiz28.protonmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:20:24 +0530
Subject: [PATCH 1/2] platform/x86: ideapad-laptop: Add battery temperature
 reporting
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-ideapad-battery-temp-v1-1-af629d1e50ba@protonmail.com>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
In-Reply-To: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sourajyoti Basak <wiz28@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8076;
 i=wiz28@protonmail.com; h=from:subject:message-id;
 bh=bbmEpbUYkcelEAlDZM59N/rFv3+sqli5LN9uLhe9smc=;
 b=owEBbQKS/ZANAwAKAVFIHiywO/RaAcsmYgBrHtrkGP0jdY0cC3QezAoLGegWxZJYKKsqEfA0C
 14SDSMVX36JAjMEAAEKAB0WIQQgHAwNVCJBw6uKChlRSB4ssDv0WgUCax7a5AAKCRBRSB4ssDv0
 WsZsD/9bCDQqV9UkPYCl8MLC832Kdxut5lKKM5lhTPzf716P1MO2U+0KYhW1tKKkxTbiGeAI8w6
 E2sPyn9CJbJq92NpcyTVld4tmM/moB+Wr7wg5ZnjbhQR0/KWdz2/6NPfCO3c7lak7S8eE1lerrv
 yGLC1wT8S+BO34Ys58wtkd+9SDdWRiNIY1rjUwPJkNazmx326OXW9lGzIpc59ZPU+qX/7pSjVZQ
 jHaSOjkAFX40Qn1n4PVt4sJ12oyHO+fXDxSC+RY4I8VNTINjdiTQ3/oflDT9cO62uy4MwRtP5Qd
 +zljWso4U5LHnZWsXYLHz++I3kc1s52dlA9FUHgiv7tYGjItIQt0yvUotpi1bXs6WyHsmdaQODZ
 pnU+O/UC/5Q9Usbpzv8l5POC7UMHukteIAZ0hGxMM8hV9vx7E+9Hh5vie+YJuSDxXWM+S0Z8BzL
 LKc3x5Uhssd5/SxoO8HVJ73JGoDwtz2PN7tCffOpQtyHXx4E2VLOjTh1SsA9/NzlNIs82ZGPmRg
 G/pdBr1spzL1+yoXMKeB1Wjh+PYM0W/mNePTRvESaYgCClednRysh/6pOE/Humz5vNtUZ/C8nL7
 bUOO0JQLgazsQ5CBlC5s4w3Xu5XtbpgToerp4txGbZOVfEOlARozJZkye3APFKgoeFeP0imQy8B
 CG+sEpHsEwjorNg==
X-Developer-Key: i=wiz28@protonmail.com; a=openpgp;
 fpr=201C0C0D542241C3AB8A0A1951481E2CB03BF45A
X-Endpoint-Received: by B4 Relay for wiz28@protonmail.com/default with
 auth_id=1862
X-Original-From: Sourajyoti Basak <wiz28@protonmail.com>
Reply-To: wiz28@protonmail.com
Content-Transfer-Encoding: 7bit

From: Sourajyoti Basak <wiz28@protonmail.com>

Some IdeaPad firmware provides the battery temperature through the
Lenovo-specific GSBI ACPI method. The ACPI battery driver only uses the
standard ACPI battery methods which do not report it so Linux cannot
show the temperature on these machines.

Read the temperature from GSBI and expose it as the "temp" property of
the battery, using a power supply extension. The firmware reports tenths
of a kelvin with an offset of 273, so convert that to tenths of a degree
Celsius.

Use a separate, read-only extension instead of adding the property to the
existing charge_types extensions. It depends only on GSBI, while those
depend on the GBMD and SBMC methods.

On the tested firmware, GSBI(0) returns the data of the first battery.
Only extend BAT0, as I could not test a machine with a second battery.

Tested on a Lenovo IdeaPad 3 15ALC6 (82KU) running the pdx86 for-next
branch with this series applied:
/sys/class/power_supply/BAT0/temp reported plausible values (25 degrees
Celsius), charge_types was still available, and the module could be
removed and loaded again without warnings.

An AI assistant (Claude) helped write and review this code. I reviewed
it and tested it on the hardware.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 145 +++++++++++++++++++++++++--
 1 file changed, 134 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index b225dfee1..99e74fded 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -28,6 +28,7 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/leds.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
@@ -38,9 +39,11 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
 #include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 #include <linux/wmi.h>
 #include "ideapad-laptop.h"
 
@@ -51,6 +54,9 @@
 
 #define IDEAPAD_RFKILL_DEV_NUM	3
 
+/* Offset of the temperature word in the GSBI buffer */
+#define IDEAPAD_GSBI_TEMP_OFFSET 0x0e
+
 enum {
 	CFG_CAP_BT_BIT       = 16,
 	CFG_CAP_3G_BIT       = 17,
@@ -234,6 +240,7 @@ struct ideapad_private {
 		bool ctrl_ps2_aux_port    : 1;
 		bool usb_charging         : 1;
 		bool ymc_ec_trigger       : 1;
+		bool gsbi                 : 1;
 	} features;
 	struct {
 		int initialized; /*  0: initializion pending/ongoing/failed
@@ -385,6 +392,51 @@ static int eval_int_with_arg(acpi_handle handle, const char *name, unsigned long
 	return 0;
 }
 
+static int eval_gsbi_word(acpi_handle handle, unsigned int offset, u16 *word)
+{
+	struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
+	struct acpi_object_list params;
+	union acpi_object in_obj;
+	union acpi_object *out_obj;
+	acpi_status status;
+	int ret = 0;
+	u16 raw;
+
+	params.count = 1;
+	params.pointer = &in_obj;
+	in_obj.type = ACPI_TYPE_INTEGER;
+	in_obj.integer.value = 0;
+
+	status = acpi_evaluate_object_exclusive(handle, "GSBI", &params,
+						&buffer);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	out_obj = buffer.pointer;
+	if (!out_obj) {
+		ret = -ENODATA;
+		goto out_free;
+	}
+
+	if (out_obj->type != ACPI_TYPE_BUFFER ||
+	    out_obj->buffer.length < offset + sizeof(u16)) {
+		ret = -EPROTO;
+		goto out_free;
+	}
+
+	raw = get_unaligned_le16(out_obj->buffer.pointer + offset);
+	if (raw == U16_MAX) {
+		ret = -ENODATA;
+		goto out_free;
+	}
+
+	*word = raw;
+
+out_free:
+	kfree(out_obj);
+	return ret;
+}
+
 static int exec_simple_method(acpi_handle handle, const char *name, unsigned long arg)
 {
 	acpi_status status = acpi_execute_simple_method_exclusive(handle, (char *)name, arg);
@@ -2606,12 +2658,71 @@ static int ideapad_battery_check(struct ideapad_private *priv)
 	return 0;
 }
 
+static const enum power_supply_property ideapad_power_supply_gsbi_props[] = {
+	POWER_SUPPLY_PROP_TEMP,
+};
+
+static int ideapad_gsbi_get_property(struct power_supply *psy,
+				     const struct power_supply_ext *ext,
+				     void *ext_data,
+				     enum power_supply_property psp,
+				     union power_supply_propval *val)
+{
+	struct ideapad_private *priv = ext_data;
+	u16 word;
+	int err;
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_TEMP:
+		err = eval_gsbi_word(priv->adev->handle,
+				     IDEAPAD_GSBI_TEMP_OFFSET, &word);
+		if (err)
+			return err;
+
+		/* Deci-kelvin with a 273 offset to deci-degrees Celsius */
+		val->intval = word - 2730;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct power_supply_ext ideapad_battery_ext_gsbi = {
+	.name = "ideapad_laptop_gsbi",
+	.properties = ideapad_power_supply_gsbi_props,
+	.num_properties = ARRAY_SIZE(ideapad_power_supply_gsbi_props),
+	.get_property = ideapad_gsbi_get_property,
+};
+
 static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery_hook *hook)
 {
 	struct ideapad_private *priv = container_of(hook, struct ideapad_private, battery_hook);
+	int err;
+
+	if (priv->battery_ext) {
+		err = power_supply_register_extension(battery,
+						      priv->battery_ext,
+						      &priv->platform_device->dev,
+						      priv);
+		if (err)
+			return err;
+	}
 
-	return power_supply_register_extension(battery, priv->battery_ext,
-					       &priv->platform_device->dev, priv);
+	/* On the tested firmware, GSBI(0) reports the first battery */
+	if (priv->features.gsbi && !strcmp(battery->desc->name, "BAT0")) {
+		err = power_supply_register_extension(battery,
+						      &ideapad_battery_ext_gsbi,
+						      &priv->platform_device->dev,
+						      priv);
+		if (err) {
+			if (priv->battery_ext)
+				power_supply_unregister_extension(battery,
+								  priv->battery_ext);
+			return err;
+		}
+	}
+
+	return 0;
 }
 
 static int ideapad_battery_remove(struct power_supply *battery,
@@ -2619,7 +2730,12 @@ static int ideapad_battery_remove(struct power_supply *battery,
 {
 	struct ideapad_private *priv = container_of(hook, struct ideapad_private, battery_hook);
 
-	power_supply_unregister_extension(battery, priv->battery_ext);
+	if (priv->features.gsbi && !strcmp(battery->desc->name, "BAT0"))
+		power_supply_unregister_extension(battery,
+						  &ideapad_battery_ext_gsbi);
+
+	if (priv->battery_ext)
+		power_supply_unregister_extension(battery, priv->battery_ext);
 
 	return 0;
 }
@@ -2628,6 +2744,7 @@ static int ideapad_check_features(struct ideapad_private *priv)
 {
 	acpi_handle handle = priv->adev->handle;
 	unsigned long val;
+	u16 gsbi_word;
 	int err;
 
 	priv->features.set_fn_lock_led =
@@ -2653,16 +2770,22 @@ static int ideapad_check_features(struct ideapad_private *priv)
 			priv->battery_ext = priv->features.rapid_charge
 					    ? &ideapad_battery_ext_v2
 					    : &ideapad_battery_ext_v1;
+		}
+	}
 
-			priv->battery_hook.add_battery = ideapad_battery_add;
-			priv->battery_hook.remove_battery = ideapad_battery_remove;
-			priv->battery_hook.name = "Ideapad Battery Extension";
+	if (acpi_has_method(handle, "GSBI") &&
+	    !eval_gsbi_word(handle, IDEAPAD_GSBI_TEMP_OFFSET, &gsbi_word))
+		priv->features.gsbi = true;
 
-			err = devm_battery_hook_register(&priv->platform_device->dev,
-							 &priv->battery_hook);
-			if (err)
-				return err;
-		}
+	if (priv->battery_ext || priv->features.gsbi) {
+		priv->battery_hook.add_battery = ideapad_battery_add;
+		priv->battery_hook.remove_battery = ideapad_battery_remove;
+		priv->battery_hook.name = "Ideapad Battery Extension";
+
+		err = devm_battery_hook_register(&priv->platform_device->dev,
+						 &priv->battery_hook);
+		if (err)
+			return err;
 	}
 
 	if (acpi_has_method(handle, "DYTC"))

-- 
2.56.1


