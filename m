Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428730;
	b=O4X0YDP/0KmLJMcSNf4io8jxS1kwgIA30JVGzQXQjYj6kWDz2rkKcpWiyYoRz6lkfSAV
	 9tr1e4UcNBEgBqqxkfqs339WNKMUmxkaWLElmdtFEgWsHfG0zkH/ETXV4QitPrI48hHCd
	 NJYxGiXH8ZZSjFKmh7ricNhzlhMzBjuKS6fWqqHtecU1JPQ4g+2qbav0dMOaD1PvmSXoB
	 xHYbVxPK0wK3feey9iMaIGQs3xAi42sGZTCnJfpGZC7rmnWHYIFnH7D5ffSx1lT5F6fAY
	 AxYG1XD/z5ACuFMNlpsAnO09+WQFVSd81aMGZUiitj68GKuCIQxeMxPlgzp6EGaYkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428730;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XKTH5npkiIAHRQOgQr1wxp8DqxB8jgcOJtTZ0I0Zaps=;
	b=iVPaE7Uq5MhhzDonr2tsJ0GjF/5LQLZZxg1YrgFZXZMxqV93qoBH+SlgcRB7vmK+nce6
	 WegJowpyJxZ58oTJvj53mWim0RA54ZI5/jXR4+VfwnrfLVoxAL6Q/qzul71SPOytwfcnZ
	 eC4CO87RqelI90CwWqq8/jHnqA6APPV6SO0/oUVLhaaeGT/aT43a1twZ8XP9nOWbezY4X
	 yUndrjyvrJd8dzPiQrqs1Vw4HGmzDW9cyKPf95Gdab2b1vDxh1+E+ClUlPned292CIJNM
	 g2DQTzZBWtuDQ1o3ml11I/m5OndUSTbWXMO4GNFOyQbXIuLXyo/3W7gda4Ez0wSSbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=WKrRqaCg;
	arc=none smtp.remote-ip=31.44.14.18
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net [31.44.14.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F889606A320;
	Wed, 16 Dec 2026 13:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F889606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=WKrRqaCg
Received: from mail-nwsmtp-smtp-production-main-71 (mail-nwsmtp-smtp-production-main-71.yp-c.yandex.net)
	by forward502d.mail.yandex.net (postfix) with ESMTPS id 537C9C01B4;
	Wed, 16 Dec 2026 16:45:21 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-71 with ESMTPSA id IjZ1ngVYrSw0-VobngfIx;
	Wed, 16 Dec 2026 16:45:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797428720; bh=XKTH5npkiIAHRQOgQr1wxp8DqxB8jgcOJtTZ0I0Zaps=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=WKrRqaCgQwlViBQlkbKqCQiPjuWTQNF/3VK6xcssQ0PUTasPDgY/FUsQ2gt7CrRzj
	 +i5lNzzw6gpjPxl1Wcl4VvoyYiwFXmrJPju3DBGLkkt7pAZaaTs1vRTeBV3UVM5Rf3
	 P4OLqMthFn2RnGgSG37+zd74SIq32YBOixZSDWAk=
Authentication-Results: mail-nwsmtp-smtp-production-main-71; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v10 1/5] platform/x86: huawei-wmi: reorder probe and error cleanup
Date: Wed, 16 Dec 2026 16:42:07 +0300
Message-ID: <20261216134211.61142-2-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216134211.61142-1-denis@mfthesun.ru>
References: <20261216134211.61142-1-denis@mfthesun.ru>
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

From: Denis Yakovlev <mfthesun@vivaldi.net>

Initialize features before installing WMI input handlers and remove
installed handlers and initialized features when input setup fails.
Record whether HWMI_METHOD_GUID was present so the unwind path stays
consistent with what probe initialized. This keeps probe and remove
cleanup symmetrical in preparation for additional DRA-XX keyboard
features.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 34 +++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 59b3f7d9d..ac20ff53d 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -962,34 +962,50 @@ static const struct wmi_device_id huawei_wmi_events_id_table[] = {
 static int huawei_wmi_probe(struct platform_device *pdev)
 {
 	const struct wmi_device_id *guid = huawei_wmi_events_id_table;
+	bool has_method_guid = wmi_has_guid(HWMI_METHOD_GUID);
 	int err;
 
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
+	if (has_method_guid) {
+		mutex_init(&huawei_wmi->wmi_lock);
+
+		huawei_wmi_leds_setup(&pdev->dev);
+		huawei_wmi_kbd_backlight_setup(&pdev->dev);
+		huawei_wmi_fn_lock_setup(&pdev->dev);
+		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_debugfs_setup(&pdev->dev);
+	}
+
 	while (*guid->guid_string) {
 		if (wmi_has_guid(guid->guid_string)) {
 			err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
 			if (err) {
 				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-				return err;
+				goto err_input;
 			}
 		}
 
 		guid++;
 	}
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		mutex_init(&huawei_wmi->wmi_lock);
+	return 0;
 
-		huawei_wmi_leds_setup(&pdev->dev);
-		huawei_wmi_kbd_backlight_setup(&pdev->dev);
-		huawei_wmi_fn_lock_setup(&pdev->dev);
-		huawei_wmi_battery_setup(&pdev->dev);
-		huawei_wmi_debugfs_setup(&pdev->dev);
+err_input:
+	while (guid > huawei_wmi_events_id_table) {
+		guid--;
+		if (wmi_has_guid(guid->guid_string))
+			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
 	}
 
-	return 0;
+	if (has_method_guid) {
+		huawei_wmi_debugfs_exit(&pdev->dev);
+		huawei_wmi_battery_exit(&pdev->dev);
+		huawei_wmi_fn_lock_exit(&pdev->dev);
+	}
+
+	return err;
 }
 
 static void huawei_wmi_remove(struct platform_device *pdev)
-- 
2.53.0

