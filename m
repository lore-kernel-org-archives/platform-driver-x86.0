Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.182.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908255;
	b=idtJHySblqip8zxX+R1rBI0Zdd0GxvVq5ElnIhsh/WsoMPBU6aiDfftbid3qAWHabHta
	 lExuJZ8/f3lUyqXrrbehQ9HjjrKbyt2F99LExhBxWzXQKVOo9s46zDE4Rqb9HtovalTxz
	 6E0SSi6MQCP85WVfcJ3Hp+2QyMiYjYi+c+C7iAF+uLI+FdZAGM08DYxseMtWte4jfcxmr
	 QYVLqA+wwqRHABmMm72FtOkDk3dGkNE0Jpod2AOXvacvLk3Uw4rrli4j5AJlvFabcwQud
	 ng2/RReyc68j+f+dSAMfxOkCpPcee7QxE/RfxkvEpMmH//xHEdTk5aeb32FXN2R13wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908255;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=eYuiS9aTfc9oV4PeoQlU8v14wRjHq9n767coZ//bRyo=;
	b=2As1zxFTzatREFZ8jqEqCxUdK5vCe9JUNF1cLtPucADV+6n09BgeEgn6xN0DGfAFPnPB
	 0b04J+Aztk8QA3ZRALlHTWem8rgeUv8nydPT6IS1bcYBSvPaSp4u3r9LAH4RdNBWLZPAl
	 KnsUgeCN5vQ1ce1QwtnkeYn+NJqSs8bU9UWshVo+cc1lN5wYil0ZZyqd63M7jE5NpcYUr
	 bA4btk+i6WK/75DsIlDHY8yz3sJNFV0Iro6csManIRcphiBzBWEL0ZeEcVZK95Y6mn0Z6
	 Z4+o6FXcyjr4vJHYQRUYpbVkR7Ab7hjJ7uDu6ZT/bik6l4mofAEu2AhP6YP7TcIetug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=TqfT354U;
	arc=none smtp.remote-ip=87.98.182.191
Received: from 13.mo583.mail-out.ovh.net (13.mo583.mail-out.ovh.net [87.98.182.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5550D606A33F
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5550D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=TqfT354U
Received: from director8.ghost.mail-out.ovh.net (unknown [10.109.231.250])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlY3k3Z3Bz5x4V
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 13:10:42 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-tf6cn (unknown [10.110.164.244])
	by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E0891C016A;
	Thu, 10 Dec 2026 13:10:41 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.105])
	by ghost-submission-7ccd8bbbb6-tf6cn with ESMTPSA
	id VB+ANM6kGmuxlS4A4PxpTw:T4
	(envelope-from <filip.golas@3mdeb.com>); Thu, 10 Dec 2026 13:10:41 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-105G006ce6e6bfe-29b4-4664-9c14-98d04d55750b,
                    AD663B9FAB5E71DF863D96EEC03FBF91451632FD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v6 3/3] platform/x86: dasharo-acpi: Add EC fan curve support
Date: Thu, 10 Dec 2026 14:10:35 +0100
Message-ID: <20261210131035.1884261-4-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210131035.1884261-1-filip.golas@3mdeb.com>
References: <20261210131035.1884261-1-filip.golas@3mdeb.com>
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
x-ovh-tracer-id: 11876555168634826735
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGpnO3+Lj4O7zZWoltPjTsg/2eAUlIHvXIHNtMV/nJVEZ3SEwmW+v6rLYVes+V7QvMdnoQr17DnR33+FCZvF+sEgLpgVFJ2F6zae3Pzm+aJT5P4JItN4Ht0Drf5zlKzOIW9XZNfTMiuHmoosriA0hhKbRSXJha+15ME5y3UoyWjMb6H4BdFavU88BTD2GK/72AAQ7VEMgUZXjUSGI6p6uY0Ji4dRaL2vFuO+Ny+YrvJ8uYgjshEWuO8lb4mJ/U6bBuipN986JkZAUsu9vy6aAK/72C5VXkmXlCpFD6Xj6d4y/LelWq4uhfXLR5c/N1Rdot3Icy/QaE3oVcnXSqHk7qsHmM8CeX/6lVmwxuCIFwvwtzm1p4/vpW+x2hQGZh9MoeOkG0Wbk88AVz0x2Gm21J0nDxfklgMwyGbjKy9CIiiuDHhU8rt7fFqQNU5thGNVysNxifHUWDf9KdSU64oN8aAXf0D4FJRySa8XdCXOSxw1v4Skstw0eJ3UlRhHqAsNHlf29PuvlAcsKire5zC30yVD8um0cEmILe0ORi+xlbJ0Cpjv5NZ0Le+coZg3V0tOMasW4j/xX9pFv1lh3+9npcMqxW1qoel4hNHensokI4Ww1xnCW1qfah8t2QpSuQp7EaO/uzjKqGR2qUDD8Bm5rPx0NsW4v0BbNqpMB2Nh6s1OQ
DKIM-Signature: a=rsa-sha256; bh=eYuiS9aTfc9oV4PeoQlU8v14wRjHq9n767coZ//bRyo=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796908242; v=1;
 b=TqfT354UKtlgmOY3vZwFZT0wIKC6bF2uT8ish1d+BZsMrOMli7sCPcs9oBnKghxxRpKUN8Cy
 MQX5Hiz+G8fg25EZWhTcx1AMO7UaF/gtozjnCfoWL1h3Nqc+/IoE/yVnR1dcP/mv/PZnz4Bx5H7
 0hZ/GohOc9c+6roHPZe8SBl2Gy+XMiHZBFM+6Y7WTXLDsMWyGd/PGfgPdZuxhpmplyRb0hZDP4W
 Lv4A+rqvPyf7VBFg1HY++6aJO2zr7VWzQ3fXthKXgKhaqSfXCAhuxKj0qv1ktXt4q4+n3yaqhEj
 ZK8afaIFTMv6gnrSNColvlj12rrpimwjnoA5Y0uAaMT5Q==

Expose the four-point fan curve run by the EC as pwmN_auto_pointM_temp
and pwmN_auto_pointM_pwm, so that userspace can read and change it.
The EC validates the curve on every write and keeps running the
previous one if the new curve is invalid.

On shutdown, ask the firmware to store the current curve, so that it is
restored on the next boot.

Fan curve control is only exposed for fans on which the firmware reports
support for it.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
Changes in v2:
- Make the curve point attributes static, so DASHARO_POINT_ATTRS()
  does not define 16 global symbols.
- Reject negative fan curve temperatures before converting them to
  degrees, which can round to positive.
- Use DIV_ROUND_CLOSEST_ULL() for showing curve PWM instead of
  DIV_ROUND_CLOSEST(), so it links on 32-bit x86.
- Setting a curve point stages it, applying it is a separate ACPI call.
  Add a mutex to prevent staging more changes before the first set is
  applied.
- Use dasharo_fan_channel to find correct channel for DASHARO_FEATURE_FAN_POINTS.
- SFCS now takes no arguments and saves all fans. The Dasharo dev
  build previously was accepting and ignoring the argument.

Changes in v3:
- Fix inconsistent use of parentheses in DASHARO_POINT_ATTRS macro
- Create curve point attributes for all 24 PWM channels
- Use DIV_ROUND_CLOSEST for temperature unit conversion
- Use hwmon_lock instead of a private mutex

Changes in v4:
- Remove variable that became unused in v3 in dasharo_probe
- Fix incomplete creation of point attributes for PWM channels 3-24
- Fix possible overflows in curve_point_temp_store after using DIV_ROUND_CLOSEST

Changes in v5:
- Explicitly include sysfs.h, math.h and limits.h
- Keep call and error handling together in dasharo_curve_point_call

Changes in v6:
- Use hwmon_lock in dasharo_shutdown() so SFCS waits
  for curve point writes to finish
---
 drivers/platform/x86/dasharo-acpi.c | 242 +++++++++++++++++++++++++++-
 1 file changed, 238 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index 9ccbc2f62c66..8ba65a724bf6 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -5,9 +5,14 @@
 
 #include <linux/acpi.h>
 #include <linux/array_size.h>
+#include <linux/hwmon-sysfs.h>
 #include <linux/hwmon.h>
+#include <linux/kstrtox.h>
+#include <linux/limits.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/units.h>
 
@@ -78,6 +83,7 @@ struct dasharo_capability {
 
 struct dasharo_data {
 	struct platform_device *pdev;
+	struct device *hwmon;
 	int caps_found[DASHARO_FEATURE_MAX];
 	struct dasharo_capability capabilities[DASHARO_FEATURE_MAX][MAX_CAPS_PER_FEAT];
 };
@@ -406,6 +412,218 @@ static const struct hwmon_chip_info dasharo_hwmon_chip_info = {
 	.info = dasharo_hwmon_info,
 };
 
+static int dasharo_curve_point_call(struct dasharo_data *data, int pwm_channel, const char *method,
+				    const u64 *args, unsigned int n_args, u64 *ret)
+{
+	int channel;
+
+	channel = dasharo_fan_channel(data, DASHARO_FEATURE_FAN_POINTS, pwm_channel);
+	if (channel < 0)
+		return channel;
+
+	return dasharo_call(data, method, DASHARO_FEATURE_FAN_POINTS, channel, args, n_args, ret);
+}
+
+static int dasharo_curve_point_store(struct dasharo_data *data, int channel, const char *method,
+				     unsigned int point, u64 value)
+{
+	u64 args[2] = { point, value };
+	u64 ret;
+	int err;
+
+	// set of temp/duty
+	err = dasharo_curve_point_call(data, channel, method, args, 2, &ret);
+	if (err)
+		return err;
+	if (ret)
+		return -EPERM;
+
+	// commit
+	err = dasharo_curve_point_call(data, channel, "CFCV", NULL, 0, &ret);
+	if (err)
+		return err;
+
+	// The EC rejected the curve
+	return ret ? -EINVAL : 0;
+}
+
+static ssize_t curve_point_temp_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	u64 point = sattr->index;
+	u64 val;
+	int err;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_call(data, sattr->nr, "GFPT", &point, 1, &val);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%llu\n", val * MILLIDEGREE_PER_DEGREE);
+}
+
+static ssize_t curve_point_temp_store(struct device *dev, struct device_attribute *attr,
+				      const char *buf, size_t count)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	long val;
+	int err;
+
+	err = kstrtol(buf, 10, &val);
+	if (err)
+		return err;
+
+	if (val < 0 || val > U8_MAX * MILLIDEGREE_PER_DEGREE)
+		return -EINVAL;
+
+	val = DIV_ROUND_CLOSEST(val, MILLIDEGREE_PER_DEGREE);
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_store(data, sattr->nr, "SFPT", sattr->index, val);
+	return err ?: count;
+}
+
+static ssize_t curve_point_pwm_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	u64 point = sattr->index;
+	u64 val;
+	int err;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_call(data, sattr->nr, "GFPD", &point, 1, &val);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%llu\n", DIV_ROUND_CLOSEST_ULL(val * 255, 100));
+}
+
+static ssize_t curve_point_pwm_store(struct device *dev, struct device_attribute *attr,
+				     const char *buf, size_t count)
+{
+	struct sensor_device_attribute_2 *sattr = to_sensor_dev_attr_2(attr);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	long val;
+	int err;
+
+	err = kstrtol(buf, 10, &val);
+	if (err)
+		return err;
+
+	if (val < 0 || val > 255)
+		return -EINVAL;
+
+	guard(hwmon_lock)(dev);
+
+	err = dasharo_curve_point_store(data, sattr->nr, "SFPD", sattr->index,
+					DIV_ROUND_CLOSEST(val * 100, 255));
+	return err ?: count;
+}
+
+#define DASHARO_POINT_ATTR(ch, pt) \
+	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_temp, curve_point_temp, \
+				       (ch) - 1, (pt) - 1); \
+	static SENSOR_DEVICE_ATTR_2_RW(pwm##ch##_auto_point##pt##_pwm, curve_point_pwm, \
+				       (ch) - 1, (pt) - 1)
+
+#define DASHARO_POINT_ATTR_PTRS(ch, pt) \
+	&sensor_dev_attr_pwm##ch##_auto_point##pt##_temp.dev_attr.attr, \
+	&sensor_dev_attr_pwm##ch##_auto_point##pt##_pwm.dev_attr.attr
+
+#define DASHARO_POINT_ATTRS(ch) \
+	DASHARO_POINT_ATTR(ch, 1); \
+	DASHARO_POINT_ATTR(ch, 2); \
+	DASHARO_POINT_ATTR(ch, 3); \
+	DASHARO_POINT_ATTR(ch, 4)
+
+#define DASHARO_CHANNEL_PTRS(ch) \
+	DASHARO_POINT_ATTR_PTRS(ch, 1), \
+	DASHARO_POINT_ATTR_PTRS(ch, 2), \
+	DASHARO_POINT_ATTR_PTRS(ch, 3), \
+	DASHARO_POINT_ATTR_PTRS(ch, 4)
+
+DASHARO_POINT_ATTRS(1);
+DASHARO_POINT_ATTRS(2);
+DASHARO_POINT_ATTRS(3);
+DASHARO_POINT_ATTRS(4);
+DASHARO_POINT_ATTRS(5);
+DASHARO_POINT_ATTRS(6);
+DASHARO_POINT_ATTRS(7);
+DASHARO_POINT_ATTRS(8);
+DASHARO_POINT_ATTRS(9);
+DASHARO_POINT_ATTRS(10);
+DASHARO_POINT_ATTRS(11);
+DASHARO_POINT_ATTRS(12);
+DASHARO_POINT_ATTRS(13);
+DASHARO_POINT_ATTRS(14);
+DASHARO_POINT_ATTRS(15);
+DASHARO_POINT_ATTRS(16);
+DASHARO_POINT_ATTRS(17);
+DASHARO_POINT_ATTRS(18);
+DASHARO_POINT_ATTRS(19);
+DASHARO_POINT_ATTRS(20);
+DASHARO_POINT_ATTRS(21);
+DASHARO_POINT_ATTRS(22);
+DASHARO_POINT_ATTRS(23);
+DASHARO_POINT_ATTRS(24);
+
+static struct attribute *dasharo_point_attrs[] = {
+	DASHARO_CHANNEL_PTRS(1),
+	DASHARO_CHANNEL_PTRS(2),
+	DASHARO_CHANNEL_PTRS(3),
+	DASHARO_CHANNEL_PTRS(4),
+	DASHARO_CHANNEL_PTRS(5),
+	DASHARO_CHANNEL_PTRS(6),
+	DASHARO_CHANNEL_PTRS(7),
+	DASHARO_CHANNEL_PTRS(8),
+	DASHARO_CHANNEL_PTRS(9),
+	DASHARO_CHANNEL_PTRS(10),
+	DASHARO_CHANNEL_PTRS(11),
+	DASHARO_CHANNEL_PTRS(12),
+	DASHARO_CHANNEL_PTRS(13),
+	DASHARO_CHANNEL_PTRS(14),
+	DASHARO_CHANNEL_PTRS(15),
+	DASHARO_CHANNEL_PTRS(16),
+	DASHARO_CHANNEL_PTRS(17),
+	DASHARO_CHANNEL_PTRS(18),
+	DASHARO_CHANNEL_PTRS(19),
+	DASHARO_CHANNEL_PTRS(20),
+	DASHARO_CHANNEL_PTRS(21),
+	DASHARO_CHANNEL_PTRS(22),
+	DASHARO_CHANNEL_PTRS(23),
+	DASHARO_CHANNEL_PTRS(24),
+	NULL
+};
+
+static umode_t dasharo_curve_point_is_visible(struct kobject *kobj, struct attribute *attr, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct dasharo_data *data = dev_get_drvdata(dev);
+	struct device_attribute *dattr = container_of(attr, struct device_attribute, attr);
+	int channel = to_sensor_dev_attr_2(dattr)->nr;
+
+	if (dasharo_fan_channel(data, DASHARO_FEATURE_FAN_POINTS, channel) < 0)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group dasharo_point_group = {
+	.attrs = dasharo_point_attrs,
+	.is_visible = dasharo_curve_point_is_visible,
+};
+
+static const struct attribute_group *dasharo_groups[] = {
+	&dasharo_point_group,
+	NULL
+};
+
 static void dasharo_fill_feature_caps(struct dasharo_data *data, enum dasharo_feature feat)
 {
 	struct dasharo_capability *cap;
@@ -435,20 +653,35 @@ static void dasharo_fill_feature_caps(struct dasharo_data *data, enum dasharo_fe
 static int dasharo_probe(struct platform_device *pdev)
 {
 	struct dasharo_data *data;
-	struct device *hwmon;
 
 	data = devm_kzalloc_obj(&pdev->dev, *data);
 	if (!data)
 		return -ENOMEM;
 	data->pdev = pdev;
+	platform_set_drvdata(pdev, data);
 
 	for (unsigned int i = 0; i < DASHARO_FEATURE_MAX; ++i)
 		dasharo_fill_feature_caps(data, i);
 
-	hwmon = devm_hwmon_device_register_with_info(&pdev->dev, "dasharo_acpi", data,
-						     &dasharo_hwmon_chip_info, NULL);
+	data->hwmon = devm_hwmon_device_register_with_info(&pdev->dev, "dasharo_acpi", data,
+							   &dasharo_hwmon_chip_info,
+							   dasharo_groups);
+
+	return PTR_ERR_OR_ZERO(data->hwmon);
+}
+
+static void dasharo_shutdown(struct platform_device *pdev)
+{
+	struct dasharo_data *data = platform_get_drvdata(pdev);
+	u64 ret;
+
+	if (!data->caps_found[DASHARO_FEATURE_FAN_POINTS])
+		return;
+
+	guard(hwmon_lock)(data->hwmon);
 
-	return PTR_ERR_OR_ZERO(hwmon);
+	/* Let the firmware persist the fan curve the EC runs */
+	acpi_evaluate_integer(ACPI_HANDLE(&pdev->dev), "SFCS", NULL, &ret);
 }
 
 static const struct acpi_device_id dasharo_device_ids[] = {
@@ -463,6 +696,7 @@ static struct platform_driver dasharo_driver = {
 		.acpi_match_table = dasharo_device_ids,
 	},
 	.probe = dasharo_probe,
+	.shutdown = dasharo_shutdown,
 };
 module_platform_driver(dasharo_driver);
 
-- 
2.56.1

