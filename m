Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.174.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399256;
	b=FnmqMDiU9pXTxJRZIejaTamzLput3w5nAyZsBW4bkexPOiDAQ4JUk1EvLPkYIBT1oj7e
	 orENaENA1nRceoS7cxdBN64XBUCu1jVShwdoc9ZOEYg143or8+Lx5STGgK2eMOCQrVT54
	 H98LbSdDy4rMFP/4zCpFPEndhsu0dVLB/Cb0+1IuAJsIJpHuRMG61UVtj8pImQj2OQznx
	 QH9bHW182ce7hd3ou9caxF8BhMwmCnc4dgHYLw3n6OjhLUMM9P4xaVvMpppDUJfneCG3q
	 NqjYrciP4L8pX+fGC+GwgsCxt7TYnocPps5b9/W5631AHhTvhENdWgiFpX5fgPaSpRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399256;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VnnpR7FfyG/Gjgkw9RbY+3dYnj5Th4B5AOGw374cbUA=;
	b=TrT+B2+bsx4adyRf1vn+rbJdol4Fqks6xR3isc/mDJWJFh2bc5RpoY/+KGNx5wDsM/GL
	 /ytJUqG0n7lAGzabxCnLu5FZOZroTxTymVQXI18/W8upubyei3JCN5fZvCZRHR8x/kA3E
	 RGuR60lTin3zRwv3z+MSLM/e8P9PZrOmptg6GTcu2Jk0rRD1jhEVkSxluku/d+XPm4XJf
	 FEnLr9Xf/DJ9bxPvXWUFeD7Qy1Dc6XxuUvs2/u+OH9Qzu0TemtfWNXJoR+6zPE6SHF8X8
	 xD+EZmvfChxx0TzceSaR0VsYBWZD4IWncDbnCQKRJ/1luAHqanvfJGtCrNSOjyTch3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=VDswt92E;
	arc=none smtp.remote-ip=37.230.174.42
Received: from forward502a.mail.yandex.net (forward502a.mail.yandex.net [37.230.174.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E251606A31D;
	Wed, 16 Dec 2026 05:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E251606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=VDswt92E
Received: from mail-nwsmtp-smtp-production-main-60 (mail-nwsmtp-smtp-production-main-60.yp-c.yandex.net)
	by forward502a.mail.yandex.net (postfix) with ESMTPS id 3AD62809B4;
	Wed, 16 Dec 2026 08:34:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-60 with ESMTPSA id xXRBu5Ock8c0-UDzpEB5R;
	Wed, 16 Dec 2026 08:34:06 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399246; bh=VnnpR7FfyG/Gjgkw9RbY+3dYnj5Th4B5AOGw374cbUA=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=VDswt92EMGxTYxS5vzWHBCdwq1pekpHMquGt/mcPu8igPjg5qC7IUgC53DktM6nJZ
	 xmMxhkcAlNkWFi7pBm4IEkrHboGQnKdQf7cpFq4lBwG3Ya6jdr8FMMBXNL49hgMGJs
	 gNzPDUEVH1XHt1SWX7KfhA742C8trcznHsM6PwhM=
Authentication-Results: mail-nwsmtp-smtp-production-main-60; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v9 1/5] platform/x86: huawei-wmi: reorder probe and error cleanup
Date: Wed, 16 Dec 2026 08:30:49 +0300
Message-ID: <20261216053053.22756-2-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216053053.22756-1-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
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
This keeps probe and remove cleanup symmetrical in preparation for
additional DRA-XX keyboard features.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/huawei-wmi.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 96ee9a97c..ce11ddefa 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -899,28 +899,43 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		mutex_init(&huawei_wmi->wmi_lock);
+
+		huawei_wmi_leds_setup(&pdev->dev);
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
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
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

