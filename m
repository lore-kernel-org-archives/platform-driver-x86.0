Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443709;
	b=h4VAvCzooHROBHBMMDUU2xy5wOKLAKTK7RkyUNaMI88gNzuVZvx3vFvAGynh1OkgFxa4
	 T33bVrYVLbSz3thcJ+VT4PZc2iMuAilNfWeeXxEG4/aN4naUZynxB5VrUcgRX2H/SKSQJ
	 LGJ/rDtnwGQIE8wkjf+GczUYjQgIB1nIGnUENA1ILJOEr7ywT5TArFI+7s0XpuQrPn2Zq
	 VjqFh6IHyKHrXBHiOVgorxd8DskeOrwlCHUSuK/qRm2L9ux4Q7JseTOtOqtS/mf8oJpN/
	 wqza516hCAiWTPd3ib/OmnxxgsvNwLpSfoJSFWEK/9jihSsujM6L8DezC8rP5avtl7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443709;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Wt2Au0HZZw4LtTzISw6LmiI8ixR6EaWN3Wcjs0pvqSs=;
	b=qqIRaZJzags2cckGH13yry37ncL1Xyrf6eNJqfZTps2OpvSI+tZ6x03lDUSdwVeSq9xx
	 2nan8Zmo7D+G992AuIidLk9Y6+KlqXzki9GX4+b1oRHRZrx3fafuvC+Q9qRYFSRseZI1k
	 Q1/kSBJWPASOChMBz5JD6D5QHvXUW9vgyTDa+mIubTSwYcUQQJ/eWQv8/mgWKjCIAX5sg
	 yKI0Cmk1a7vUjZy4gej2F4zZ3B8+SiPH+RKQfFoEC7FFrpLzS+DMgrgTOGGJ9ot656yf9
	 U3TqDACiVk/NVylo4Z+Ck6ihs690MqyEukd3OJCgvqtlagb5D5m4y5HV7UQYi8S4RLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="L9G/o5eF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16857606A320;
	Wed, 16 Dec 2026 17:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16857606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=L9G/o5eF
ARC-Seal: i=1; a=rsa-sha256; t=1797443666; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bWmNDUTCK3uFeyg9fKb8aIEerKkYunwljyv4Un0RcumMxu89epd1oVn80qCy6KGRhE3ptYX0BmBVmS727qmbs+5evMD85ZNUIfAtYSNXU9h1ITT5a3O5ERG9QjhYUXCY9MwfJivhhg13bupz2OCe4RPYg0qr6NPjnpSi+w4jShU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443666; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Wt2Au0HZZw4LtTzISw6LmiI8ixR6EaWN3Wcjs0pvqSs=; 
	b=ZI85iCPfgd7s6jHwMB32FU740d6DN8Gm9RI5mn3wEjSgL3TrpkVgcfU3gTmbH4kmSNFqQ9aFERibI/FbGF4TlYolcHpaXFKF+xmLGFOjP+bE4UlaKrdwPscmrKgsbGYtYqbOyeKcaC+U/rmGDbfhc27uV2ZE4+NcH/RqZ0knM/M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=L9G/o5eF+uX9Gxra/OEWInGq4kuuiZ8fU28eE5igK+GD6Fy3tA2FzC18AUOq30CZZTdgSUJwt1+CgcDi5eqnv0EJQvlZBcqrIPlHIPLc14WE688OGuV16WToyLJWwR2Nkvy8d/18WPdLttEcnW6EpfNSysCw1uv8h02jE0gDDqghpQocmWEQG5HxT/L5Xcqxqq41mwVmRFp6vz8a/2HV3dI6UfjNkWxW5DZzWxDXhcuoInnhBlRSllubuy6Dl0yEBgn0dYPG7nV7sCct+AQdqiOx5oDU4yU0ZzP9qEcW7B6PdW6i7ws8WLD+EndK+TIepcPNYKNqLLkcIJd375f0Wg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Wt2Au0HZZw4LtTzISw6LmiI8ixR6EaWN3Wcjs0pvqSs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443665243769.1901118693914;
	Wed, 16 Dec 2026 09:54:25 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 17 Dec 2026 01:53:44 +0800
Subject: [PATCH v2 4/6] platform/x86: ideapad-laptop: Allow choosing
 battery extension properties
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-ideapad-battery-temp-v2-4-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

The battery power supply extension currently always uses the global
ideapad_power_supply_props array and stores a single global extension
pointer, which is extremely inconvenient when adding new conditional
properties.

Replace the static extension definitions with per-feature descriptors
and build a per-battery power_supply_ext at runtime, merging property
lists for enabled features and tracking each registered extension in a
per-battery list.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- New patch.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 153 +++++++++++++++++++++------
 1 file changed, 123 insertions(+), 30 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 9e3366042292..91291b0cf75e 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -12,6 +12,7 @@
 #include <linux/array_size.h>
 #include <linux/backlight.h>
 #include <linux/bitfield.h>
+#include <linux/bitmap.h>
 #include <linux/bitops.h>
 #include <linux/bug.h>
 #include <linux/cleanup.h>
@@ -22,6 +23,7 @@
 #include <linux/device.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
+#include <linux/err.h>
 #include <linux/i8042.h>
 #include <linux/init.h>
 #include <linux/input.h>
@@ -29,6 +31,8 @@
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/leds.h>
+#include <linux/limits.h>
+#include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
@@ -39,6 +43,7 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
 #include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -223,7 +228,7 @@ struct ideapad_private {
 	struct ideapad_dytc_priv *dytc;
 	struct dentry *debug;
 	struct acpi_battery_hook battery_hook;
-	const struct power_supply_ext *battery_ext;
+	struct list_head battery_exts;
 	unsigned long cfg;
 	unsigned long r_touchpad_val;
 	struct {
@@ -264,6 +269,13 @@ struct ideapad_private {
 	} tp_switch;
 };
 
+struct ideapad_battery_ext_data {
+	struct list_head node;
+	struct power_supply *battery;
+	struct power_supply_ext ext;
+	enum power_supply_property properties[];
+};
+
 static bool no_bt_rfkill;
 module_param(no_bt_rfkill, bool, 0444);
 MODULE_PARM_DESC(no_bt_rfkill, "No rfkill for bluetooth.");
@@ -2573,31 +2585,36 @@ static int ideapad_psy_prop_is_writeable(struct power_supply *psy,
 	}
 }
 
-static const enum power_supply_property ideapad_power_supply_props[] = {
-	POWER_SUPPLY_PROP_CHARGE_TYPES,
+enum ideapad_battery_ext_feat {
+	IDEAPAD_BAT_EXT_FEAT_CHARGE,
+	IDEAPAD_BAT_EXT_FEAT_RAPID,
+
+	NR_IDEAPAD_BAT_EXT_FEATURES,
 };
 
-#define DEFINE_IDEAPAD_POWER_SUPPLY_EXTENSION(_name, _charge_types)			\
-	static const struct power_supply_ext _name = {					\
-		.name			= "ideapad_laptop",				\
-		.properties		= ideapad_power_supply_props,			\
-		.num_properties		= ARRAY_SIZE(ideapad_power_supply_props),	\
-		.charge_types		= _charge_types,				\
-		.get_property		= ideapad_psy_ext_get_prop,			\
-		.set_property		= ideapad_psy_ext_set_prop,			\
-		.property_is_writeable	= ideapad_psy_prop_is_writeable,		\
-	}
+struct ideapad_battery_ext_desc {
+	const enum power_supply_property *properties;
+	size_t num_properties;
+	u32 charge_types;
+};
 
-DEFINE_IDEAPAD_POWER_SUPPLY_EXTENSION(ideapad_battery_ext_v1,
-				      (BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
-				       BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE))
-);
+#define __IDEAPAD_BAT_EXT_PROPS(...) \
+	((const enum power_supply_property []){ __VA_ARGS__ })
 
-DEFINE_IDEAPAD_POWER_SUPPLY_EXTENSION(ideapad_battery_ext_v2,
-				      (BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
-				       BIT(POWER_SUPPLY_CHARGE_TYPE_FAST) |
-				       BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE))
-);
+#define IDEAPAD_BAT_EXT_PROPS(...)						\
+	.properties = __IDEAPAD_BAT_EXT_PROPS(__VA_ARGS__),			\
+	.num_properties = ARRAY_SIZE(__IDEAPAD_BAT_EXT_PROPS(__VA_ARGS__))	\
+
+static const struct ideapad_battery_ext_desc ideapad_battery_ext_descs[] = {
+	[IDEAPAD_BAT_EXT_FEAT_CHARGE] = {
+		IDEAPAD_BAT_EXT_PROPS(POWER_SUPPLY_PROP_CHARGE_TYPES),
+		.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+				BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE),
+	},
+	[IDEAPAD_BAT_EXT_FEAT_RAPID] = {
+		.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_FAST),
+	},
+};
 
 static int ideapad_battery_check(struct ideapad_private *priv)
 {
@@ -2646,19 +2663,97 @@ static int ideapad_battery_check(struct ideapad_private *priv)
 static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery_hook *hook)
 {
 	struct ideapad_private *priv = container_of(hook, struct ideapad_private, battery_hook);
+	DECLARE_BITMAP(battery_features, NR_IDEAPAD_BAT_EXT_FEATURES) = {};
+	const enum power_supply_property *static_properties = NULL;
+	const struct ideapad_battery_ext_desc *desc;
+	size_t num_properties = 0;
+	u32 charge_types = 0;
+	int err, i, j, k = 0;
 
-	return power_supply_register_extension(battery, priv->battery_ext,
-					       &priv->platform_device->dev, priv);
+	if (priv->features.conservation_mode) {
+		__set_bit(IDEAPAD_BAT_EXT_FEAT_CHARGE, battery_features);
+		if (priv->features.rapid_charge)
+			__set_bit(IDEAPAD_BAT_EXT_FEAT_RAPID, battery_features);
+	} else {
+		WARN_ON(priv->features.rapid_charge);
+	}
+
+	/* None of our business. */
+	if (bitmap_empty(battery_features, NR_IDEAPAD_BAT_EXT_FEATURES))
+		return 0;
+
+	for_each_set_bit(i, battery_features, NR_IDEAPAD_BAT_EXT_FEATURES) {
+		desc = &ideapad_battery_ext_descs[i];
+		if (WARN_ON(!!desc->properties != !!desc->num_properties))
+			return -EINVAL;
+
+		charge_types |= desc->charge_types;
+
+		if (!desc->properties)
+			continue;
+
+		num_properties += desc->num_properties;
+
+		/* Steal the unique one if there is no need to merge. */
+		static_properties = static_properties ? ERR_PTR(-EAGAIN) : desc->properties;
+	}
+
+	if (WARN_ON(!static_properties || !num_properties))
+		return -EINVAL;
+
+	struct ideapad_battery_ext_data *data __free(kfree) =
+		kzalloc_flex(*data, properties, IS_ERR(static_properties) ? num_properties : 0);
+
+	if (!data)
+		return -ENOMEM;
+
+	if (IS_ERR(static_properties)) {
+		for_each_set_bit(i, battery_features, NR_IDEAPAD_BAT_EXT_FEATURES) {
+			desc = &ideapad_battery_ext_descs[i];
+			for (j = 0; j < desc->num_properties; j++)
+				data->properties[k++] = desc->properties[j];
+		}
+
+		data->ext.properties = data->properties;
+	} else {
+		data->ext.properties = static_properties;
+	}
+
+	data->ext.name = "ideapad_laptop";
+	data->ext.charge_types = charge_types;
+	data->ext.num_properties = num_properties;
+	data->ext.get_property = ideapad_psy_ext_get_prop;
+	data->ext.set_property = ideapad_psy_ext_set_prop;
+	data->ext.property_is_writeable = ideapad_psy_prop_is_writeable;
+
+	data->battery = battery;
+
+	err = power_supply_register_extension(battery, &data->ext,
+					      &priv->platform_device->dev, priv);
+	if (err)
+		return err;
+
+	list_add_tail(&data->node, &priv->battery_exts);
+	retain_and_null_ptr(data);
+	return 0;
 }
 
 static int ideapad_battery_remove(struct power_supply *battery,
 				  struct acpi_battery_hook *hook)
 {
 	struct ideapad_private *priv = container_of(hook, struct ideapad_private, battery_hook);
+	struct ideapad_battery_ext_data *data, *tmp;
 
-	power_supply_unregister_extension(battery, priv->battery_ext);
+	list_for_each_entry_safe(data, tmp, &priv->battery_exts, node) {
+		if (data->battery == battery) {
+			list_del(&data->node);
+			power_supply_unregister_extension(battery, &data->ext);
+			kfree(data);
+			return 0;
+		}
+	}
 
-	return 0;
+	return -ENODEV;
 }
 
 static int ideapad_check_features(struct ideapad_private *priv)
@@ -2686,10 +2781,6 @@ static int ideapad_check_features(struct ideapad_private *priv)
 			/* Continue with no battery hook or conservation_mode attribute. */
 			priv->features.conservation_mode = false;
 			priv->features.rapid_charge = false;
-		} else {
-			priv->battery_ext = priv->features.rapid_charge
-					    ? &ideapad_battery_ext_v2
-					    : &ideapad_battery_ext_v1;
 		}
 	}
 
@@ -2898,6 +2989,8 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	INIT_LIST_HEAD(&priv->battery_exts);
+
 	err = ideapad_check_features(priv);
 	if (err)
 		return err;

-- 
2.55.0

