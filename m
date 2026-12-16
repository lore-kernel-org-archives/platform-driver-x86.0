Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428700;
	b=30W46c4fpvfZAB3svmC+92e6h3yNxa+R1R/rjQt9OtyLUGj8Ps03cser4xI1nmTNU1ZJ
	 SzL+pq8/K/zlH7OUW8fNMRe2CIQb3rcGyk98W14pUNfBvLot+3PXqrYspn3v4e2594XYu
	 b1ra0PMG0Eu9Z8hRSOUGZ9lNDb52f61lhuBrzSHGGigk/6mqrh5EGLlop0OFHCNGnXjqS
	 e7d3byChyin0kSjxtCq8h9gXr2GWGRkpyUsR+cavS91VJDkXBxyk7pnWhM8+ALnscZsBM
	 PLROJqrKCVQlkNBcqAaVyXQ8G9JxQXxKHhgeIGITaEfIKhNyqr8Tfoa33+XGCd41QzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428700;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tCXKBY+RKf8+0XF2XKmWjBe0Oy4USBxMPDsxzVj3r28=;
	b=yLJZV1lh/aEKd/D6Z28nIQ72S7SzBbztfUSAJXcY09ZWCetf9mlEh6VPof7zfHw/mc0W
	 rl9Zywo2R5cNpfsqDM/0QIPXDJV/1HLB4UcVjaIRRTxLnTZGCtC0w5dOokS7vIHrdqDmE
	 8bGBfiYnBeECrPp3NEIYhLaRG4CiLvn43bBeoAnQUHGc3UOIbpgB0ZtdQLOBjTpi0sSwJ
	 JkLuj3xAhmHHZKnWR1TDy/qYOQ7gsJ244cSegX+MJwXg+F8WPepfusHC3zP0UaQ7aXXC1
	 RjdMKfIEDb/gGcb6dDbZdDmOZ6I49YZQUPJbVzqPxlnGCWaBkYTgwYS3IY0m/AfDMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mQMmV+4X;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFCF606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 13:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mQMmV+4X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428697; x=1797687897;
	bh=tCXKBY+RKf8+0XF2XKmWjBe0Oy4USBxMPDsxzVj3r28=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mQMmV+4XUvaf+hOCGWuUelcphAoJoN++LiDfm0z3hGDlh13HeIAYwzTqmYDtz3+OC
	 +P1y6c0nZYA9/bNrdKgREHBlShZQfwtqpQQ+TjcPPfIkWlfDEdxMs+uk3LboSGteip
	 A62zaK5bQcCT6TaFMthUoEdaAHdXquFiACxlHnTCtCg7EgnR2uZ0A346eJVj5IS7ao
	 iXytyj0IYtac2oyf284zcEL0a2hZs0KPggXUcuuv0wHeB4ZG4e+/VgmSykGNP5JLcX
	 LqFPUsj3V63z5L8lgad7dafuqF2JvGYROrXBJlmigde/xLMrm7dE4gTKS7gPdoR+oj
	 P9WUJcUgQzQag==
Date: Wed, 16 Dec 2026 13:44:51 +0000
To: Hans de Goede <hansg@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, Nikita Travkin <nikita@trvn.ru>
Subject: [PATCH] platform/arm64: acer-aspire1-ec: release connector node on teardown
Message-ID: <Em6K_PABrTqRtqfyBCi4eNNJlNckz2-m9SHPp_WE-_4mwGCgCkTKa6mjq8aXZafuarvpES-7FYLX66U8bskIGg7j9Q61rgvMgxGvtUi3kuU=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: d2a180fbaf4ee161bdc7b37316c58f9e93af900a
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

device_get_named_child_node() returns an owned firmware node reference.
The EC driver keeps it in the DRM bridge but only releases it if bridge
registration fails. A later IRQ request failure and normal device
removal therefore leak the connector node.

Register a managed put action before registering the bridge. Managed
resources unwind in reverse order, so the bridge is removed before its
node reference is released. An x86_64 KUnit reproducer runs the real
probe with a fake I2C adapter and forces the IRQ request to fail; the
connector reference count rises from 3 to 4 before this change and
stays at 3 after device teardown with the fix.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 2b3efb7c5151 ("platform: arm64: Add Acer Aspire 1 embedded controlle=
r driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/platform/arm64/acer-aspire1-ec.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/arm64/acer-aspire1-ec.c b/drivers/platform/ar=
m64/acer-aspire1-ec.c
index 501c62a096f81bee536cc74bf361c0aebee30973..acc4e583bca1ea1955902d52aa6=
91c2a5e6f56bb 100644
--- a/drivers/platform/arm64/acer-aspire1-ec.c
+++ b/drivers/platform/arm64/acer-aspire1-ec.c
@@ -443,6 +443,11 @@ static struct attribute *aspire_ec_attrs[] =3D {
 };
 ATTRIBUTE_GROUPS(aspire_ec);
=20
+static void aspire_ec_put_connector(void *data)
+{
+=09fwnode_handle_put(data);
+}
+
 static int aspire_ec_probe(struct i2c_client *client)
 {
 =09struct power_supply_config psy_cfg =3D {0};
@@ -496,16 +501,18 @@ static int aspire_ec_probe(struct i2c_client *client)
 =09/* External Type-C display attach reports */
 =09fwnode =3D device_get_named_child_node(dev, "connector");
 =09if (fwnode) {
+=09=09ret =3D devm_add_action_or_reset(dev, aspire_ec_put_connector, fwnod=
e);
+=09=09if (ret)
+=09=09=09return ret;
+
 =09=09INIT_WORK(&ec->work, aspire_ec_bridge_update_hpd_work);
 =09=09ec->bridge.of_node =3D to_of_node(fwnode);
 =09=09ec->bridge.ops =3D DRM_BRIDGE_OP_HPD;
 =09=09ec->bridge.type =3D DRM_MODE_CONNECTOR_USB;
=20
 =09=09ret =3D devm_drm_bridge_add(dev, &ec->bridge);
-=09=09if (ret) {
-=09=09=09fwnode_handle_put(fwnode);
+=09=09if (ret)
 =09=09=09return dev_err_probe(dev, ret, "Failed to register drm bridge\n")=
;
-=09=09}
=20
 =09=09ec->bridge_configured =3D true;
 =09}

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


