Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829955;
	b=h2sBsou7uqFcFrINbRHwhio2NOReSda7RvYTWLRmbl5Mz4P4+peu6ecg4vCAfMh0yxP7
	 b6G9pbp3rq9QYnsjP2oYX8Ai8Lap6CuymXj3iNr/siu+SfDvZI1MRmh2Ko4+7iF8rXYKQ
	 Mo+5kK4n6NBj+eM0BgC4qE/asxv4faWutET48zTQi/Tb5OlpP63yybcl3Ls8hjmrUlUbh
	 vMwcxbywaP/gKH+e9k5S+GpZ0XRDe81DIxb6S2pCdg9yUgis94OWFaeChCidP2N9Ca7mt
	 CjJzLX+acsOeLEMQ4vRNq5uAS+/9TWeGqKW8CU+z4mPoq8ZhzlBBNj0AH9qvZhRoBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829955;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YzGIGBGyUuoMSPHa5Sh8CFmmKDPnwowEA4mCAmqi9ko=;
	b=eCG+8SZaX5wKttlP+BNw4Ctvayl8oBCOlZpe+OlBHbY3cDkMxgIr8vbJHe+bGIQ8R8kh
	 Zpc6pCrRy6IdOg9naNh/xNPEwO1LKoICppZbknkZQsIG+FJ1knYgKrPYWzH10Dv7cLHBS
	 P71NFpymH5Vx7nmXAK1EmSVphFFtTo6+7/MZTqsQSy28ogxGjSxnbbFQdLRi2pQr3yWlS
	 iH/jfNNb/TPY8hW4yBr5b+fRZ0DpI5mD6RaWgvbTQsRysSmw8m/FsQV1USULu349Sk/C8
	 RdOdWvcJOK98OtO6ohiJdA03p7T8E3amc6mzSjxnWJLV2m6brvr0Ehy/nEHeLps1BOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AAC606A33B
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 05:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AAC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S12;
	Mon, 21 Dec 2026 13:12:32 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Maximilian Luz <luzmaximilian@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: replace smp_mb__after_atomic()
 with smp_mb() in ssh_rtl_timeout_start()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992658.3852368.8433426108518342108@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S12
X-Coremail-Antispam: 1UD129KBjvJXoW7uF45JFyfAFyfZryfur47CFg_yoW8Ar15pF
	W8Kayvqr1fJrn5tw18G3yDZw4Ygws7t39Igw1F9w1xZ390gas3Zr1DCFy5Jr9xur1DXrW5
	ZFs5G34jgF45XFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__after_atomic()` with `smp_mb()` after `WRITE_ONCE(rqst->timestamp, timestamp)` in `drivers/platform/surface/aggregator/ssh_request_layer.c`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/platform/surface/aggregator/ssh_request_layer.c:462`

```c
	WRITE_ONCE(rqst->timestamp, timestamp);
	/*
	 * Ensure timestamp is set before starting the reaper. Paired with
	 * implicit barrier following check on ssh_request_get_expiration() in
	 * ssh_rtl_timeout_reap.
	 */
	smp_mb__after_atomic();

	ssh_rtl_timeout_reaper_mod(rtl, timestamp, timestamp + timeout);
}

static void ssh_rtl_complete(struct ssh_rtl *rtl,
			     const struct ssh_command *command,
```

Analysis:
LKMM combinator misbinding in `drivers/platform/surface/aggregator/ssh_request_layer.c:462` (`smp_mb__after_atomic()` after `WRITE_ONCE`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/platform/surface/aggregator/ssh_request_layer.c b/drivers/platform/surface/aggregator/ssh_request_layer.c
--- a/drivers/platform/surface/aggregator/ssh_request_layer.c
+++ b/drivers/platform/surface/aggregator/ssh_request_layer.c
@@ -459,7 +459,7 @@
 	 * implicit barrier following check on ssh_request_get_expiration() in
 	 * ssh_rtl_timeout_reap.
 	 */
-	smp_mb__after_atomic();
+	smp_mb();
 
 	ssh_rtl_timeout_reaper_mod(rtl, timestamp, timestamp + timeout);
 }

