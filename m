Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829939;
	b=d5J+bQ7k/5ueq8IXnQNKjYTeivvlHy/+tfUJ3rbxfhxkeziqMjHYig3lQ2W7ARty1wcZ
	 nMTbSKxy4fV1wS88iL6gj3sQ3tHOOysxo/3MKO2/BMRypSbaB5XNepg8XqCXD3Gfg1xOt
	 EP4SBV239DZnIfziNjTKmTpD9BgWwujGpWUq6ybcjSNOWAl9N9whMdNVReeFt/+zL8SBG
	 7JMbHpriDfa9c3lmJPOrjVQDl4Dl/MSMZ6EnwqkgDPuUTcNLn3uNU2A34hzLCpCMvPJr0
	 WXFrY0E3Owd5bb2e1HrmBHONWIJBr2vtYLnBmmDOmyY9YRdQxsAH7fAZZEyIYF2ZYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829939;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=0ei1JKjWBKBZ+DKx99HTttthltAaDBr0bDblLsVPlRk=;
	b=QsNOtleXQA93JroGkjVIASENBglMESttB7YBVTcmRHnY6+v4ByqG4bCqOxT9BW0h9BQT
	 Uv0SEGb0q7cpqnAQmjjYRjynsGU4/9Ja9MryesInEobHaPwxrUvYKxwmk23v4zOI9Qjqp
	 3rPqpBfrW5a+DtgQYXLwYmXMCS/FTI6cYihLZbAK2drDLGCGIFD3ptPKV+H5n7W3C2QK6
	 gA4OCBjmb5n2+6oPjrAqpqLdL0rbO+/lUbDAiDtKriEY3wHhhuVXE3rbzyUY/14r6djlM
	 30boUWICfExtwyrCrecsmRtpXEOm7l5T+ivdyZe1gSPEaq97xsrGRjIJeQzh+CfDhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7CA606A333
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 05:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B7CA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S6;
	Mon, 21 Dec 2026 13:12:16 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Maximilian Luz <luzmaximilian@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: replace smp_mb__after_atomic()
 with smp_mb() after reinit_completion()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992657.3852368.7049441708810548403@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S6
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1rCry8ZrW3Ar4kWrWrGrg_yoW8Ar17pa
	y8G3y8tFs7Jr4Dtwn5Jw17Zw4ava98trW5Kr1ruw1DZ3s8J39Ivr1qkF15GFZ8CFyDJayj
	yw48Kw18K3W5A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPlb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17
	McIj6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	kIecxEwVAFwVW8WwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s02
	6c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jr
	v_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvE
	c7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67
	AKxVWxJVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZF
	pf9x07bFYLPUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_mb()` after `reinit_completion()` in `ssh_ptl_tx_wait_packet()` and `ssh_ptl_tx_wait_transfer()` (`drivers/platform/surface/aggregator/ssh_packet_layer.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/platform/surface/aggregator/ssh_packet_layer.c:1029`

```c
	reinit_completion(&ptl->tx.thread_cplt_pkt);

	/*
	 * Ensure completion is cleared before continuing to avoid lost update
	 * problems.
	 */
	smp_mb__after_atomic();

	return status;
}

static long ssh_ptl_tx_wait_transfer(struct ssh_ptl *ptl, long timeout)
{
```

Analysis:
LKMM violation in `drivers/platform/surface/aggregator/ssh_packet_layer.c:1029,1046` (`smp_mb__after_atomic()` after non-RMW `reinit_completion()`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/platform/surface/aggregator/ssh_packet_layer.c b/drivers/platform/surface/aggregator/ssh_packet_layer.c
--- a/drivers/platform/surface/aggregator/ssh_packet_layer.c
+++ b/drivers/platform/surface/aggregator/ssh_packet_layer.c
@@ -1026,7 +1026,7 @@
 	 * Ensure completion is cleared before continuing to avoid lost update
 	 * problems.
 	 */
-	smp_mb__after_atomic();
+	smp_mb();
 
 	return status;
 }
@@ -1043,7 +1043,7 @@
 	 * Ensure completion is cleared before continuing to avoid lost update
 	 * problems.
 	 */
-	smp_mb__after_atomic();
+	smp_mb();
 
 	return status;
 }

