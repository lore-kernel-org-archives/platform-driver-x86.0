Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409045;
	b=4wCvix1gc4kowcNIPCaxgx4YlRhopz0ttkNK3/zHpT7Ua6NhJdXphHuE3so7N8t7ru8r
	 UezvshrzVqlZQkYXQe92RX2x21RsLWRCGnja8SeFNEgYL7dEFXE9g1LjMWbqlRebqLCf4
	 OXAtAPOkKSk+Dr0/AOkq12Vp4vV81vpHiUEVEgbG3xUqBa1NH3xyVdtxWQzR2h9xcA/7A
	 Klck7POS+JgT529mvGvt6oDYcmgXlHl2BS6BtC+hNPw7nKvsSNCmpdDsg2bmd74gc1ngx
	 6bC4nMkwFS/wG7pEh4vOR8Gh36zR9BGtRw3XFkHZwO4uI/uvC9FArCB8YEx816kvAhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Hfy1mO5cKZkDUj+pdSZM44L5nue9lMadY4WZgY2cTA=;
	b=xnHd8Ji4mfKzuKyHkn476CaL4S/oVl61zCv8+R9Y3pWTOHQc0sRCfvevbIq6cVHe7jHd
	 ACAd7h90RwdoNMlyvSiIWyqC+qAlI0eJYFuRMQ5P4DW33fr2EX+HfzwLiklWF60XdvI7w
	 56r2FeDjljhVVnfFbLOSTJevk3GVGfdeBnfmsOHVm1EV06I1cOG826jIe95P1FCa9MeMK
	 CR+ymS517+BGk6tCAvGpczWHzcDE4gtFF8LgNSGUlSvaLCJ66vzf4Ufj651YOQSwp1YkA
	 95Ly92Y6Iwh9OaQ5+78P8F9C0Ftw3niyXjsZmzXHuCsbHOLTZ/WIK1k7ixn3pTJA5HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcLWbnOv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80636606A331
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcLWbnOv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798409045;
	b=05C+TNMVrexiSl/2/fvKIsQSw4FgytT9sjnpNvI6h8BMRrkEb786kKoV/dDSw6WOWsjG
	 CLaEZCTYchpnxjCK/QNvDmORTsO9Koicm5iDDSjQCDs6mhzN9eTZVHEssrvdBlNt/pUid
	 2XlfxQZfF3906SEcilpd0zKo+qBSlzE06SpNEew7QawxC7zVdsdRGriY6iONR5voPv0Q4
	 A33elvO+Px5GRgff35LSw+ksAzjvtevNn779ul+4YAI1oawoPQYm2ln7J6gfyNABeBsDA
	 ZF4BUSe2rzBGcBq9Y02F7jGnfIAcmRiJlo95xPPVgmRoEL6bTY7F2Zl8KlDeCosR1CQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798409045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Hfy1mO5cKZkDUj+pdSZM44L5nue9lMadY4WZgY2cTA=;
	b=GCljYmQJY1gFDypeFdkr4PMzDGz2fyr47AAzvfQTPYWDSQ5TD+4ybr8q3Dq+bRWpB7O2
	 G3dctzA/rgZjavIahooLtHDYxKemhs8Zr/LemrHtGxFmdrSoRBwzr7IsjtIRvFxEw9TFH
	 XT9fpxvNdLxW1Mfcx7ilSX7npQ7gQ6KYcAWH8h7RAj4dmHVoqaLyhhzFejDeIQ14nu3PQ
	 9Wl36iF+XnUB+lUHmlGuroyen18jCDukrBS/7TMz4zUqeBWD8dN53CEsuVBQNvwAsddr0
	 BcjIOSeJGcvhH0baZrN5NsDMxIQWsxiuZrfsR3o+8Ms4AcGZcPsjg7tiYJzeAVx9cgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7A3D1F000DB;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409045;
	bh=0Hfy1mO5cKZkDUj+pdSZM44L5nue9lMadY4WZgY2cTA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BcLWbnOvdR7sXcaAbMcK/G4dqjdiI1YShYVntTOf8YUf5lxnkPvTTvTiciKRj7XaV
	 hBeMz3Pwlm61ID1U5Sz1Y4Jzia8gz2Svn7H8vSeFGmymYaBHeJQVjorBqi+tdRdFkD
	 Q/SgRWShEmCYZHbd7DqMLkBFO8Bp+mfau1YANb7g3ZHW/jGiT9IVMMhsxG4oQeOHl0
	 aHImqtQXN6IpcB2cKzUPCfPBlZX+Nz0aGDf1qLLaaIWHVTg6vWnxjZv7G/pJjrNklv
	 kA6jtq/AM12CAjpsF4ZG7cvD46SWcE9dgMIiOW5+xQf8POOWF+nxoHs8/ymNGX3/rK
	 NaGYaJxAdCvDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34337581EE;
	Sun, 27 Dec 2026 22:04:04 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 27 Dec 2026 22:04:04 +0000
Subject: [PATCH 2/4] platform/asus: asus-wmi: Let other drivers listen for
 WMI events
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
Message-Id: <20261227-asus-wmi-egpu-notify-v1-2-9ff6ad3a6f91@hsal.es>
References: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
In-Reply-To: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3690; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=z+MaSTi1fuIH5EMMyQpt37nKvb5qpQRtyliSj0qvyiI=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsg27gz2k/s0UXVoye8aSpdEzGPSeG3h91ehpP76gb
 Lv21I/xzDc7SlkYxLgYZMUUWXRveDKwTJw8M6fo+RKYOaxMIEMYuDgFYCJMFxn+l4g98Tyx1/RN
 Y07tvQtHYgVrfGQL7v5c835Jns3R/65cqxkZrlk91XnSvXjVp+a5u3s3VvbdYljvuqTEcFPs7L7
 +31Ov8gEAeeJOCQ==
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

asus-wmi receives the WMI events and only handles them itself, but
asus-armoury needs the ones about the XG Mobile connector. Add a notifier
chain that passes on the event codes, before asus-wmi handles them as
hotkeys

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
asus-armoury can't bind to the event GUID itself, because the WMI core
disables the event when a driver unbinds. Unloading asus-armoury could
then stop the hotkeys that asus-nb-wmi handles
---
 drivers/platform/asus/asus-wmi.c           | 20 ++++++++++++++++++++
 include/linux/platform_data/x86/asus-wmi.h | 12 ++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index e66986ae346a2..9fbadbedbffc5 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -30,6 +30,7 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
 #include <linux/pci.h>
 #include <linux/pci_hotplug.h>
 #include <linux/platform_data/x86/asus-wmi.h>
@@ -804,6 +805,23 @@ static void asus_wmi_tablet_mode_get_state(struct asus_wmi *asus)
 		asus_wmi_tablet_sw_report(asus, result);
 }
 
+/* Event notifier *************************************************************/
+
+static BLOCKING_NOTIFIER_HEAD(asus_wmi_event_chain);
+
+/* Listeners are called with the event code as the action and no data */
+int asus_wmi_register_event_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_register(&asus_wmi_event_chain, nb);
+}
+EXPORT_SYMBOL_NS_GPL(asus_wmi_register_event_notifier, "ASUS_WMI");
+
+int asus_wmi_unregister_event_notifier(struct notifier_block *nb)
+{
+	return blocking_notifier_chain_unregister(&asus_wmi_event_chain, nb);
+}
+EXPORT_SYMBOL_NS_GPL(asus_wmi_unregister_event_notifier, "ASUS_WMI");
+
 /* Charging mode, 1=Barrel, 2=USB ******************************************/
 #if IS_ENABLED(CONFIG_ASUS_WMI_DEPRECATED_ATTRS)
 static ssize_t charge_mode_show(struct device *dev,
@@ -4806,6 +4824,8 @@ static void asus_wmi_notify(union acpi_object *obj, void *context)
 		return;
 	}
 
+	/* Ignore the result, so listeners can't block hotkeys */
+	blocking_notifier_call_chain(&asus_wmi_event_chain, code, NULL);
 	asus_wmi_handle_event_code(code, asus);
 }
 
diff --git a/include/linux/platform_data/x86/asus-wmi.h b/include/linux/platform_data/x86/asus-wmi.h
index c4eec69db787d..9843ac209e3d1 100644
--- a/include/linux/platform_data/x86/asus-wmi.h
+++ b/include/linux/platform_data/x86/asus-wmi.h
@@ -5,6 +5,8 @@
 #include <linux/errno.h>
 #include <linux/types.h>
 
+struct notifier_block;
+
 #define ASUS_WMI_MGMT_GUID	"97845ED0-4E6D-11DE-8A39-0800200C9A66"
 #define ASUS_ACPI_UID_ASUSWMI	"ASUSWMI"
 
@@ -210,6 +212,8 @@ int asus_hid_register_listener(struct asus_hid_listener *cdev);
 void asus_hid_unregister_listener(struct asus_hid_listener *cdev);
 int asus_hid_event(enum asus_hid_event event);
 bool asus_wmi_custom_fan_curve_is_enabled(void);
+int asus_wmi_register_event_notifier(struct notifier_block *nb);
+int asus_wmi_unregister_event_notifier(struct notifier_block *nb);
 #else
 static inline void set_ally_mcu_hack(enum asus_ally_mcu_hack status)
 {
@@ -245,6 +249,14 @@ static inline bool asus_wmi_custom_fan_curve_is_enabled(void)
 {
 	return false;
 }
+static inline int asus_wmi_register_event_notifier(struct notifier_block *nb)
+{
+	return -ENODEV;
+}
+static inline int asus_wmi_unregister_event_notifier(struct notifier_block *nb)
+{
+	return -ENODEV;
+}
 #endif
 
 #endif	/* __PLATFORM_DATA_X86_ASUS_WMI_H */

-- 
2.56.1


