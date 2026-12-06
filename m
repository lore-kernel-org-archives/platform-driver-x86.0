Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522179;
	b=U+TMn6IhrGlSwbV5c41eNmp5CnPV7xJRL5TpzqIQQIKA5VsK++ZCDiYm/5uExwm/qoHq
	 YBzmAGC0KzulAw4beMdmG0D62cRr4Kg0QBT+w7uVlsfjO7pU+WE+c2FWDEpukLqZA1c1X
	 1HHN9NNtgmZuxEccGCWro5dg3XHRB6dV8K7UulcB2RSnJi+S9kCKKTYK59v4pp6KsilLX
	 wge38AaZKKZkjcuvyO9nFCbvddAwjpU6IysFF3CvMQUV5vi43NquZ+rnjgbWl5mPsH/Sm
	 FEhI9SG3a7F6pS8U/9/mHSeUYeNXX2XJkfyRpBWbOk9aTi1cXookv9Od6j1cvbIKdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522179;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=4urX/aqY8VYH1TyeA3S+qtCjcKZbpbtL2Ksv+Vqvlnk=;
	b=UdCG9NYXtTuIiYxXBpN2e8gaAHk9l3ROaWZVs7K9+VVKXPHeuZUjyyb/ZPc0nyou883M
	 qT6LONN4RQRVKlsbxRk0aLdphddRBOiFt0a1aFYH9SRvTCA0iHJhI8eyZVEy2uLJ6y7NS
	 aK+Gr4VtGfkL0qMchTh61YzlIxjeuP6NBRq6VYxy+MmSG6rmu/N2zpT5pl4ufNvFidnJ6
	 SqZC4k6OtoaflDXCfJTgzW9Zun7XPdatwoZ8ywTIvABkpGrzk8j6TufqwzZVg7zKBrqkB
	 UYRVl9Iiyk2Yz1Z6sZ69SbpaT1nWhvL7e2nY/vmE1HnRVW1o6w7I5AP9g6e61SwDmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RmmNDKqU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C2D606A322;
	Sun,  6 Dec 2026 01:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RmmNDKqU
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb51470;
	Sun, 6 Dec 2026 09:56:14 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev
Cc: ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] platform/asus: asus-laptop: Use the GPS rfkill callback context
Date: Sun,  6 Dec 2026 09:56:12 +0800
Message-Id: <20261206015613.3417733-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
References: <20261206015613.3417733-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24910e98c03a2kunmf67466b699370
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGkxPVh8YSk8YSktDGEtOSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NCSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=RmmNDKqUkQcf3uGWUfPFAWnNCDga7NkL/nL6w/DbBxoz8sBDmmvEILT9xyUVrByDrc9rcj0Xqfqs3rPhCFNNujZzRhyXm8g+HGwunTSUlabBe+DWUvMc7S2u9bV5xXvhUZGf5XvG9csipm2jtclK0j1ZtwbAsqAywgRiEfu6VO8=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=4urX/aqY8VYH1TyeA3S+qtCjcKZbpbtL2Ksv+Vqvlnk=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

asus_rfkill_setup() passes struct asus_rfkill to rfkill_alloc(), but
asus_gps_rfkill_set() treats the callback data as struct asus_laptop.
This makes the GPS callback read the ACPI handle from the wrong address.

Retrieve the parent from struct asus_rfkill, as the other callbacks do.

Fixes: 774b06780be2 ("asus-laptop: control how BLED and WLED should be exposed")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/platform/asus/asus-laptop.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-laptop.c b/drivers/platform/asus/asus-laptop.c
index e4f20ab52..b45ae8d7e 100644
--- a/drivers/platform/asus/asus-laptop.c
+++ b/drivers/platform/asus/asus-laptop.c
@@ -1290,7 +1290,8 @@ static DEVICE_ATTR_RW(gps);
  */
 static int asus_gps_rfkill_set(void *data, bool blocked)
 {
-	struct asus_laptop *asus = data;
+	struct asus_rfkill *rfk = data;
+	struct asus_laptop *asus = rfk->asus;
 
 	return asus_gps_switch(asus, !blocked);
 }
-- 
2.53.0

