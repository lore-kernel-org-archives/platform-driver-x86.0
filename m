Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141025;
	b=1ZN1o2cd+ShDO7JUdbhWboTKitvBigpsRnpLgoUFJDNHH6K7UciREmf08W5RarJl15CE
	 uiPJA3mBFnoroW5E2dMe62vAzNtA8YjPmN6RsyVsDkpHu57SqrhBHYOY8+EpYs9/OSYgR
	 xVivrgQ1TPj7vIxIGVKxKipAJq13HeX4UOlZWXcnY3JXLzjAAocj4Zy048QnnMTWUZluX
	 QFk5D9fTgMZv2RNoLgvwhlZuGd9FZQ4tqQMSPHwVA+iLpeoI5lZ5OYEmbzcPc3cm6U6YT
	 4+Pqruyr5c4xFAGsMSl1dyF2f3A37IZjOkZ4HGli+/T18oINvUih9rxtLJ1dMcMfOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141025;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=VKWrC9fFfwwlZ9sBAGd7PVZIhIzm+yqMtH0Y1coudHg=;
	b=PDT+GrwiRN7w7HvN02bWrxw11O8Qzz5danDsrS+ER63IiYYybqL7Urvd91scML93qCyT
	 ZtICd5Qb35Nz/5lji5+cJ8Imf6lpJbTX/TqwFaa7S5jDg2VkNC+eM/IrQJgE9cFLkRVwS
	 Uqodtj9U9orkueLVFjCxuVWUPm3Qm7/s6jPcHVwnrtFa3xguE+Mahzejy5aPJg16+uw/+
	 nhJ6Rd5LE+oVs7lamG8RYJaVsWq7MP2cMvVrpB9HPcz6r+9QcRPN+tMFujUqPcPNEJRmP
	 Ti1XSeKWm37tJOZewii2DMDBuuuHGkYY0WDNPtg3YVXFJLc7/Zv+c7GuiHVQRcPh2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=A1VaiHZN;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24488606A31D;
	Sun, 13 Dec 2026 05:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24488606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=A1VaiHZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VKWrC9fFfwwlZ9sBAGd7PVZIhIzm+yqMtH0Y1coudHg=; b=A1VaiHZNwkmQSgylfHAtDpWLfJ
	EHIXwt2aWmaRao/0P9xMPUa1bHk9USASn7IVik9C+oBp+y9XQCtA7TYbMAseNnuHGRmKczzs0/qGL
	y6E9yLaBRtCQmqBVAXQ4d5ltxsUOoFnUGbu0fqyDfTLcf6RovQAEyZ4paztK5goQb6wxRdgLzaVfI
	qmwCf9yZIbtPfQEBVPkLAEdGZGs+IqwFCXAb7XVOsvoDpKLn9O3adsdH/j8o2ukszQ2V3OGREEl8b
	IpAufbkpL5NYSZzAwuALROsZHYxiJQy+OvDe88RETAhrKuoQs13+DNaSDY2NGlrKnOpM4v0KM8+Bf
	cUtlZm1g==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xccTR-002fEy-0E;
	Sun, 13 Dec 2026 05:50:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator_registry: Add has_fan_min property
Date: Sun, 13 Dec 2026 13:50:06 +0800
Message-ID: <20261213055006.1963587-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213025840.2041964-1-emfox@debian.org>
References: <20261213025840.2041964-1-emfox@debian.org>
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
X-Debian-User: emfox

Add a fan speed function node variant with a "has_fan_min" property so
that surface_fan can expose fan1_min only where the EC FAN 0x0b
(minimum fan speed) command is supported.

Set it for the Surface Pro 8 (locally tested), the Surface Pro 9/10/11
(Intel/x86, user reports for the Pro 9 and Pro 11 Intel), which share
ssam_node_group_sp9, and the Surface Pro 11 (ARM/QCOM, assumed).  The
Surface Pro 12 (Intel) also uses ssam_node_group_sp9 in current
pdx86/for-next; it is covered but has no report yet.

SP7/SP7+ and the Surface Pro 9 5G (ARM/QCOM) do not instantiate
ssam_node_fan_speed, so surface_fan does not bind there.  The Surface
Laptop 5/6/7 and Laptop Studio 2 groups keep the original node and do
not get fan1_min.

This depends on "platform/surface: aggregator_registry: Enable fan
profile on Surface Pro 8" (Message-ID:
<20261213025840.2041964-1-emfox@debian.org>).

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../surface/surface_aggregator_registry.c      | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index b3bbf0ca9..71ed610ae 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -101,6 +101,18 @@ static const struct software_node ssam_node_fan_speed = {
 	.parent = &ssam_node_root,
 };
 
+/* Fan speed function with the FAN 0x0b minimum-speed command. */
+static const struct property_entry ssam_node_fan_speed_has_min[] = {
+	PROPERTY_ENTRY_BOOL("has_fan_min"),
+	{ }
+};
+
+static const struct software_node ssam_node_fan_speed_with_min = {
+	.name = "ssam:01:05:01:01:01",
+	.parent = &ssam_node_root,
+	.properties = ssam_node_fan_speed_has_min,
+};
+
 /* Tablet-mode switch via KIP subsystem. */
 static const struct software_node ssam_node_kip_tablet_switch = {
 	.name = "ssam:01:0e:01:00:01",
@@ -360,7 +372,7 @@ static const struct software_node *ssam_node_group_sp8[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_kip_tablet_switch,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
@@ -379,7 +391,7 @@ static const struct software_node *ssam_node_group_sp9[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_pos_tablet_switch,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
@@ -414,7 +426,7 @@ static const struct software_node *ssam_node_group_sp11[] = {
 	&ssam_node_bat_main,
 	&ssam_node_tmp_perf_profile_with_fan,
 	&ssam_node_tmp_sensors,
-	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_with_min,
 	&ssam_node_hid_kip_keyboard,
 	&ssam_node_hid_kip_penstash,
 	&ssam_node_hid_kip_touchpad,

base-commit: 3c2ca14d29af3ecfb7ba8df5ad5874211b2bc827
prerequisite-patch-id: 84365cb437f9df217ad62ddf922555cfc285bf8b
