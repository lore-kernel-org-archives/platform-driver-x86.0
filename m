Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613396;
	b=WRoIzvPxyU+6/A7wIghg/7Tqftnnm4tLpLhnH/1Drf57Ji3VBabhhB2PTR1l4rg8WIeW
	 C29JWj/HHT7QKZwlAhJHysm1PHlZFIuw18K31gFPls3pelYVUJx0Q8FY9Ywp19Y4K5o4s
	 XWPvGK7a8hApo4NRFb+vYcMposgNizdGUpnI1yKjYqG+dEdAmDE2oJRXBKi8qyXKe0usq
	 P7bGUv/kg+XuGt0A9+KT/YwCjBSoseE+Sn1yOg7krzv1SvfoP+RAQw8eWzMg4SMsiL2BX
	 O8dN0eRI/QmpCD7plOEE3W9nFMkLfNbMly99dxluTqhK5m5UgXUOYEykiaJNLzN2q3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613396;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=XbMAV6FnnncOfWJGq/lZRxrunGXewOdGAaQkpO4/h8I=;
	b=AaFgOX+xPxUDfLWe5YahNDm6yAFCw9+v+T5e+9CpQygGVmtE0AW8vDEcJHHxlAYQmljk
	 8vB8/lSIWxcof7XtNxq8VEXzzj2e67MZML/Kfkze5Y/udqbjASWBxxR2m7NMF26xQvgzS
	 nvjDUkzXwhvFlfsO5GGWyaa0EVJOAib8+83MPPdrh8OVKE525ei9GuScFR7wY9sSoQWWx
	 xufSGv3LVTR7DJj6Bs7h5zhDZMr/J5z2rjQpZB2LmE0t54SeibjoUgqCVGfHgf03jFhmL
	 W6hy0cy7to/97heHBRwFK6azMTycQYEC28cmVxdli3TVIUzkwZ2dnWj5lwlMv9E5Fnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NNVln2kb;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E64606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 03:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E64606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NNVln2kb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Xb
	MAV6FnnncOfWJGq/lZRxrunGXewOdGAaQkpO4/h8I=; b=NNVln2kbeVMk83Gd4t
	B6va7l+OCAz5gHF3RJ3IvtD6ZySj6oJHQJnjZ8plmDYag810v9wIwPKUQc7MSD/h
	m4Pd7vKfe4XTx9umX2KOWKaQTJJmre2XS3F5VqHKTSfWz+NALeVRX1koxjnTJW1S
	ZPrMtDykMp5gWRcYAsJ8HAMCs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3f_QAJRZrqz6gNw--.6364S2;
	Mon, 07 Dec 2026 11:16:18 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: luzmaximilian@gmail.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] platform/surface: aggregator: Free event entries on hot removal
Date: Mon,  7 Dec 2026 11:16:16 +0800
Message-Id: <20261207031616.3957371-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3f_QAJRZrqz6gNw--.6364S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4kZF47tF15ZF1rAFW8WFg_yoWkWrg_Ar
	48WF4kAr4DZF9YkrnYyw4agryFqF4Yqrs3ur1IqF13Xa4Yqa9IqF40vrWrZryjqF1ayFyf
	Gr4vyry3Cry3ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtGQ6DUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QKpGGsWJQIRQwAA3W

On hot removal, ssam_nf_refcount_disable_free() skips releasing
the entry when refcount drops to zero, making this a leak. Fix
this by gating only ssam_ssh_event_disable() on ec.

Fixes: 5c1e88b98c60 ("platform/surface: aggregator: Allow notifiers to avoid communication on unregistering")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/platform/surface/aggregator/controller.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/surface/aggregator/controller.c b/drivers/platform/surface/aggregator/controller.c
index 6a8430cb9cbf..e3fea9b9b154 100644
--- a/drivers/platform/surface/aggregator/controller.c
+++ b/drivers/platform/surface/aggregator/controller.c
@@ -2294,8 +2294,9 @@ static int ssam_nf_refcount_disable_free(struct ssam_controller *ctrl,
 			  id.instance);
 	}
 
-	if (ec && entry->refcount == 0) {
-		status = ssam_ssh_event_disable(ctrl, reg, id, flags);
+	if (entry->refcount == 0) {
+		if (ec)
+			status = ssam_ssh_event_disable(ctrl, reg, id, flags);
 		kfree(entry);
 	}
 
-- 
2.25.1

