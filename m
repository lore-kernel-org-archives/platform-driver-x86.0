Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308148;
	b=K+AV5HHJBBHqm3hfTSTrVeDd7qaMYODObuoRcDHOqwcHGPNXvKC1XChgzlokluUbE+0S
	 jCuYAffEM7+UD2dDv6Mwvesxm+a5x4xGFPD19Tvb2otuHVkxEuCViOxqRbJlvyUq2a27o
	 z4wEjTg/VaNW+ZlF5lYunE4e5W09gu9YNG5CJBXDG2RukVSelWxKmroUPm3UmCCybYjX3
	 KaDP8hH5ZKNwmUL730CHxOc8rhciD1HAfXHPpKDaP9vGsuPySLvAmubx2ytqKZ//BNXeT
	 OdBQznvm5a9Eop/ob8PLdZJ1NNwWtmY7YtWNdWubOg8r5xQPpbXAdrAviE7N8LoPBDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308148;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=MT6IYjdrFQ+NfXBy366X53oNtqjCZcUOSJHKfwu3DsE=;
	b=j26bDxXLzTKDyMX0f9JHUkbjSnfWDDW3iON0yC5aNRDppLdLkoWZSmz0REwykBhKeLh+
	 8sqKzJDgk7aC+tOh2zQCukJwW+WlXOHV8WEmlrHPiD/4wXGsXQm6SocX4ootDFHaaUpp3
	 zZ60OGmduWVVfSkF0x9+Hibkjoal+ACk+mE5GwFIxseXPnA1iosxDSWEq994z0OYzPjzT
	 bxs8SSezNDDBHxCdrAtJCHFArWpG9zdYptWZXIUjQB2kdjrMq5PbwCkqUhVgf57f8Af7w
	 Q/s3avGxIInlBMKiutWTf1OKs9FygIvCtS4wLfQHTO/NJHXm4ogUbIZj9sOfLreNwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PYm363cL;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151F7606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PYm363cL
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fe95098;
	Thu, 3 Dec 2026 22:29:02 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: luzmaximilian@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 2/2] platform/surface: dtx: Fix potential work requeue during removal
Date: Thu,  3 Dec 2026 22:29:00 +0800
Message-Id: <20261203142900.917411-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203142900.917411-1-202300460064@mail.sdu.edu.cn>
References: <20261203142900.917411-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23c4f097103a2kunm90b9f165abf5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0hOVhgeH0saSUhIQk4aTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=PYm363cLhMZ7GencsEfXv6bvPYysoE94xZtBEHEgqM+d/XkqMwCd/SHVI0++xZikm+LJIiPYyjAEzXkxbOv229d2F8jVqNhHif0w1VlzIsoHYJikPSDJFPvE+ZBVYwfVCw03IAtlU1eYrHbgHcBtwZPdfE8O3ICeblEQime6kik=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=MT6IYjdrFQ+NfXBy366X53oNtqjCZcUOSJHKfwu3DsE=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

state_work can queue mode_work after removal has already canceled it.
The newly queued work can then access the device or input device after
teardown.

Cancel state_work before mode_work so the producer is drained first.

Fixes: 1d609992832e ("platform/surface: Add DTX driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/platform/surface/surface_dtx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/surface/surface_dtx.c b/drivers/platform/surface/surface_dtx.c
index ea107119f7e7..090451b1fd89 100644
--- a/drivers/platform/surface/surface_dtx.c
+++ b/drivers/platform/surface/surface_dtx.c
@@ -1070,12 +1070,12 @@ static void sdtx_device_destroy(struct sdtx_device *ddev)
 	/* Disable notifiers, prevent new events from arriving. */
 	ssam_notifier_unregister(ddev->ctrl, &ddev->notif);
 
+	/* Stop state_work before it can schedule mode_work again. */
+	cancel_delayed_work_sync(&ddev->state_work);
+
 	/* Stop mode_work, prevent access to mode_switch. */
 	cancel_delayed_work_sync(&ddev->mode_work);
 
-	/* Stop state_work. */
-	cancel_delayed_work_sync(&ddev->state_work);
-
 	/* With mode_work canceled, we can unregister the mode_switch. */
 	input_unregister_device(ddev->mode_switch);
 
-- 
2.43.0

