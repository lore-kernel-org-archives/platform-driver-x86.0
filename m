Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481853;
	b=L1Zsw9us4+Kt4PhJdvKc4QST6b7WASr8UUWpVejRJcnlYP2WRIpnAQq4iI+8dwzQD9Oe
	 7Qa69jWokqvl0aYyIS3bqps8JFmVvxbJl//Jewv57ffpUuH8MG/CedJ2dFuccGPdHM0iL
	 18Sh4UoOZ6vnNtfQXfD0XA5BlttpcUsn99wm31jf6CwrbwZfFo9yz4QpI83EjPRtJvrtI
	 cV+iwB0GMMap4as3xh38aY/P3Byi6NzFemAQziyWIq+YwrIoEwhOd9HJKUhrufSsFJ8ro
	 RUqPLsTz7UivXTsy6MMyz7GyvBhOlLXdarkiUWQ7i6nnhQ7Db9NSl6LphKicKPIkxJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DkIgDedDD8aJoiKdpyQGOQLH3o6lmf0ZZ7sMcy1jRnQ=;
	b=e68N6Q5MG95I0uClBKcXin8/AufrNN2qAR0D42vk0OxfI9qMn1WkA1/EtMeoWAPr7Mnl
	 3e0Ilcfp1DUXRxhdaZIiKN9m8CZWUxdBr6L+J5POyGjfIJ/Sf/ghJM1kNMY6rCxyrJenv
	 U80R3ftO+p0/0UU4KcOSFojd1Y2ZFDrQSV4INF7jAb1wSnFqNBNxImsERaYAoSTWa3c/J
	 gHbDCxai/h3bVk032xkar3DG9nCR9anwDOX66QYq5mEVlDVQ+pv1MBGa3BqK/YfzLgyNV
	 issUrBRGYgiLSzAC7C3noqWYhnco9JruhJFtS1JYr9j5ut95DfiF7K6lbjTQYITdYww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llR1HR0w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A48C606A31D;
	Thu, 17 Dec 2026 04:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llR1HR0w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797481852;
	b=WW2sC2km4MDuOR8ceA035lRwaiQ1CrCZ/zlhCnLSrHuAKkahBD3zHT2JwlL2G7hIfYNd
	 +pf+sv1eAwQOYgGHCAGUjlB6uXu5C7WUfSJrgKKo5u7UlvpBP4HXtKp5Ft9/o4n9OQckr
	 m0EGdQnqGcM7RcUApSw2VyIwRkXdc94zsAp4uFbfH4a/yNlhqPSCzNHbojP0LhKDcgzp2
	 2zI7JJi7m8Qk+JW2kKDUCk2rr745EbOfhaL2M8O6vyzTzoJgb1TeG6+cDam6quL6uqchB
	 aqVO2TDICCB6D8UwKK+UgMIA3Ni8auUJuvFKALm6gQntZBQelOQeUh7vUFQTY3shwHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797481852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DkIgDedDD8aJoiKdpyQGOQLH3o6lmf0ZZ7sMcy1jRnQ=;
	b=L6UNfKMd+lBDLhzFSrsGgd3m+1cJHdHzXXbR0f78LTderJZnKrTGBn52FceniXHqIkyE
	 u1Jr+IZAR2RiZjAQMwYCR93JsvuVp2Jw2xD8WnABxPHLj6bM2ZptOgoBXUsa3NoVzVgNV
	 t+oHyaV5o1oU7Mi9m9h6TsMnrjt4r9fTeX64cDI/lsyOSXJqRkUAD/Lf/ykB8QNNf1mRQ
	 X/WkSFrIAS3OG588yKgkuJzUWCGoDVzlUPiO6J8OJTIuqp8DQ3u8YyBexaaC6AtblPgQU
	 t1kND5H2Oj/TKOLw2et+q+FPZiInO2mdCNeiVs2SZ2OJWsOJdMtiUWCQciOG823Yc9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3DB751F00936;
	Thu, 17 Dec 2026 04:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481852;
	bh=DkIgDedDD8aJoiKdpyQGOQLH3o6lmf0ZZ7sMcy1jRnQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=llR1HR0wMEUCiiFbiUF5qVg0nHHKCIaUt1tQvwIzOiuY6+FSjmmXm94pQeQX5BldH
	 pIM2EdblFJI894L2d97U8p5BfUOJnSrBFf6CIZ4vDbFC8nGRhZYZ9ykQ3bmr9iNe3H
	 1Ehl80gpSn27VEdAGiFfuMN+EneRRWd9szhuMuNsgZZxm2+iTlUIfTir0/ZvuRgnU0
	 kwkTMACyAjjBJJb64WZOIDRPqGy564UC4PaJNHhKTxLbzotRYODmNM6C1yhN5OW5yK
	 L/AZAzXihaZbUSXqJtTnGR/C9v2yXBzfj99FZv9stjarjQw7S6M2hoQ4ZBBDVIlt5B
	 aeAexzVcaW7VA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2C0B54A3F;
	Thu, 17 Dec 2026 04:30:51 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 07:30:47 +0300
Subject: [PATCH] platform/x86: huawei-wmi: Fix charge thresholds on the
 MateBook 16s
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
Message-Id: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuErA2YoSrMVUoXOvmjWVRLBoog3
 r3Qd4B3cUM4Gme6OPD15sfOmbQjLtu8rxA3zsSpT6MmnaRsc6yQ92GQ6qeUQJXe1AzLpEN9cEf
 8CVQ//+3zdd8/ov35E2YAAAA=
X-Change-ID: 20261217-charge-mode-fix-cref-0d1ddeb715f4
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>, 
 Fuwei Xie <12313607@mail.sustech.edu.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797481851; l=4833;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=Z3a5sAbrmNf5rjQu7rs1TBkFEEacqk6RMg2dYq2zHp8=;
 b=kNHpp2Y+A2jsDgFecSThCv3OGkfZEjH44xJSGKzWAj4O0SiE1kYQwF543UKJAIm8sNsXrLb4N
 UVObwOC9Ap1Bmc7cguG1O6LcGxMGvDvhbsE777vaLRQij65I1nhbUa2
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com
Content-Transfer-Encoding: 8bit

From: Eren Özen <erenozen@protonmail.com>

Christoph tested commit bc1e05a16227 ("platform/x86: huawei-wmi: Set
battery charge thresholds through \SBCM") on a MateBook 16s (CREF-XX),
which also has \GBCM and \SBCM, and found two problems.

The driver writes 0/100 as 0/0 through \SBCM. That turns the limit off
on the MateBook 16 (CREM-WXX9), but not on the CREF-XX, where the
battery kept discharging on AC after 60/80. With 0/100 in charge mode 1,
both machines charge again, so write it as is and turn an end of 0 into
100.

On the CREF-XX, \GBCM reports mode 4 while the EC enforces the
thresholds set through \SBTT, so after the in-tree driver had set 60/80,
the driver reported 0/100. Read the thresholds only from \GBTT again.
This brings back stale values in one case: after an older kernel has
turned the limit off through \SBTT, both machines report the old
thresholds until the next write. The CREM-WXX9 is then in mode 4, which
ignores them.

Fixes: bc1e05a16227 ("platform/x86: huawei-wmi: Set battery charge thresholds through \SBCM")
Reported-by: Christoph Müllner <christophm30@gmail.com>
Closes: https://lore.kernel.org/all/CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
Ilpo, this fixes bc1e05a16227 in review-ilpo-next. Folding it into that
commit is fine with me.

Tested on the MateBook 16 (CREM-WXX9, BIOS 2.32) with the module built
for Fedora's 7.3.8, charger connected: 0/40 stopped charging at 61%,
and 0/100 made it charge again, also after \SBTT 0/0 had put the EC in
mode 4. "0 0" and "40 0" are written with an end of 100. After a reload
in mode 4, writes still go through \SBCM.

Christoph, could you test it on the CREF-XX?
---
 drivers/platform/x86/huawei-wmi.c | 38 ++++++++++----------------------------
 1 file changed, 10 insertions(+), 28 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index b1be08c94604..3bb2ccc62c91 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -400,15 +400,14 @@ static void huawei_wmi_kbd_backlight_setup(struct device *dev)
  * returns the charge mode, a parameter of unknown meaning and the two
  * thresholds in bytes 1 to 4, and \SBCM takes them in bytes 2 to 5.
  *
- * On the MateBook 16 (CREM-WXX9), the EC only enforces the end threshold
- * from \GBTT in charge modes 1 to 3, and 0/0 means no limit. \GBTT also
- * returns thresholds set through \SBCM, but not the other way round.
- * \SBTT 0/0 switches the EC to mode 4 ("smart charge"), which ignores the
- * thresholds, and a later \SBTT write does not always switch it back, so
- * write through \SBCM in mode 1 instead.
+ * On the MateBook 16 (CREM-WXX9), \SBTT 0/0 switches the EC to charge mode
+ * 4 ("smart charge"), which ignores the thresholds, and a later \SBTT write
+ * does not always switch it back, so write through \SBCM in mode 1 instead.
+ * \GBTT also returns thresholds set through \SBCM, so keep reading them from
+ * there. Don't use the mode for reading: the MateBook 16s (CREF-XX) reports
+ * mode 4 while the EC enforces the thresholds set through \SBTT.
  */
 #define HWMI_CHARGE_MODE_THRESHOLDS	1
-#define HWMI_CHARGE_MODE_PRESET_LAST	3
 
 struct hwmi_charge_mode {
 	u8 mode;
@@ -450,8 +449,9 @@ static int huawei_wmi_charge_mode_set(int start, int end)
 	if (err)
 		return err;
 
-	if (start == 0 && end == 100)
-		end = 0;
+	/* 0/0 keeps the old limit on the MateBook 16s, so write an end of 100. */
+	if (!end)
+		end = 100;
 
 	arg.values.mode = HWMI_CHARGE_MODE_THRESHOLDS;
 	arg.values.start = start;
@@ -465,24 +465,6 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	u8 ret[HWMI_BUF_SIZE];
 	int err, i, s, e;
 
-	if (huawei_wmi->charge_mode_available) {
-		struct hwmi_charge_mode values;
-
-		err = huawei_wmi_charge_mode_get(&values);
-		if (err)
-			return err;
-
-		/* The thresholds are not used in the other charge modes. */
-		if (values.mode < HWMI_CHARGE_MODE_THRESHOLDS ||
-		    values.mode > HWMI_CHARGE_MODE_PRESET_LAST) {
-			if (start)
-				*start = 0;
-			if (end)
-				*end = 100;
-			return 0;
-		}
-	}
-
 	err = huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
 	if (err)
 		return err;
@@ -494,7 +476,7 @@ static int huawei_wmi_battery_get(int *start, int *end)
 		e = ret[i];
 	} while (i > 2 && !ret[i--]);
 
-	/* A 0/0 pair means that charging is not limited. */
+	/* 0/0 is returned when no limit has been set. */
 	if (huawei_wmi->charge_mode_available && !s && !e)
 		e = 100;
 

---
base-commit: 14d4d49ed486d30fc4f54c22d04ec50f249d58e8
change-id: 20261217-charge-mode-fix-cref-0d1ddeb715f4

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


