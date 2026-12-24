Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154984;
	b=u1sWEwmCRViON6y1E5B9ZLYv/N8C3JNn9aoKvhyujrzu2wKsnezhVoq0RkIWF2ijahB3
	 NirvnyESPgZAFqHEoCh/i/Bo1ty05BSMIGLHYcQD+7wt+1ZV5AnFNC7hH+NTgB2+WMCcw
	 YfZWppDYlTe87GrQ2p4npzOi8MXCeg11cpIuYxZzMye2F/hddS75084jeBrQxmNQflew9
	 Xdzt6bTT5QYS4xT8wG1P01LVU4kYlh7vnt3MgvJpFBNepsPBR2AjUUSLv5d1eTvMbOV4B
	 BEhbLuvkr3AAY7482yfJOegcMOcr/E7DAGzYaUginphn0LnzorvwIUlTOn1E9IIJDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
	b=5jRRTJf0G2vYK9o40PoLxqIhXnK9YI3yaq42ifNVD05uIMjMkiD46z7RGUqAhjX/dIIo
	 ZY1LwcROOKnXEb9PbEDCwqQDCzTTZwU6FDtIvA7k2xZcU/HmMETKAliYD8UhSkQuxAXlU
	 Vc4+B4DuTJLlnP7ha6ixLQwcSYh2joyAq9eKz8EcyEVJOJpPZOZK5GUkqm6Ft8S/d+Rqs
	 0SasMDHIsYKoHptx0cuF/fMNVjCSlhRumbWKi3lraPevW7YgsJNtgOIstOSEuhusp4QNU
	 DKZp7ReGIM9c5qkRK79o24lG6m1iHzkiOV/tWWhovtSB/Bjv5pYpEQeMk7U5M1tLT1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U0UD2Th/";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B786606A33A
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 23:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B786606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0UD2Th/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso1973571f8f.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 15:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154983; x=1798759783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=U0UD2Th/j2psZ7niaWzS65W0aX893LFvgW/42qvJby58ilRV2kjgWAL1HmPDRxdXAX
         yrWuuriAN2y4Dln2pZvrKmVMxufVo9yZu0qkfqzBujyC9l6i1RPdXj0PD8mUNl36TnOK
         3wKVeVf8q4cayiuK2vJPU9clEoslvF6KyXkYNkYOpCi3qyPmtiuft9YFKNCS5xtm8OVs
         uym1eW+UkocMtgKXuD2qiFw8B5enZBNPoTh6Sr3dXEeC2WTaYk18Rt4JaFCphd4EUGPc
         k7ekzKbVEQBKgpL4HpEuF6qOK84J5XWQ/lVp+fNfmIqG0ghmBSJrMZXoesB4Fmz3gKxT
         CD9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154983; x=1798759783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ctpDxVvWuOMg8DpyrURB7MXsuaXjwK8GogKbeOGiYlU=;
        b=dvAoAaWJYhA8J0XojS6n68NPqdzSwy/91wWvcH03WKxqCLWH6EHKM+vfuMJNVflTZX
         p39e70j68vn8XDeKSsJqTj8kh6KHxxeLkkI1bw6iXxVP0+zavub30TIIi1gksRodFPUQ
         LcgGfFLXYq1BEIBVoiKugwVCCL1gHr4eJ2JrtFlaWOf3z4t25GVBXYhsE2HAF6f5wY4H
         NbGb0ciH1oBzYn6cle96Ej5GNOQZvbgzTCVHtZmvb4uMFvvKNlZ6u7coifBOIniRZROW
         JFP7TQ8qgwLq+zrMLks+l16FasO3K1fHip+g0MjUopML+yK3sqpgrXwRQ106QL7TyFmu
         KN1w==
X-Forwarded-Encrypted: i=1; AL+hErEZ5Dwt2e7aIZTcLypuHw6vBp5TbsYSu9Omgx3K7aQ9YBKc8RVBI2vYB6TEZaFLtZkPf0Fq1bDMtczkmla6D7cpjDPO@vger.kernel.org
X-Gm-Message-State: AB4q+uG4UhyXN3b9dXUyoDm7fnBCuDf5ZusSROzamzhSVmS+FTRU6sZk
	ulX20eA5Qu6RtOy4YcBd0+GEo+dbBLcY3iaI7t1vDlEcH0h+UU2YOosK
X-Gm-Gg: AZFdTZfgZ2XYdVnIm/WTQi69i8iBpl2kIAUfz9sRKjbb0n3zEwP4zGLmAJZYwYb7NTy
	7QpTdGUjG9kxOK8S+mc0mF1vpddrSuDc/uCxN51EpRM6MeNIat8GkjuX/3rk/fmClTRy0iKIlVW
	0lwtjIQiEZQ1zxqH6pgS1snx9Dmt3ycI1XQrzOqfcwX7QhQ/2OXoDmhdz813AQdet7jb/NbZw50
	KayCv0mr+kahDrEB+b09p9nXVj0mG/+LzMO9CRQ5rz+L+n15b+wDVlqMy/sa94Pz1pnRvu3kvNx
	nNHtze5j8/CI7Y4OiYGmyZ4plg2dGlxSXBmS1PWKqfLZMw+WHMLOZKOQyNzol0ZaiiLcfD3Wi7m
	MvNHwq0F/cANLNfkece2gecDNElE28AQpkdP2ZP3cAijjyRKUlr5BXD8ABMBXK9JQ7lNh15UPXI
	4czmXOVwoyivrKbaXmlCy3/OJPMhzbF3EVPU7V4gtbgV+oVvJ2+MYY1oZUK085jqmO8n1Wj70A1
	rVPxXkhxikHtyxVe1eo0midN4lkUdAfzP4RVCYzkOpGeDidB+21HKhX2TY99TN49CcN74zuFQyW
	K4OV7wMwq/ayNmdhjckkzOs1vzbdoBL80xTDBETEKyF9yE2A6FMdTyG2woFOszwd9fu6RDK+iPi
	rzry9B6TP3MVy31T8R2rl9vnJFkGpwT4uA28=
X-Received: by 2002:a05:6000:615:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4f0066a8a95mr17716465f8f.32.1798154982620;
        Thu, 24 Dec 2026 15:29:42 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:41 -0800 (PST)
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
Subject: [PATCH v7 1/3] platform/x86: x86-android-tablets: Isolate optional GPIO IRQ clients
Date: Fri, 25 Dec 2026 00:29:33 +0100
Message-ID: <20261224232935.572695-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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
index 5cd200489ee2f..9f7dc08de5bed 100644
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
index 6e6534f8fa6cb..489ba68da88fa 100644
--- a/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
+++ b/drivers/platform/x86/x86-android-tablets/x86-android-tablets.h
@@ -53,6 +53,7 @@ struct x86_i2c_client_info {
 	struct i2c_board_info board_info;
 	char *adapter_path;
 	struct x86_acpi_irq_data irq_data;
+	bool optional_gpio_irq; /* Client driver sets the IRQ trigger. */
 };
 
 struct x86_spi_dev_info {
