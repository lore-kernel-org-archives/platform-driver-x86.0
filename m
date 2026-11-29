Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942787;
	b=TWjiifAfrY5p2mlunXMX2ffI/GB35d2HD9hSjZ76KNnWBJhgygYVIdRGA+htlQ1Ihy/3
	 pQfDLfoNXl9ZV9wQ2Ky+kmwHzoh6GdqowvlTrOEJYfF6+cIi9DdS6XDmJ9NpPtZU11gIy
	 GpWSl9UKRjeMd4YsmuaE4r8ak/jS8L4UVre1Pgbg/PNUajBUI9XkKAxXjwZ40gbwdhp2t
	 Mr6c0B8dfdWPS735E1qN832TyW8CWOv4hMxh4iB57OwR/mxfQw+8tJU3PTqdrNPSoPIwi
	 pGbzWq1LR9h/JAoZeaQqcnrIfw4eDOX5KMw8dmj0yWog1WmmWLcVZkG54q2bcLANDLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942787;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3cHP/7LVF/nQ1jyRZjeIFdUnNB0yzsr9KX+xux9k52c=;
	b=QhXMH3fRZEYT5tmirtb9k0g4fw2YT/sanFsCKHFyoWuhdWTxG/RH+dr3mSl0ao5C2gYZ
	 zI5o5AtQ706wmvVisOFUBtnHUvr+aGdmSis0k1+OofzY/s7DS9Rb0Cp0LsM7aaNymaUKL
	 82tPxQ4ehFK3jnbwwDqJ7xRvUH0bwX7dzrFzTvriwyqH03DjsSKndytxbadgW2YpUpXQg
	 BWEtbHhlbsj2vbnojqz4xDqnt/2S4bH+sADiIclDlli2yMfX9q/TeeWCYdY0jmrj1rPKb
	 /CpQcEyAEe9U2tCt/gpz8/s2QKFHnZUFPk6IYAPmuQd4Lql7t/St6nnnCaaF1sGO1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=l6ebaC7M;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D68606A31C
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 08:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D68606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=l6ebaC7M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1795942783; x=1796201983;
	bh=3cHP/7LVF/nQ1jyRZjeIFdUnNB0yzsr9KX+xux9k52c=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=l6ebaC7MDNssSObcFnXIHvtUZV0fop/lVUD4F/61Mp34IddekDl6mW7BpLcihBC29
	 NJlPHv3x+AkzuYF6y2z/hnMGKtNyHCppP5QzOFbhKS8go0nmz1+VNz+khi37dl1HhQ
	 8BGbzJQL6fZFNZdMLDWmx/vmHqd7ByxsFKiOkQhJ84PB8nUWs9DoBHt1Eie0/FhPFU
	 WW1b4EzM7TPZdawVXp3avhEWHw/OVFmm9kn2Q5oQzrPb/cJ2dB7pAPI+cfM3UCxEAH
	 by2xW86ZLITsHZsGnhC0JkU9lm0/itb3ycMVSemd2FF7mp3qvw2UeaLEPUt3NIt+4t
	 cZBBnTGzgzClg==
Date: Sun, 29 Nov 2026 08:59:37 +0000
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans de Goede <hansg@kernel.org>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, Jakob Berg Jespersen <dev@berg.pm>, George Neacsu <geocausa@gmail.com>, Bryan O'Donoghue <bod@kernel.org>, German Pablo Lindo <germanpapulindez@gmail.com>, Simon Kruse <simon0x+git@proton.me>, Emfox Zhou <emfox@debian.org>, Haipeng Lin <jimmie.lin@gmail.com>, linux-media@vger.kernel.org, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5] media: i2c: ov13858: add regulator, clock and reset GPIO handling
Message-ID: <20261129085927.55133-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 4d1310f5bf4ac3caa3c9d8629cc23f54a5dcb5f5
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

The driver assumes the sensor is already powered when probe() reads its
chip ID. That holds where the rails and clock are ACPI power resources,
but not where an INT3472 companion device registers them as regulators, a
clock and a reset GPIO for the sensor driver to consume, which this
driver does not do.

Request the three supplies and the reset GPIO, and sequence them along
with the clock the driver already looks up, in runtime PM callbacks.

Tested-by: German Pablo Lindo <germanpapulindez@gmail.com>
Tested-by: Simon Kruse <simon0x+git@proton.me>
Tested-by: Emfox Zhou <emfox@debian.org>
Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (LCD 5G)
Signed-off-by: Sergey Lebedev <lsa.uz@pm.me>
---
Changes in v5:
- Assisted-by dropped, as offered in the v4 thread; see the note on tool
  use below. The code is v4's, rebased on media-committers next, with
  the same patch-id.
- Emfox Zhou's and Haipeng Lin's Tested-by from the v4 thread: a Surface
  Pro 8 (Tiger Lake, IPU6) and a Surface Pro 11 with Snapdragon, where
  George Neacsu's device tree series supplies the rails, clock and reset.
- the int3472 and ipu-bridge pieces this needs are in v7.4-rc1 now; the
  note below says so.
Link to v4: https://patch.msgid.link/20261016210246.58562-1-lsa.uz@pm.me

George's series builds on this patch. Its prerequisite-patch-id names
v4, which v5 matches:
https://lore.kernel.org/all/20261018-ov13858-x1e-v2-0-cd35434cfcfe@gmail.co=
m/

Changes in v4:
- runtime PM ops only, without the system sleep handlers that
  DEFINE_RUNTIME_DEV_PM_OPS() adds, as camera-sensor.rst asks. With them, a
  system suspend tried during a stream powered the sensor off before the
  IPU6 ISYS refused the suspend, and the stream stalled; now it goes on.
- German's and Simon's Tested-by from v3 kept: the change touches only
  system sleep, which neither reported testing. Simon's was not threaded
  under v3:
  https://lore.kernel.org/all/20261010142353.23707-1-simon0x+git@proton.me/
Link to v3: https://patch.msgid.link/20260831130312.26296-1-lsa.uz@pm.me

Changes in v3, from Sakari Ailus's review of v2:
- wrapped the one line over 80 columns
- dropped an unrelated hunk in ov13858_id_table. It was not deliberate: v2 =
was
  regenerated against mainline from a tree based on a distribution kernel, =
and
  that difference came along with it.
Link to v2: https://patch.msgid.link/20260831124352.86935-1-lsa.uz@pm.me

Changes in v2, from the review of v1:
- commit message cut down; the detail below
- dropped the comment on the supply names; it is a KAPI with int3472
- ARRAY_SIZE() directly instead of a local macro
- fsleep() instead of usleep_range()
- one function each for power on and off, used as the PM callbacks directly=
,
  instead of a pair of wrappers
- removed the now-useless dev_err() in the probe error path
- i declared inside its loop
Link to v1: https://patch.msgid.link/20260831100404.40463-1-lsa.uz@pm.me

Without the patch the first I2C transaction fails:

  ov13858 i2c-OVTID858:00: failed to find sensor: -5

The power sequence follows ov02c10: supplies, then clock, then release rese=
t,
and the reverse on the way down.

Measured on a Microsoft Surface Pro 11 for Business (Intel Lunar Lake, IPU7=
),
with the parts isolated one at a time:

  supplies enabled, clock enabled   sensor identifies, driver binds
  supplies enabled, clock left off  -EIO
  supplies left off, clock enabled  -EIO

so both are needed; a longer settling delay alone is not enough. Verified
across five module unload/load cycles with no probe failure, and again afte=
r
this rework, with the sensor streaming each time.

On that machine the dvdd rail is an INT3472 GPIO of type 0x08. Since
v7.4-rc1 int3472 registers it as a regulator, commit 34e31390a3b9
("platform/x86: int3472: support the POWER1 GPIO type"), and ipu-bridge has
the OVTID858 entry the camera also needs.

The same sensor on the Surface Pro 10 was made to work downstream by forcin=
g
the regulators on for the driver's lifetime, which the people who did it
called too broad for upstream. Runtime PM keeps them off while the sensor i=
s
idle instead.
Link: https://github.com/linux-surface/linux-surface/issues/2153

dovdd is not described on this machine, nor on the Surface Pro 8 and 9 it
was tested on, and resolves to a dummy regulator. It is listed because it i=
s
one of the three supplies these sensors normally take.

Tool use, per Documentation/process/generated-content.rst (Assisted-by
tags in commits were dropped in 7.4-rc1):

* My contributions to this series were prepared with Claude Code
  (claude-opus-5-5); work by others in it is their own.
* This replaces any Assisted-by tags in earlier versions.

 drivers/media/i2c/ov13858.c | 91 +++++++++++++++++++++++++++++++++++--
 1 file changed, 88 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/ov13858.c b/drivers/media/i2c/ov13858.c
index c086d529253..86e226726ba 100644
--- a/drivers/media/i2c/ov13858.c
+++ b/drivers/media/i2c/ov13858.c
@@ -3,9 +3,12 @@
=20
 #include <linux/acpi.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
 #include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
 #include <media/v4l2-event.h>
@@ -1034,9 +1037,17 @@ static const struct ov13858_mode supported_modes[] =
=3D {
 =09}
 };
=20
+static const char * const ov13858_supply_names[] =3D {
+=09"dovdd",=09/* Digital I/O power */
+=09"avdd",=09=09/* Analog power */
+=09"dvdd",=09=09/* Digital core power */
+};
+
 struct ov13858 {
 =09struct device *dev;
 =09struct clk *clk;
+=09struct regulator_bulk_data supplies[ARRAY_SIZE(ov13858_supply_names)];
+=09struct gpio_desc *reset_gpio;
=20
 =09struct v4l2_subdev sd;
 =09struct media_pad pad;
@@ -1706,6 +1717,54 @@ static void ov13858_free_controls(struct ov13858 *ov=
13858)
 =09mutex_destroy(&ov13858->mutex);
 }
=20
+static int ov13858_power_on(struct device *dev)
+{
+=09struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
+=09struct ov13858 *ov13858 =3D to_ov13858(sd);
+=09int ret;
+
+=09ret =3D regulator_bulk_enable(ARRAY_SIZE(ov13858_supply_names),
+=09=09=09=09    ov13858->supplies);
+=09if (ret) {
+=09=09dev_err(ov13858->dev, "failed to enable regulators: %d\n", ret);
+=09=09return ret;
+=09}
+
+=09ret =3D clk_prepare_enable(ov13858->clk);
+=09if (ret) {
+=09=09dev_err(ov13858->dev, "failed to enable clock: %d\n", ret);
+=09=09regulator_bulk_disable(ARRAY_SIZE(ov13858_supply_names), ov13858->su=
pplies);
+=09=09return ret;
+=09}
+
+=09if (ov13858->reset_gpio) {
+=09=09/* Hold reset for at least 1 ms on a back to back off-on */
+=09=09fsleep(1000);
+=09=09gpiod_set_value_cansleep(ov13858->reset_gpio, 0);
+=09}
+
+=09/* t4: 8192 XVCLK cycles after reset is released, before the first I2C =
*/
+=09fsleep(5000);
+
+=09return 0;
+}
+
+static int ov13858_power_off(struct device *dev)
+{
+=09struct v4l2_subdev *sd =3D dev_get_drvdata(dev);
+=09struct ov13858 *ov13858 =3D to_ov13858(sd);
+
+=09gpiod_set_value_cansleep(ov13858->reset_gpio, 1);
+=09regulator_bulk_disable(ARRAY_SIZE(ov13858_supply_names), ov13858->suppl=
ies);
+=09clk_disable_unprepare(ov13858->clk);
+
+=09return 0;
+}
+
+static const struct dev_pm_ops ov13858_pm_ops =3D {
+=09RUNTIME_PM_OPS(ov13858_power_off, ov13858_power_on, NULL)
+};
+
 static int ov13858_probe(struct i2c_client *client)
 {
 =09struct ov13858 *ov13858;
@@ -1729,14 +1788,34 @@ static int ov13858_probe(struct i2c_client *client)
 =09=09=09=09     "external clock %lu is not supported\n",
 =09=09=09=09     freq);
=20
+=09for (unsigned int i =3D 0; i < ARRAY_SIZE(ov13858_supply_names); i++)
+=09=09ov13858->supplies[i].supply =3D ov13858_supply_names[i];
+
+=09ret =3D devm_regulator_bulk_get(ov13858->dev, ARRAY_SIZE(ov13858_supply=
_names),
+=09=09=09=09      ov13858->supplies);
+=09if (ret)
+=09=09return dev_err_probe(ov13858->dev, ret,
+=09=09=09=09     "failed to get regulators\n");
+
+=09ov13858->reset_gpio =3D devm_gpiod_get_optional(ov13858->dev, "reset",
+=09=09=09=09=09=09      GPIOD_OUT_HIGH);
+=09if (IS_ERR(ov13858->reset_gpio))
+=09=09return dev_err_probe(ov13858->dev,
+=09=09=09=09     PTR_ERR(ov13858->reset_gpio),
+=09=09=09=09     "failed to get reset GPIO\n");
+
 =09/* Initialize subdev */
 =09v4l2_i2c_subdev_init(&ov13858->sd, client, &ov13858_subdev_ops);
=20
+=09ret =3D ov13858_power_on(ov13858->dev);
+=09if (ret)
+=09=09return ret;
+
 =09/* Check module identity */
 =09ret =3D ov13858_identify_module(ov13858);
 =09if (ret) {
 =09=09dev_err(ov13858->dev, "failed to find sensor: %d\n", ret);
-=09=09return ret;
+=09=09goto error_power_off;
 =09}
=20
 =09/* Set default mode to max resolution */
@@ -1744,7 +1823,7 @@ static int ov13858_probe(struct i2c_client *client)
=20
 =09ret =3D ov13858_init_controls(ov13858);
 =09if (ret)
-=09=09return ret;
+=09=09goto error_power_off;
=20
 =09/* Initialize subdev */
 =09ov13858->sd.internal_ops =3D &ov13858_internal_ops;
@@ -1780,7 +1859,9 @@ static int ov13858_probe(struct i2c_client *client)
=20
 error_handler_free:
 =09ov13858_free_controls(ov13858);
-=09dev_err(ov13858->dev, "%s failed:%d\n", __func__, ret);
+
+error_power_off:
+=09ov13858_power_off(ov13858->dev);
=20
 =09return ret;
 }
@@ -1795,6 +1876,9 @@ static void ov13858_remove(struct i2c_client *client)
 =09ov13858_free_controls(ov13858);
=20
 =09pm_runtime_disable(ov13858->dev);
+=09if (!pm_runtime_status_suspended(ov13858->dev))
+=09=09ov13858_power_off(ov13858->dev);
+=09pm_runtime_set_suspended(ov13858->dev);
 }
=20
 static const struct i2c_device_id ov13858_id_table[] =3D {
@@ -1817,6 +1901,7 @@ static struct i2c_driver ov13858_i2c_driver =3D {
 =09.driver =3D {
 =09=09.name =3D "ov13858",
 =09=09.acpi_match_table =3D ACPI_PTR(ov13858_acpi_ids),
+=09=09.pm =3D pm_ptr(&ov13858_pm_ops),
 =09},
 =09.probe =3D ov13858_probe,
 =09.remove =3D ov13858_remove,
--=20
2.54.0


