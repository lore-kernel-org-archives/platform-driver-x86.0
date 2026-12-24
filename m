Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077560;
	b=YSVTsXGRiNFa/MO/j3e++TK1YQIHLWfe/eia42TBLsr62ZxPj0wTnFHo+xR7Zrw5Dfj9
	 ShowLFJ2f6Bch0vgw/yzq9J62Ss0ZJWzVMQld5uiWzYo3VtJxj1KJO6iOTuX9bePYmYsh
	 VTtfk4/bAS5NjJf6/eTMr2vQUqTtmuaWsidAOzuN8YWMwl3w6MhPHev8xDcixuLl8qO0+
	 6mmuR1IcAzfaC8WfY+ENZtU+rmlNOE5Ne3qDsLTxgsoISRkwKZiyfXWoDYkjIMDqxYw6B
	 6HjhQkRp20vfPB2MJEvZ2A3/EYMfJo2pEU7eeaBRCHY/VczTpePxJWT2bg6KZg3IXRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
	b=bKS5PP2Nc36GPTrDhW+EvYsMYjeC2/KNDZQb+z7EYOz0jdlIQ3s3Zkeg9ch8QRYJyywV
	 aw0NRwQaF4yPf575xFWYWGWPpq+N6k23cl9wZQqQzDjAhFQIN5DJl8E911vOQq+m+1BLL
	 kAvYEBGCPfL8kiZOm0mehO/ijsCBJ5wRKy4ct2XDTLcBFhDdvIMxGCGc8dU+5IvxoX2El
	 HQnTYKmeffZncGjv8VHhlCduXE/qWwbHPOEaqk5jJRefrNnAw2ibkscGSXtCb/RLNQnCF
	 dLinqa16EfT2HBcnCJGWXMR/7j1Z4/IpLQ218GXnAXSmMgyP87z8j4t/OpJWQKxLVNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqMBtet;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122C5606A338
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 01:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122C5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqMBtet
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1411532f8f.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077558; x=1798682358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
        b=YkqMBtettpXllP10M3YXIPIzpJBNllV60y4CWaR3UaughlTps1lv7tFU3tlUUquWu9
         o0eRsEUPRJ1hibBolLw2Z7ye6TuFV9KzJ6RHxsogJ9jbZIJi3jR6RAh04Mv/8AJBVo7M
         1W+R2xEm3+gbqG8gjbqmxg2do1jXbqdk7Y+H/hDOWL5KOTTL99N05N5hS8TeNyWvcvkK
         njDyBqH17dyRAn4GpDAHr3966sClo3F/biT4A3R9rPdpRd7P1hYebCyxu5d/hE0Hn/xP
         SIBHxoc3vp8wC3viQnUpk7dlDj76fM0noGCuVzEeZYdM5XQ5yDOVwH2f4aXOCsra0yJV
         b9sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077558; x=1798682358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=INaZXay+RpjsRN5hyuGs/1w6fnwSiZ30Txt3Zuv1pJA=;
        b=kRyK8BqJOhDELkqXMUcebYMT3YAMCjTJdI9sblW+q6QX2WxElyMWL4YulfH5zy6391
         +OEvE6IuPoAbpmfoBpQOi1Tvbe2PDbuTpaVzaXCXy1IZCNSY6MXV1Q73cEW15q63JO8J
         T5deYgGwog3oAyOe6ngl2ypWZaSyP7lb3sqtvh214IBBINrNwevJrsJqtAWsdj+KsopR
         5P7RoHsSs54Bdl/aZcsjHfk4eeAa9E/GHIL6Jbl2V5vdccy+HNkAhrVDijHkPN8TtdG/
         PBTa7S892uZOUskdBbFDc7rK0APetJNBeL89XTemgnVVDtytOJg+D1VtXw/wu2Lq13S7
         aKrA==
X-Forwarded-Encrypted: i=1; AL+hErHU8XEj5kvJDTqEivNp9w27poBLr+mQCVkQVwtbjkVb/3gmRwHLCwDkO42en9Ma1w3czsb5ATJ9cJ8to8F+b1NPQBRa@vger.kernel.org
X-Gm-Message-State: AB4q+uGTVJZsWaKEfQrmW4wYeoMk0IwICZou/TtHJkFQgMZ3I+ViFDhP
	CgeH0IukWVZ02ezAxrYgos8g2bW0J65RAHximH4e3S+n6MlhTYF2m2TybhtIIF6h
X-Gm-Gg: AZFdTZemHAKzO0vwPbOwVcNAfI0vD7EFjMudQ7YJufIM7jq+RiXurxG8C4r4j/j5lSn
	ZTFx2J9h7r5q/7xO/XZUOITbv5QTPyAQ6agVTAl3t9RU+98YkSp3Ph1TyNCj2tvOEZHW9oczoub
	Mv1tA5/tPbYzIvGgX2zm0HqBEwo+dE2P5+uMrul8a61w33mzFPKPp1NYUwmsJkfg5J5og1CzOFb
	7h94udBvCozhbcFFuTA9yGdLh7AwZ27lBA6Xo5jwpzPdMtKsnW5yBeP0dLIhkkdEPAWMHY4ngdp
	GCPl79/1rZ+S6gAlTHXWds5abhGm8BRF3Y4xmR6biY+LAsgOLKRpQp9EDXZiv2LRHJr+ofHiSD1
	T4vpeEvUFTC5mrBrTjgjfOjf7wAGvmBXrYreMJHsLL9uE2zK/O0kQgpa16bemzVLG+zPA9vCYxB
	4mPfvRQJo0EbRBC3DPRjLdurwHUxTgURuWfczVyER6ldTcsktyxYmolRrdb9IlpzsQdll75oSAp
	LKPYkWIWp+zR2140UZC1ksLOu+ozfuOACNa18CxbtSqScctEvmnoDYW0je5QrUV3AI305q6R7Hj
	WI3sR6x6/DoQ2423OvnbNlWYlDeyEYR8GY3vD51zCK9kGrjeVZ70HXXqdwRf2ejLxBI7orXOYWX
	3B2mEOurY37sVoMW6sTmmBQhnACYTvXA2w+o=
X-Received: by 2002:a05:6000:29da:b0:4f1:4e5f:a525 with SMTP id ffacd0b85a97d-4f14e5fa7ccmr1532241f8f.12.1798077558465;
        Wed, 23 Dec 2026 17:59:18 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:18 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Thu, 24 Dec 2026 02:59:10 +0100
Message-ID: <20261224015911.1697193-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
References: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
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

A failure to instantiate an additional peripheral currently tears
down working clients as well. This one-shot platform probe cannot
retry deferred GPIO dependencies. Let boards mark a GPIO interrupt
client as optional if its driver sets the IRQ trigger on request.
Release its GPIO on failure, including failure to map the IRQ,
and clear the failed slot. Avoid changing the trigger before the
client is registered.

The Yoga Book needs this for its headset detector, which depends
on a GPIO controller unrelated to its existing fuel gauge.

Sashiko highlighted the failure path. OpenAI Codex assisted
with implementation, testing and the commit message.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/core.c   | 32 +++++++++++++++++--
 .../x86-android-tablets/x86-android-tablets.h |  1 +
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/core.c b/drivers/platform/x86/x86-android-tablets/core.c
index 5cd200489..9f7dc08de 100644
--- a/drivers/platform/x86/x86-android-tablets/core.c
+++ b/drivers/platform/x86/x86-android-tablets/core.c
@@ -203,13 +203,29 @@ get_i2c_adap_by_pci_parent(const struct x86_i2c_client_info *client_info)
 }
 
 static __init int x86_instantiate_i2c_client(const struct x86_dev_info *dev_info,
-					     int idx)
+					     int idx, struct gpio_desc **gpio)
 {
 	const struct x86_i2c_client_info *client_info = &dev_info->i2c_client_info[idx];
 	struct i2c_board_info board_info = client_info->board_info;
 	struct i2c_adapter *adap;
 
-	board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	if (client_info->optional_gpio_irq) {
+		const struct x86_acpi_irq_data *irq = &client_info->irq_data;
+		int ret;
+
+		if (irq->type != X86_ACPI_IRQ_TYPE_GPIOINT)
+			return -EINVAL;
+
+		/* Leave trigger configuration to the requesting driver. */
+		ret = x86_android_tablet_get_gpiod(irq->chip, irq->index, irq->con_id,
+						   false, GPIOD_ASIS, gpio);
+		if (ret)
+			return ret;
+
+		board_info.irq = gpiod_to_irq(*gpio);
+	} else {
+		board_info.irq = x86_acpi_irq_helper_get(&client_info->irq_data);
+	}
 	if (board_info.irq < 0)
 		return board_info.irq;
 
@@ -543,7 +559,17 @@ static __init int x86_android_tablet_probe(struct platform_device *pdev)
 
 	i2c_client_count = dev_info->i2c_client_count;
 	for (i = 0; i < i2c_client_count; i++) {
-		ret = x86_instantiate_i2c_client(dev_info, i);
+		struct gpio_desc *gpio = NULL;
+
+		ret = x86_instantiate_i2c_client(dev_info, i, &gpio);
+		if (ret < 0 && dev_info->i2c_client_info[i].optional_gpio_irq) {
+			dev_warn(&pdev->dev, "skipping optional I2C client %s: %pe\n",
+				 dev_info->i2c_client_info[i].board_info.type, ERR_PTR(ret));
+			if (gpio)
+				devm_gpiod_put(&pdev->dev, gpio);
+			i2c_clients[i] = NULL;
+			continue;
+		}
 		if (ret < 0) {
 			x86_android_tablet_remove(pdev);
 			return ret;
diff --git a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
index 6e6534f8f..489ba68da 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
