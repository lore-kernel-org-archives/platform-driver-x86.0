Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067997;
	b=YCZL91jpmHBSFoPj67z748mCltXDVEcegwIiTT2upnMZWM/d9a70hi9hV9cumnYqgn+L
	 nXSA20yimXQHVjgoK2Bv9ZI0nZsG6yP9auR9xilX8q+S12pMfU1zT075Wdy5ggUFrSH+u
	 j6bglmsd+AdKkyXYK3BbMhgP6t8Gtvr2lLigNxoLVBQsQ0RwiJzD3b9RyWqrqF/sPWkh8
	 flWjagyoNi/s9AU5AmFQAu5THH2f7EqCgqmFPwVCJz+r/NrbcaHwgYjtMG2ERx0rNIlHp
	 zsqbzb/ISY4Jk58G1iEgWoHAcGsGGWm3m/D76CAuQ0YkcXknDrnWfxtXxEMMARYw+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
	b=JUC3q4G8h84X40ql064nIQcEj1tEDCcOxP/6zK0g+XqRPPcN8EihXvh492IO2FhjzlY3
	 dc0lSd0zPGSYO+2wtF1JA6j5XkVAEJBw5GyArZpDdyjzxSZu1sO9WKa/0NrLa0ATnbpv5
	 FOsoJMip0ANZTRkEOyKtMpnn6L1qLoq1+kd3y4gP1bwaTpY/OILkBiYfzipa7f5pRXKVR
	 lYfijO2cq8O4/va3DzBH20ZRR6xPItNxa3Z5xrUmRxMYw4AR0VQrEqakXCt97mEhXJzfR
	 UxyTCrn8NJSosV9Vujsbd2hvz2CmaA+YDsAdSlj4R+ual/cFSheo7ZH22+MxEwpxqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfq4bBjW;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8D7606A339
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 23:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8D7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfq4bBjW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so16126495e9.3
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067995; x=1798672795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
        b=xfq4bBjWERXt34PARVBNeUZFquLfTpjRhAIytyS0rUvVwK9/6Y6lIEB6P58Idc3J4x
         nX0SuCI5dqJBAkfxv9X4B3ckaX2ybm/+OG8NNcox7nb9RyRCOXzDeJzX4ICeWcklUBqe
         L03KJgtR8Frn0wMr+qi0ta7seuiyTKPpZdHkCdPGtMFw6tdKFKJsgZsh5fxU685C+OCM
         jDCd53O2P4TaFqm4iQiYBWIkgtlvsxBN/E5UJ0AT3gAjvHmwl792x8qV+kmroGPc9N9v
         EFYgvEVJhBBE/djtGW1f5kP6ikvfps/ohdsJkeCujh26Cvfsx/p4u1KCy64DeWGmjf3c
         OLKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067995; x=1798672795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gTNVSMpwx7mkll4khR1zgiszFytElT+DCIEIhf5dlA8=;
        b=eV3jkfaiKgf9v2HnqdWvVzcgL0A5fvyUd4q8umvocg2tYZCWolmopn1DelEW8UkmU9
         axcvxs3IYVDFM8hAiQKGiv/BWQK9WkuNoZw5U1b8l5S+zos68SoLaqE0cmFzLNliBC5A
         1G4iAjKpYcv73F+BcLRu4F7hYdpoE2gxj72x28SYx6VhP48ZhBF0Mk8rRfC/TZucXsOe
         7Qg3VYgT9jBh0k6kM+DR++B3m3D4xla3DdYY2gsxgWPlrbIvY/B7kwgp7HxCMefYn1NT
         I+YHkq9iCSdHBbsY8c2zybdSuT7dcmhR53upUju/jVPplH+xqX5KZdXxSja7NyWzTMBl
         xHtQ==
X-Forwarded-Encrypted: i=1; AL+hErHdp96EhkNzhHb7+K+iG4QcAGXfH+m+JOoVwIc1YXRAJzr/38xiUlVA1RaahTDGtR9WMjJOUgIVi5cY7w6RbvdulLg+@vger.kernel.org
X-Gm-Message-State: AB4q+uEYHixYuMjdqrqD++QY+FnF9iTixnu4t1FSeMqin3iuJwO5hBfk
	ctkkI9L99Ykn8qDB1dc97VT20IS37j934a8ljAf7DCaDVZOwxTRYJaP0
X-Gm-Gg: AZFdTZeQEtmLjFOU//u6V6VRmwxXasF90hSoTQ9LaP+ERDeRTdEFg9D+u60u0Sd1EQN
	NRt2VxYaXGzDoG8Hw8bHRZEKthWAQGn7zVcaY2SCGw+aPRAbtmKlBFYVMTd6vBpFx80643Y32zk
	D4PWeTs3WQCMYdA9xLUPsQg9VJ1V6NB8RVp+a7C8nSDbyi+gP6/P2jtYYmq6N7vsBybSZA+kVNW
	VSHRXtVetRxGQG6re4lVXOgQa8cg1Jsoh8RaUxTYFPdRVhbKHdqDXbpik2RclTmWipHOaJtBpQ4
	h94Y9BzYG2irOIBmGXGqhpoQsK7OG/CBqXM34Dc6OYFFZUcBIlW7bKCVmpFAJW9lJe6VF2cHRv1
	sGsBKA2wUGQZWmTb0Ep3a7WwVjJteb2uGCQMNVWu3wIRHUH2qJnANuDhLuktcvgUBXVLYsujIQB
	Saq90U3fChYU4rJE5tXMBO8tV4UOFscFCSq+8szvfvHcpRy27LJ9yJtI/5m0KR11gjR+DkwjV7p
	vTN4EC+IGCmA0qhu8RLUAecqPcZiWx6f/HDbP843wM91VmUuwb6kSpvy3AIFM50x5POafvBdeMH
	aGtfd7YX3PZc8GMV+jkpKKv7Hdki/7IkKAnJTrYIW2MjQGfH6P6JLFfIOvvEA6Po8Bfs4Yz4azM
	fmEGpYapOJ4L3TkzTLaBKWNOpwolv2UZtudM=
X-Received: by 2002:a05:600c:3e0b:b0:4bd:d16d:70c0 with SMTP id 5b1f17b1804b1-4bdd16d74d2mr122440545e9.1.1798067995120;
        Wed, 23 Dec 2026 15:19:55 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:54 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] platform/x86: x86-android-tablets: Describe Yoga Book haptics
Date: Thu, 24 Dec 2026 00:19:43 +0100
Message-ID: <20261223231945.1332841-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
References: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

ACPI enumerates the Yoga Book YB1-X91F/L haptic controllers as
DRV2604:00 and DRV2604:01, but omits the properties used by drv260x to
identify their mode, waveform library and enable GPIO.

Register board software nodes and attach them to the existing I2C
devices. Describe the enable signals using their Cherryview GPIO
providers and pins from the firmware resource tables, keeping this
board-specific mapping out of the generic input driver. Hold device
references until removal, reprobe after adding properties to cover an
earlier built-in probe, and detach the nodes in reverse order.


OpenAI Codex assisted with the original patch.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e451880..99b03d7 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -107,6 +107,41 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
 	.properties = lenovo_yb1_x90_hideep_ts_props,
 };
 
+static const struct property_entry lenovo_yb1_x91_drv2604_0_props[] = {
+	PROPERTY_ENTRY_U32("mode", 0), /* DRV260X_LRA_MODE */
+	PROPERTY_ENTRY_U32("library-sel", 0), /* DRV260X_LIB_EMPTY */
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79,
+			    GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct property_entry lenovo_yb1_x91_drv2604_1_props[] = {
+	PROPERTY_ENTRY_U32("mode", 0), /* DRV260X_LRA_MODE */
+	PROPERTY_ENTRY_U32("library-sel", 0), /* DRV260X_LIB_EMPTY */
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47,
+			    GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_x91_drv2604_0_node = {
+	.properties = lenovo_yb1_x91_drv2604_0_props,
+};
+
+static const struct software_node lenovo_yb1_x91_drv2604_1_node = {
+	.properties = lenovo_yb1_x91_drv2604_1_props,
+};
+
+static const struct software_node *lenovo_yb1_x91_swnodes[] = {
+	&lenovo_yb1_x91_drv2604_0_node,
+	&lenovo_yb1_x91_drv2604_1_node,
+	NULL
+};
+
+static const struct software_node * const lenovo_yb1_x91_drv2604_nodes[] = {
+	&lenovo_yb1_x91_drv2604_0_node,
+	&lenovo_yb1_x91_drv2604_1_node,
+};
+
 static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -276,9 +311,72 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 	},
 };
 
+#define YB1_X91_DRV2604_0_DEVICE "i2c-DRV2604:00"
+#define YB1_X91_DRV2604_1_DEVICE "i2c-DRV2604:01"
+
+static struct device *lenovo_yb1_x91_drv2604_devs[2];
+
+static void lenovo_yb1_x91_add_haptics_props(struct device *dev, int index,
+					     const char *name)
+{
+	struct device *haptics_dev;
+	int ret;
+
+	haptics_dev = bus_find_device_by_name(&i2c_bus_type, NULL, name);
+	if (!haptics_dev) {
+		dev_warn(dev, "cannot find %s, haptics will be unavailable\n", name);
+		return;
+	}
+
+	ret = device_add_software_node(haptics_dev,
+				       lenovo_yb1_x91_drv2604_nodes[index]);
+	if (ret) {
+		put_device(haptics_dev);
+		dev_warn(dev, "failed to add properties to %s: %d\n", name, ret);
+		return;
+	}
+
+	/* Apply the properties if a built-in driver already attempted to probe. */
+	ret = device_reprobe(haptics_dev);
+	if (ret)
+		dev_warn(dev, "failed to reprobe %s: %d\n", name, ret);
+
+	lenovo_yb1_x91_drv2604_devs[index] = haptics_dev;
+}
+
+static void lenovo_yb1_x91_remove_haptics_props(int index)
+{
+	struct device *haptics_dev = lenovo_yb1_x91_drv2604_devs[index];
+
+	if (!haptics_dev)
+		return;
+
+	device_remove_software_node(haptics_dev);
+	put_device(haptics_dev);
+	lenovo_yb1_x91_drv2604_devs[index] = NULL;
+}
+
+static int __init lenovo_yb1_x91_init(struct device *dev)
+{
+	lenovo_yb1_x91_add_haptics_props(dev, 0, YB1_X91_DRV2604_0_DEVICE);
+	lenovo_yb1_x91_add_haptics_props(dev, 1, YB1_X91_DRV2604_1_DEVICE);
+
+	return 0;
+}
+
+static void lenovo_yb1_x91_exit(void)
+{
+	lenovo_yb1_x91_remove_haptics_props(1);
+	lenovo_yb1_x91_remove_haptics_props(0);
+}
+
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
+	.swnode_group = lenovo_yb1_x91_swnodes,
+	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW,
+	.init = lenovo_yb1_x91_init,
+	.exit = lenovo_yb1_x91_exit,
 };
 
 /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
