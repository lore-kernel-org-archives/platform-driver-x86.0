Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148065;
	b=aGJwu5vSkQP6Qus6CCGOEvCgja5Odvqu51aXs0Fa2B1X829VbVh/E0tzreqI2FpuqnH2
	 u+qyNSrUBk11srRkjYFncsAAmFsnESLez03HsViQmyG6asUfKdPIUBYzji0IfP2v/IQH8
	 l/FAguhoiVL76+KtP5TfnEK0pIvmIpetPctZDhnFzRdTgpzaiW4bgvYZg00/rm7oOHazz
	 vpbnoyj6hqc/I+lKbbFfR0J6ufEys0dGER94edH8BTxzqLqHNcMyweziwptpiPi4Jkheo
	 srxzu7PfGKgn13gLt1dNaBq/8ZBIGOwWV8Aazapv9HGNWa/78wAyLtTw31BA4J9sUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
	b=dlfMvgie2pl/B0xfOpy4gFZIwLLZDYZkGaIX9wyP3YvfRMp8X8yZ6KrR8s/FAwcavHny
	 hdshDIALU+rLKOmZxDxEdWz51eHLWzNgW7Ecf67vCBfnF74YWlfqkrS6BbpnQ4G1b+Cx9
	 g6awHAnfcsOy+T/yu5wkae+7fePG4OT+q6KTq8qDnJqTE5Yra9F/WFRRdIDNLQR4J8LGE
	 pgZeOiYWjDVgE19ESlOWyha5jgQOr2afC9K6/2OcMvsJo/tM1OZaHYKW10KiWl+KGPstH
	 5xsow1IKYDnZdMPXaxK0bjXc6V9skz9KLpNwNJpuxbJTeO0RtNX809sbD3m9nD8EneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657B4606A334
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 21:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657B4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqlykiWq
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1106409f8f.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 13:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148062; x=1798752862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=gqlykiWq54o+q41UCDy42EerpC3b2a7+3DDOj7GMj5T+aymxDBVo/H0ORvjyFrUBvn
         Q4/xCGGURuzTjNyNXd2YmFiOmJfUnT6Q07XgkztGJZzABYY+lY7MNDPiT13Sw7PbzsyE
         kh1vqQ+jEUv6x0cC6Mil6JF6Mcl3y+AOzP6YQzezlmoqetQNt8XSOZYxaqDzAFub0QPz
         bxdJEchAHQ7lw8gjQ9Hv37WbVkkfwNQGxQWj8gpUK1bVSqsAK/PWId5Zpoi+Qk9Cw9Zs
         /lXBkIz/svyLw7M0DCL/Yu+KoG8rU43+vvSuYBCmwly/YMqvCY0VfENUzILZh5XEb4f+
         Wg+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148062; x=1798752862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yENSqWIkoS4qGs9vtfz2kmvIL1J3umGelvoekbvYr3o=;
        b=OF8/Sjptth4SyYg0oneX+3dc2Kuxuc7nqW9lVZhlBcKXj2Ky79Viv53EN6x/terbG9
         uhhJwtI/0YseStpdXO26jPjA5CMyESBxrNUmVV4S22xlhJ6jU6QFTDJ10OwWx3/93Ivf
         IaUkVZsNJbesN+Y2gt+93kb6SN0ml5m8J0qjJT/RWODbjiAjrCox/MMnABJ+2inVXDv5
         16SkyrUUY7byrcnTvtefLkIhkLZg2wxw35nXA7nlVffcs32uYgyrQAuMmwytQ73eMgYj
         MrDU+WzIA1MC4lgwUz6j66Zu+RZTwAL7nJPaGUYUPi7ZgR+33Pj6un+mQLon2NgL6txS
         yaTA==
X-Forwarded-Encrypted: i=1; AL+hErE6SFJUsxznIiOZWpN1P+UuFeq6OpMIAF+LX3IxBfMx/zt/epI+tkoDVSW9an5py5tPZjFFzBC+JDC0Un5++k6DLUQH@vger.kernel.org
X-Gm-Message-State: AB4q+uHlV6FNQRbyNFNonCECwefU75NnAscwB3APlUANMANwHhscRch/
	tbMQX+/mMmzbo6SloAJBFWgbAGXgKpB+k+XcFDDGBYMfgY/SVgeK54B2
X-Gm-Gg: AZFdTZdFw8rkOAJrqsRoC2N8cBideeWrm9atCGxHlIcDy4k5KNOBCJ9lmFSgJONRtf6
	oKi6Lskp7YOhuKEYxN6E7AoJpbXvoAfKmsq6o/OuemvXbMgGzrj3Z5GuoFkQ2NO/3Y9ZgN37aEB
	n06Y9dWA3rM1jCf2wUN9/YwMFSXhTMFX3egK2jsNgeQQVaElQeFjSGcj9t6RKtX0N9ElJ3jGOxO
	zBMXaItvFhILpAX5i4++eJ+lAphnd2e7yCjA5QK6bQ59VyAuYLIcU0oD+giUV3V6GIu94plW8G7
	QdoySlD4WcFc06isirAPQ0RIujmwonRZz96D1nbz726NaYJ40fZ4zEkA2QHFAqasSHnpFszE9Mz
	ar6pKfO5VSk/HsPkmybJeTX4HE62fjT5all5qv68Fy+h7FvRkAKZ86b12unOzUphjjrFaOZrChW
	Cl9KGGAt5QB/qNKx3i6HEYgPBgGnb2eD4prpUkLrXQ1FblrWbD9Ql6tSULqLFvaeM08RX4YycTl
	4iFEC5gZEwJLBA+p/NZFm6Ux9aPa4DwIPAG2nDxPQPd8ukLhVdhdCEzGRuSV9NtvF7rWDTeR1wu
	cJ5k68HzBU9We3zPMzwPoz6z7njmdrvbjUAZn0kEkYI+qgtAKT7nIE1Nw/P89mP5o6hoqy1q4qY
	bOMNLZre6PDWxrjW2/kDs4plP/fu8JyFfXraLPjDY9dyXo1Q+RH7aPizl
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr19762517f8f.3.1798148061751;
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:8fab:8939:85a5:aa94:2f56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22703787f8f.48.2026.12.24.13.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:34:21 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Thu, 24 Dec 2026 22:34:11 +0100
Message-ID: <20261224213413.404893-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
References: <20261224213413.404893-1-mauriziocasciano7@gmail.com>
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
index 5cd200489ee..9f7dc08de5b 100644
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
index 6e6534f8fa6..489ba68da88 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
