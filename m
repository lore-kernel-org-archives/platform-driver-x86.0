Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529060;
	b=rvc+DuJhMVPOF1gK4riTxXte0FqzOh1P4YDafbgE/bo1F0ZXAMyDRt+YpVv8qpc6M3zV
	 WjSGHxDZ49Mx2dWzi3caOPxM+AIM3n+BEKC6yffUkdfwhoRROICj3MvYSCnXphruwGosC
	 V9xSIUN0tjzo7UeDld1hjLII7wTVKXSf/xD6HDp+nrXL1rn4PLwHk9odAZulxxCk4oXL7
	 5eEIKjW3KgMbsW3L0Onh60z2fSm+ScGM/cuDrQV0dF86kHrVMcEA0njdf6ptc3zdSoVzB
	 KzI64STfqM+UycdJwu5cLcGJxQ8XZY8Zd2OMo3Qw0rlUA6SkB+FId/BP0Yw0G2PXoyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529060;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=r529XnBOKG1+BR8X9ID7xb/15/bc1qYW43QTjRdS/50=;
	b=4mrrpCPd+akcVn+3QAP4xOSm/iqF8t76ywSAuwVlg2xQ2iwY0P/N0VUt0exIEon4f8h3
	 XWhT5bLx4OPcPsln2TRJ9pnxhVd/5UWVUHAExScUBgMsOmlThM/rpel/AcdJiWeN7rbWs
	 GuFjgj9u2OlVRvGB96Cd0UwTX652IRY9Bk90lXohDRhYK80iTbXym1MZVvVxhCAP8jK6S
	 2+f8jebqa4tVda8xZ/or2uOr6MN9+sK81TTxvpYjOX8TSD9W7PWd+eX/ZQ3zoIVu/jCSb
	 V9eDMVOmciIWYOo4qgFqMQSEVO7MySNn621d9b3eDDZs0ZynhpmPfqkvmpOFIXaIw4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Gv5fgTaI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F9A606A323;
	Thu, 17 Dec 2026 17:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F9A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Gv5fgTaI
ARC-Seal: i=1; a=rsa-sha256; t=1797528998; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=XcNitwP7NFCxepO8dXwmnPwmnMJV3twphJlFpLWvAIln9YTCXdRmgu9BgRY+VCmHOhjo1ZEWZUjOloQcchMitDZjyHQ4HO0wUOurHYrui4689ggDqQo/KYtTfmjO0m+++XLj6crmb47/zi6e3lUdUjLkwvrtAH9LUnV4anFNeZ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797528998; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=r529XnBOKG1+BR8X9ID7xb/15/bc1qYW43QTjRdS/50=; 
	b=ekAYJXnbbbuk4McSeBjJXXMn/kM7SUnyY0JZ6yKsCy93/TpP6hJJP6dqrqxDSQBn8gMNgg9FWLEo8usWt6rAyIKi+zIMrnn4+Wh7AISy/y2ugW+vdS9FB/S/GRdHOPFuUDiC9qs5iHJn65XsoCMB5LY6WwyriVP8zsFdaxtkw1E=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Gv5fgTaIThbCqD++Rw5lqNi+rt4E31HYKDcBC0PK9INhpEUgnJKfezvdWwamMBx6hhDfNaCtge1J3lnFjE80vZ3ZtQ4baVHbU6rQ5+ylYQGL2PA5enmgbjQUvC9bgWP4miMUdkJhZoLNR1zTzESGnvNaqO70PsR+a80AF/x9n7coio8xQRR/8XsTh4Jt5I6I+8BvRFZLD/zqHqaOP9HmaYMxPRrpBjN8CnFTdxNlMQNO/wmvL18crhhLx5NH+wJjvelIfT5ZVUJMpKn/Gw4S4wgLooN6nAzvYzYiAKakrLdF93qB4IxYnxihkpizrsN20jgokPSP+JVggAxfyuW/mg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=r529XnBOKG1+BR8X9ID7xb/15/bc1qYW43QTjRdS/50=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797528996065347.15634367654013;
	Thu, 17 Dec 2026 09:36:36 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 01:35:37 +0800
Subject: [PATCH v3 5/6] platform/x86: ideapad-laptop: Report battery
 temperature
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
Message-Id: <20261218-ideapad-battery-temp-v3-5-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

From: Sourajyoti Basak <wiz28@protonmail.com>

Some IdeaPad firmware provides the battery temperature through the
Lenovo-specific GSBI ACPI method. The ACPI battery driver only uses the
standard ACPI battery methods which do not report it so Linux cannot
show the temperature on these machines.

Read the temperature from GSBI and expose it as the "temp" property of
the battery, using the existing ideapad_laptop power supply extension.
The firmware reports tenths of a kelvin with an offset of 273, e.g.,
`BTMP = (B1AT + 273) * 10', so convert that to tenths of a degree
Celsius.

GSBI takes a battery index as an argument, which is the numeric suffix
of the ACPI battery object name "BATx". Since the temp property depends
only on the GSBI method while charge_types depends on GBMD and SBMC, add
a separate feature descriptor that is merged into the per-battery
extension. Probe the GSBI buffer per battery as long as the battery's
object name follows the "BATx" convention.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Sourajyoti Basak: tested on Lenovo IdeaPad 3 15ALC6 (82KU). The device's
only battery is BAT0.
Rong Zhang: tested on Lenovo ThinkBook 14 G7+ ASP (21Q4). The device's
only battery is BAT1.
---
Changes in v3:
- Adopt DECLARE_FLEX_ARRAY() to fix build failures (thanks Sashiko,
  kernel test robot)

Changes in v2:
- Take over the patch.
- Parse battery indexes and pass them to GSBI.
- Add GSBI temperature as a feature descriptor merged into the per-battery
  power supply extension.
- Probe GSBI per battery, instead of only extending BAT0.
- Access the GSBI buffer through a packed struct with an __le16 flexible
  array member.
- Use __free(kfree) and struct_size() to simplify GSBI buffer validation.
- Reject zero GSBI words as stubbed.
- Massage the commit message.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 98 +++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index 6e969a8373c9..2310b25a0318 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -15,6 +15,7 @@
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
 #include <linux/bug.h>
+#include <linux/byteorder/generic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
 #include <linux/container_of.h>
@@ -35,6 +36,7 @@
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
 #include <linux/platform_profile.h>
 #include <linux/power_supply.h>
@@ -204,6 +206,13 @@ enum kbd_bl_op {
 
 #define KBD_BL_KBLC_CHANGED_EVENT	12
 
+struct ideapad_gsbi_data {
+	DECLARE_FLEX_ARRAY(__le16, words);
+} __packed;
+
+/* Word indexes in the GSBI buffer */
+#define IDEAPAD_GSBI_TEMP_INDEX 7
+
 struct ideapad_dytc_priv {
 	enum platform_profile_option current_profile;
 	struct device *ppdev; /* platform profile device */
@@ -244,6 +253,7 @@ struct ideapad_private {
 		bool ctrl_ps2_aux_port    : 1;
 		bool usb_charging         : 1;
 		bool ymc_ec_trigger       : 1;
+		bool gsbi                 : 1;
 	} features;
 	struct {
 		int initialized; /*  0: initializion pending/ongoing/failed
@@ -273,6 +283,7 @@ struct ideapad_battery_ext_data {
 	struct list_head node;
 	struct power_supply *battery;
 	struct power_supply_ext ext;
+	u8 index;
 	enum power_supply_property properties[];
 };
 
@@ -444,6 +455,44 @@ static int eval_vpcr(acpi_handle handle, unsigned long cmd, unsigned long *res)
 	return eval_int_with_arg(handle, "VPCR", cmd, res);
 }
 
+static int eval_gsbi_word(acpi_handle handle, u8 index, unsigned int word_index, u16 *word)
+{
+	struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
+	union acpi_object in_obj[] = {
+		[0].integer = { ACPI_TYPE_INTEGER, index },
+	};
+	struct acpi_object_list params = {
+		.count = ARRAY_SIZE(in_obj),
+		.pointer = in_obj,
+	};
+	struct ideapad_gsbi_data *gsbi;
+	acpi_status status;
+	u16 raw;
+
+	status = acpi_evaluate_object_exclusive(handle, "GSBI", &params, &buffer);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	if (!buffer.pointer)
+		return -ENODATA; /* Stubbed. */
+
+	union acpi_object *out_obj __free(kfree) = buffer.pointer;
+
+	if (out_obj->type != ACPI_TYPE_BUFFER)
+		return -EPROTO;
+
+	gsbi = (struct ideapad_gsbi_data *)out_obj->buffer.pointer;
+	if (out_obj->buffer.length < struct_size(gsbi, words, word_index + 1))
+		return -EPROTO;
+
+	raw = le16_to_cpu(gsbi->words[word_index]);
+	if (!raw || raw == U16_MAX)
+		return -ENODATA; /* Stubbed. */
+
+	*word = raw;
+	return 0;
+}
+
 static int eval_vpcw(acpi_handle handle, unsigned long cmd, unsigned long data)
 {
 	union acpi_object in_obj[] = {
@@ -2553,8 +2602,11 @@ static int ideapad_psy_ext_get_prop(struct power_supply *psy, const struct power
 				    void *ext_data, enum power_supply_property psp,
 				    union power_supply_propval *val)
 {
+	struct ideapad_battery_ext_data *data =
+		container_of(ext, struct ideapad_battery_ext_data, ext);
 	struct ideapad_private *priv = ext_data;
 	unsigned long result;
+	u16 word;
 	int err;
 
 	switch (psp) {
@@ -2567,6 +2619,15 @@ static int ideapad_psy_ext_get_prop(struct power_supply *psy, const struct power
 
 		return ideapad_get_charge_types(priv, result,
 						(enum power_supply_charge_type *)&val->intval);
+	case POWER_SUPPLY_PROP_TEMP:
+		err = eval_gsbi_word(priv->adev->handle, data->index,
+				     IDEAPAD_GSBI_TEMP_INDEX, &word);
+		if (err)
+			return err;
+
+		/* Deci-kelvin with a 273 offset to deci-degrees Celsius */
+		val->intval = word - 2730;
+		return 0;
 	default:
 		return -EINVAL;
 	}
@@ -2588,6 +2649,7 @@ static int ideapad_psy_prop_is_writeable(struct power_supply *psy,
 enum ideapad_battery_ext_feat {
 	IDEAPAD_BAT_EXT_FEAT_CHARGE,
 	IDEAPAD_BAT_EXT_FEAT_RAPID,
+	IDEAPAD_BAT_EXT_FEAT_TEMP,
 
 	NR_IDEAPAD_BAT_EXT_FEATURES,
 };
@@ -2614,6 +2676,9 @@ static const struct ideapad_battery_ext_desc ideapad_battery_ext_descs[] = {
 	[IDEAPAD_BAT_EXT_FEAT_RAPID] = {
 		.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_FAST),
 	},
+	[IDEAPAD_BAT_EXT_FEAT_TEMP] = {
+		IDEAPAD_BAT_EXT_PROPS(POWER_SUPPLY_PROP_TEMP),
+	},
 };
 
 static int ideapad_battery_check(struct ideapad_private *priv)
@@ -2660,6 +2725,23 @@ static int ideapad_battery_check(struct ideapad_private *priv)
 	return 0;
 }
 
+static u8 ideapad_battery_parse_index(struct power_supply *battery)
+{
+	size_t offset = str_has_prefix(battery->desc->name, "BAT");
+	u8 index;
+
+	if (!offset)
+		return U8_MAX;
+
+	if (kstrtou8(battery->desc->name + offset, 10, &index))
+		return U8_MAX;
+
+	if (index > 9)
+		return U8_MAX;
+
+	return index;
+}
+
 static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery_hook *hook)
 {
 	struct ideapad_private *priv = container_of(hook, struct ideapad_private, battery_hook);
@@ -2669,6 +2751,8 @@ static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery
 	size_t num_properties = 0;
 	u32 charge_types = 0;
 	int err, i, j, k = 0;
+	u8 index = U8_MAX;
+	u16 word;
 
 	if (priv->features.conservation_mode) {
 		__set_bit(IDEAPAD_BAT_EXT_FEAT_CHARGE, battery_features);
@@ -2678,6 +2762,14 @@ static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery
 		WARN_ON(priv->features.rapid_charge);
 	}
 
+	if (priv->features.gsbi) {
+		index = ideapad_battery_parse_index(battery);
+
+		if (index != U8_MAX &&
+		    !eval_gsbi_word(priv->adev->handle, index, IDEAPAD_GSBI_TEMP_INDEX, &word))
+			__set_bit(IDEAPAD_BAT_EXT_FEAT_TEMP, battery_features);
+	}
+
 	/* None of our business. */
 	if (bitmap_empty(battery_features, NR_IDEAPAD_BAT_EXT_FEATURES))
 		return 0;
@@ -2727,6 +2819,7 @@ static int ideapad_battery_add(struct power_supply *battery, struct acpi_battery
 	data->ext.property_is_writeable = ideapad_psy_prop_is_writeable;
 
 	data->battery = battery;
+	data->index = index;
 
 	err = power_supply_register_extension(battery, &data->ext,
 					      &priv->platform_device->dev, priv);
@@ -2784,6 +2877,9 @@ static int ideapad_check_features(struct ideapad_private *priv)
 		}
 	}
 
+	if (acpi_has_method(handle, "GSBI"))
+		priv->features.gsbi = true;
+
 	if (acpi_has_method(handle, "DYTC"))
 		priv->features.dytc = true;
 
@@ -2825,7 +2921,7 @@ static int ideapad_check_features(struct ideapad_private *priv)
 		}
 	}
 
-	if (priv->features.conservation_mode) {
+	if (priv->features.conservation_mode || priv->features.gsbi) {
 		priv->battery_hook.add_battery = ideapad_battery_add;
 		priv->battery_hook.remove_battery = ideapad_battery_remove;
 		priv->battery_hook.name = "Ideapad Battery Extension";

-- 
2.55.0

