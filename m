Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951915;
	b=DevYg7UIKVpYSB+qRLvnRTgL2VFOLEo/Fdb/35BqIJDz9DGgHxHfQOJKHQ7Ybx4VIvGv
	 g4gUQr/kTuwKSfWdvi/YCPAcFhdr/PVULfOGkmXIZQK7qSV+k6ENQ0tBeh6ZyT7iJ4O8W
	 P36jAmuzvA0UOqKxf3CtV6Rk2Xx12KML+e4WWRNQCBeuacCDdakeVUATKq2DflsWN+DPT
	 tinOLnuHNlG2upVAOqp05qYGiKD6b8/G+XOYquHOPutYp1iXz8mHPiQk/fAlYg49/1KDZ
	 UhMjgFAkTUxPSlFycnhtSo3hVMeVVg/iG1q9yR1j4XNOqXuQFIncTlvFNnzpd3hoMWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951915;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wm74jgMaak+7nWFfrB+VMwd79u2fYH6xeD/ZEqR6fn0=;
	b=rna8UCCWomEn0t0muGGCIn5D5kE1Nj8zUecGiTerBsf9rUeA9LODJoRyPh5B5KLTbbz2
	 ElRCdNp+l0+c2ujt+uv94nNvw+7cFYIrNNTVffgH/7VC+oTowouTv6OyEfcmDSAsC68q1
	 BfmqNHM5Rzf1CIdxVTkSR3oBxl5K/imqF2qir7HVeBx4HV3FXyN1gfPyR0J5Rst2D4447
	 ZLY9DCoW2Gq5OchOcuqY68ILCt3zlOzHdeBqYJkIjuFVHK9/N635LG7xJ4CmpWEnALBUL
	 +H2a1cboPIQDviDdLZLGGPawPM02NjtjCf0WYxKosPlFeBQoLuN8fhFpOJvI2u+mCbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T66i1kqh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE9D606A684;
	Tue, 22 Dec 2026 15:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T66i1kqh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797951915;
	b=kiHJD4aYAT9P22ZRMmoEiOBGAKnaBIijZ/EyMJ93FHc/RsLgd9GwHvHdPPPDW9aYqfZU
	 JolV79CdvLAJK6XOGacFeFUmxY6ery+q+S5MESQaVkmwpfgg9dkQHCn9aMmC4vk2xyu4V
	 6fgIVIFx/8tugTg092Yp/S6+7L3b5a/dQ9jQgJqvD793dcnRWCbToPr16bTGuJaaLn7K9
	 knAS7cWWSeFAK6Qyvw2ntaDb2PiYKN0oOz//qFnR+P7OlLT6LPk2ifXx/CtCPA+jca+iV
	 czcJuBXVHxJ/6n7WVkHnl8f7pMrG4bCpI7uUesde+AIfER0zsid4pnmsji7Jwrzru6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797951915;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wm74jgMaak+7nWFfrB+VMwd79u2fYH6xeD/ZEqR6fn0=;
	b=fh5S7tyTaP3n34U66zD4eOWgR/SG0QCaPYCPdZfPUiI6jD7VFTu1wpiI+p59X1fF4YJq
	 JZtCx3ceSaGeLVpAwrNENCDh5wkcwnNuKlA9yDJul/i+qOKB77Y0Dfmo4ZKk/Lrc9AGh6
	 8L/RWjqk26W50nHznpqv2D3hQV6KBOW3Fz6wo9MqUS0e8oOxgu01H3iK9UErw2MeQXoS+
	 PLOh1n02Mq1lKaBo0XdH8zS+RQVqs3f/L/ilP7piIpAQRM2XgYnY/0YeMnOsYQh95srjT
	 AIPHGGarhZ4QlLwWsCOrQWXOZRKKxthD5GaXqcEWdkxGjOitUsfMNx0dnpVacUXMfXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90B0D1F000D9;
	Tue, 22 Dec 2026 15:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951915;
	bh=wm74jgMaak+7nWFfrB+VMwd79u2fYH6xeD/ZEqR6fn0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=T66i1kqhgkwMwyV9BOAdyk8PhyTYAraN0LUUO0N+P4KzUp4PpKtvG7REN8pUhmcI1
	 JS4KLYlLgQdgA9zpbQ/OdkgcmIntbUuBPsVeQvoo6aqiblrkephSzqow7xXrTE7Tdv
	 TzjfQ7M+HllN8UsViHugfNNT+iTq4jvoBroBAbILoa/mR3GfoUpN8L2zu0wMB1bdtM
	 nGtwU203Kxe4TZdzD/ezI31TpMh+k7bnPvzLrkxJkVLj/HzDVJ+rXz560SK7me5mmE
	 4lIvLJsYHmmMWfguXwrsI0nyH2X97uYKQAgAwj6npYuMXV9+Y7GjH3mH44NNuDTVx4
	 V1RI/sX29T8/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC91E56857;
	Tue, 22 Dec 2026 15:05:13 +0000 (UTC)
From: Vincent Lemaire via B4 Relay <devnull+vincent.sshmoi.com@kernel.org>
Date: Tue, 22 Dec 2026 16:04:36 +0100
Subject: [PATCH] platform/x86: int3472: Add MSI Prestige 13 AI+ Ukiyoe
 Edition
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
Message-Id: <20261222-ukiyoe-v1-1-1af40dec965d@sshmoi.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCQAxFr1KyNtCJVsSriIvJGG2sTCVpRSm9u
 zO6fI/3/wIupuJwbBYweanrmAuETQOpj/kmqJfCQC3tAxHhPOhnFGxDSFuOfOi6HZT4aXLV9+/
 odP6zz3yXNNV1LTi6IFvMqa9qEMvywGphXb9wI9TjiAAAAA==
X-Change-ID: 20261222-ukiyoe-011c3bab8554
To: Daniel Scally <dan.scally@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-media@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 Vincent Lemaire <vincent@sshmoi.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797951908; l=2036;
 i=vincent@sshmoi.com; s=ukiyoe; h=from:subject:message-id;
 bh=TTURPKJrqropOvBaq+mS+ANsPoT6YRKDp3iqbfKJegU=;
 b=wiYWqjGu8UDMbsAHOpEktKhqyKCMzlv50XjB0O0W6dXPQoT+lLoiKougREJ3PCPyYq6MjH+gG
 5Cjm761q1WxBNTof/qoy26LmBDWnm5q/yICDFHChxFZ26KNl4ozPs9v
X-Developer-Key: i=vincent@sshmoi.com; a=ed25519;
 pk=DjTiHMcBm7T8dRC0sy455a3IpSkwWrqiHgK1s88Laqc=
X-Endpoint-Received: by B4 Relay for vincent@sshmoi.com/ukiyoe with
 auth_id=1966
X-Original-From: Vincent Lemaire <vincent@sshmoi.com>
Reply-To: vincent@sshmoi.com
Content-Transfer-Encoding: 7bit

From: Vincent Lemaire <vincent@sshmoi.com>

The MSI Prestige 13 AI+ Ukiyoe Edition A2VMG uses the same MS-13Q3
board and OV5675 camera as the Prestige 13 AI+ Evo A2VMG. Its DMI
product name differs, so the existing exact match misses it and the
TPS68470 driver fails to probe i2c-INT3472:06 with -ENODEV.

Add an exact match for the Ukiyoe Edition and reuse the Evo board
data. With this entry the OV5675 binds to the IPU7 and the front
camera streams video on the Ukiyoe Edition.

Signed-off-by: Vincent Lemaire <vincent@sshmoi.com>
---
Tested on an MS-13Q3 running Arch Linux 7.3.9. The original driver
reported "No board-data found for this model". With the new entry,
cam -l lists the front camera and live video works.

I used an AI coding assistant to compare the logs and DMI strings with
the driver, draft the table entry and patch description, and check the
build. I verified live video on the laptop.
---
 drivers/platform/x86/intel/int3472/tps68470_board_data.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
index 9009473..3710b48 100644
--- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
+++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
@@ -654,6 +654,14 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 		},
 		.driver_data = (void *)&msi_prestige_ai_evo_tps68470_board_data,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Prestige 13 AI+ Ukiyoe Edition A2VMG"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "MS-13Q3"),
+		},
+		.driver_data = (void *)&msi_prestige_ai_evo_tps68470_board_data,
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-ukiyoe-011c3bab8554

Best regards,
--  
Vincent Lemaire <vincent@sshmoi.com>


