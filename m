Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308148;
	b=Ht5wIT1gn7zX4jE76XbwhCBm7fc3dojxDBTZlfe0GzM2RsJpvAOzn/Z+Dw02DW36McQ5
	 vOgOwP+6Zn7E9KMliSzq90hVYYIya9F8MTCnFvOpuAvKM+7rIh+4NGQKT7c3Y89S16ooV
	 ZTp3FrX/pmr09/CU5y+3LPOhNi7Im8uiNoZ866bQEW55LYsQQBLOWo+pnyr16Kk2nsb6j
	 wYcZ2hvokc/cHO2i+t4u0n1Y16bwennIFWbhUMKUvBRP5F3AnwuBC86v/Q6DW4VYhoFZh
	 Kc2Ktcto3+050v4oEJD4uQDtU1fowIIUEFNY5nkcUfyb/RVMiISRhAsMXDS33UvbwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308148;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=dQXnIEO2xB5XcuPmuIAb9g+9gy1oS3a7uy3c+rv3BbQ=;
	b=4CeuOY/hAajf9ZBABPPE7eJyFHtj3JJBcnt4kLzBHiLCFZ0pMwLTurG20YKL+TZrT825
	 XidX2bOlWQog2eh+o9Hh7uGItBQe3yYM1daEdwxAIvUWGZypic1Z3lB+nVTSYH2IhCICa
	 /Zj1/8YdPZGvTO3Gh6Fj8Z6Qm7M9n4pNva3rk3FPnZziVa5T4CngrGcEPi6foeLYRenSN
	 zPUxyM0BsJhE3ZhHSN5Pv5ZX3FfjG1n2MOUlsAnkrSS9BGG37moVJI8Lg3xwp4G77ytOZ
	 FvHoAa2s9Vi3Bg+S2JcTBS4bMkTmfj20T39BUybit2b5lJnltJFwR8ejxV3A5lGIXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SeScZyHU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC45606A32C
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC45606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SeScZyHU
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fe95097;
	Thu, 3 Dec 2026 22:29:01 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: luzmaximilian@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 1/2] platform/surface: dtx: Fix potential stale notifier on setup failure
Date: Thu,  3 Dec 2026 22:28:59 +0800
Message-Id: <20261203142900.917411-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23c4f074403a2kunm90b9f165abf3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTE5JVhoaSx9CGk4dQx8aGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=SeScZyHUOtMaiqRIH3ovHcMwoLc535qaBVrUtlwoo1DqLWE//Kyv/brlBY9j452jykKGc+J+B8nicBLux6Yj6lkxvflBYVRHrxEIPf46thVX0WayIERizHAQgjg8viAMChUYBUnoAbBFx5z4ZUSlk4/bNUD+rGkgzEzIQhXznRI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=dQXnIEO2xB5XcuPmuIAb9g+9gy1oS3a7uy3c+rv3BbQ=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A failed misc-device registration skips unregistering the notifier,
which can then access the freed device. A failed notifier registration
instead attempts an unnecessary unregister.

Unregister only after successful notifier registration. Cancel mode_work
on both failure paths, since a notifier can queue it before event
enabling fails.

Fixes: 1d609992832e ("platform/surface: Add DTX driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/platform/surface/surface_dtx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/surface/surface_dtx.c b/drivers/platform/surface/surface_dtx.c
index d6cd56970479..ea107119f7e7 100644
--- a/drivers/platform/surface/surface_dtx.c
+++ b/drivers/platform/surface/surface_dtx.c
@@ -1031,10 +1031,10 @@ static int sdtx_device_init(struct sdtx_device *ddev, struct device *dev,
 	sdtx_update_device_state(ddev, 0);
 	return 0;
 
-err_notif:
+err_mdev:
 	ssam_notifier_unregister(ddev->ctrl, &ddev->notif);
+err_notif:
 	cancel_delayed_work_sync(&ddev->mode_work);
-err_mdev:
 	input_unregister_device(ddev->mode_switch);
 	return status;
 }
-- 
2.43.0

