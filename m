Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068000;
	b=P8Na3KIM24FX8egIIxprPyJSphUENqe0G8/Y3yJ2uAByIyRkOtNuJoSzrP8qmdpkZ8rB
	 Ozag8udIsez0JfG7ltpABu+2XqJBrAaDIFXw2SOYA+YGzG1gvtkE9M22tHuorKrtqeAbw
	 llmd/qkFkrMNl0Gj7Nf3/mSBA+qzC20q4aDNGO1yi0zyAiuZM7s/iCVS89sx8Nwe2CZZn
	 3B1zNdvAnu03ppdDCLOW6nyljfwgUDDSE8yI/m1uGwkb7dXQSugaysuCrEzmwxjdljN5w
	 tQxDcqbJELUpzPZARLFPx2ZW7itZlNXRuP2zpSmQaA+ZkSGzwyD/VfjehwvTEGNOG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
	b=HznGSJVkgQKrpSTsBzRptc9v5zZrd1yyCIB7lAKvA7Vpgqiihy8RCThGMvwMEYZdPBXb
	 7nTuxJwpZrU0k8LHANO10g8Kywf2bi93sum8s3+UUKlkv98t1HnsdPYngiPI1g0YnlEhR
	 512XYDq+nAjIfGah3hHbZs6htGIughSCwtNh4hJr/ow7Z2S2XjmCEkZ3hZtj7Ita0+KVv
	 nf9eNlg2lTdvnGaIJnsveIif1jE9WniPXo87IzeCO2e1SMwVyGizIJdn34KzIJV6QdGds
	 IUnWQVm6UlNqSnKFkzq4REXogAbkXJraIyl2Yp7e40bXCSCANdNtZyEHzoEzfvaGLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnbfyjV8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376F5606A682
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 23:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376F5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnbfyjV8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so17961915e9.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067998; x=1798672798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
        b=VnbfyjV8JvPCpWnCr+kd3K+Vve+TEbQvfWkVdgEykH5dxfsMllUec1UwDGlVe3uOaT
         3tWRqBFLF4ltpwdUMeq5W313M7vPXX7sDLgaOaues1uKgHu6PkJ9enAMSotlaIIx6xX+
         kb65O/ufQhYgzMATHQF9aPp5AP3VidADgsw+TGpB/6BbiKrH0j9qJrV5d1tTWCmbZ06L
         LkDTSJJNaVf6047qldnHGUZwsJRjBbV/L5f3icwElkhyKsAu0fViNsdyi6vPF9qXAlTQ
         G/RHlEZavOhV5ENZK97x8e4mkPRjpHqIO2v3GiJoLTvoLtra/qZr4/AKa8NodBw+JEGw
         tYgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067998; x=1798672798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iaz+KPlerRzsd0hlcPWWr+HnypZocCQAaRZiHGHBU8A=;
        b=xyViKMRXx0KvWufrNmnnUt1tnnD57hyRpdBsaCWilUj5lLlj4qM1y8j/YUM4l+fNmz
         xK7W6lTCkcIcgD0bQ/S39zO9VaoVclXLb/CeF+n4TUbcc4WjCTY9hIzDpoPTeisyZ+1W
         as6vGVrVulorlx/kabHpp2tbTWkOMib5j7HFVq8zogOVCOTamD/Nvxkxgjsx0oyz3oq7
         ppqJ2yznknmPe02UFH6tG74ElItEg+JCCDwGytNzC1vXdn8OKHFNRnKcC6z7SZwl8WLp
         XZiFuMn8zBoieZ60OwfD7SzDIYDY5FSMYfcHzXZ2qkvbop2BHWeNeqgIpQNHSUq0qANA
         X4Bg==
X-Forwarded-Encrypted: i=1; AL+hErFujMt4OgJRsPst83zi+vPs2p0YgdeXW9li+qPHLvPk1ZETNmoat+xdrbPYVWewWqvX4Mx5ju0l+bBfCfC3Gn2XRpT1@vger.kernel.org
X-Gm-Message-State: AB4q+uF1hcxy6c8/LufzhYHNUjzzhrM7dWu4AjkTIGW92tGAO90q7Rhw
	ZrRJy9r+4a29jI189oX/y6I0wuHFDYKl7yW46qMAV67XycZ39fFtsNKa
X-Gm-Gg: AZFdTZeFXLPiKwzh02P/jECID1q5Rb/HwQQY+pmZoDeooot6AyF57NHgV1jeR9CnVeO
	7PCf792TV3X9EGSiLi8SH82GS7dbYAeZmvfC9tysKeIv93VLT54cfVkTpXqXBm8FT3SbZNAXzwY
	er/z0kXNjtlCeDF1usAkOlpq1goGmH1nFJ/uozP+RTTzgGRC9BPXeTZMD9id9Zb/NapBwXegGTI
	k3+hWfI9HiEWaHmLLKjalJ0o4sNRI/YoWkYXaxq8GbATjuVYL1DHfMjn/11g6Fc0nWbtjmdVku+
	RacwYozek0OV89VC28rmZndAlRo3AGYf0aa8QDYSXJ6M2UOyndl52kz80QBq3ngBeLZCNZ6TGIJ
	lN9BpZrhGL0F5BzH1SprThaKUKtxIcR7zKp7yoYjS+C8gK1Ym6YmQ7c67BurVWhJe0bmqyZ4ZNl
	ZGhQHL3b0nESZXya1u1wcaKPoo0dRVOqw+XKDA2ErrjEusztGx/PFHN1tgnAW3bZlvbzGg3xJWF
	e5pEdMKW5L3csSLFObQQHgNV58nfv3B7wkstG8iOGPCy5Cgid9ypDFQafEM6obpuUU5wuMkw3gV
	zt2O7cwuCNSLgCJnwltu7QwIXG+nT/35bzEHQqpb7bFNutSsyuTkUltXIMrRQlJVAdPgTNdJvUR
	VV2eP59mD8IAz7K8zfvYPFlGMpCMKhtKgZuw=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr134436125e9.7.1798067998567;
        Wed, 23 Dec 2026 15:19:58 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:57 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] platform/x86: x86-android-tablets: Add Yoga Book audio GPIOs
Date: Thu, 24 Dec 2026 00:19:45 +0100
Message-ID: <20261223231945.1332841-4-mauriziocasciano7@gmail.com>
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

The Yoga Book YB1-X91F/L uses two GPIOs provided by the RT5677 codec
itself. GPIO2 enables the second speaker amplifier and GPIO4 enables the
headphone path, but ACPI does not map either signal.

Describe both controls with a software node attached to the codec
device. The same node identifies the RT5677 GPIO provider, allowing the
Yoga Book ASoC machine driver to request the controls by function name.
Reprobe the codec after adding the node so the provider is initialized
with the new fwnode before the machine driver requests the descriptors.
Attach and remove the node with the tablet description lifetime.

OpenAI Codex assisted with the original patch.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/platform-driver-x86/apLZF6b3F39z6bUc@google.com/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 5cc7699..a5fee35 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -131,9 +131,26 @@ static const struct software_node lenovo_yb1_x91_drv2604_1_node = {
 	.properties = lenovo_yb1_x91_drv2604_1_props,
 };
 
+static const struct software_node lenovo_yb1_x91_rt5677_node;
+
+static const struct property_entry lenovo_yb1_x91_rt5677_props[] = {
+	/* GPIO2 drives the second speaker amp; GPIO4 drives headphones. */
+	PROPERTY_ENTRY_GPIO("speaker-enable2-gpios",
+			    &lenovo_yb1_x91_rt5677_node, 2, GPIO_ACTIVE_HIGH),
+	PROPERTY_ENTRY_GPIO("headphone-enable-gpios",
+			    &lenovo_yb1_x91_rt5677_node, 4, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_x91_rt5677_node = {
+	.name = "rt5677",
+	.properties = lenovo_yb1_x91_rt5677_props,
+};
+
 static const struct software_node *lenovo_yb1_x91_swnodes[] = {
 	&lenovo_yb1_x91_drv2604_0_node,
 	&lenovo_yb1_x91_drv2604_1_node,
+	&lenovo_yb1_x91_rt5677_node,
 	NULL
 };
 
@@ -340,11 +357,53 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 	},
 };
 
+#define YB1_X91_RT5677_DEVICE "i2c-10EC5677:00"
 #define YB1_X91_DRV2604_0_DEVICE "i2c-DRV2604:00"
 #define YB1_X91_DRV2604_1_DEVICE "i2c-DRV2604:01"
 
+static struct device *lenovo_yb1_x91_rt5677_dev;
 static struct device *lenovo_yb1_x91_drv2604_devs[2];
 
+static void lenovo_yb1_x91_add_audio_props(struct device *dev)
+{
+	struct device *codec_dev;
+	int ret;
+
+	codec_dev = bus_find_device_by_name(&i2c_bus_type, NULL,
+					    YB1_X91_RT5677_DEVICE);
+	if (!codec_dev) {
+		dev_warn(dev, "cannot find %s, audio will be unavailable\n",
+			 YB1_X91_RT5677_DEVICE);
+		return;
+	}
+
+	ret = device_add_software_node(codec_dev, &lenovo_yb1_x91_rt5677_node);
+	if (ret) {
+		put_device(codec_dev);
+		dev_warn(dev, "failed to add properties to %s: %d\n",
+			 YB1_X91_RT5677_DEVICE, ret);
+		return;
+	}
+
+	/* Ensure the codec GPIO provider is initialized with the new fwnode. */
+	ret = device_reprobe(codec_dev);
+	if (ret)
+		dev_warn(dev, "failed to reprobe %s: %d\n",
+			 YB1_X91_RT5677_DEVICE, ret);
+
+	lenovo_yb1_x91_rt5677_dev = codec_dev;
+}
+
+static void lenovo_yb1_x91_remove_audio_props(void)
+{
+	if (!lenovo_yb1_x91_rt5677_dev)
+		return;
+
+	device_remove_software_node(lenovo_yb1_x91_rt5677_dev);
+	put_device(lenovo_yb1_x91_rt5677_dev);
+	lenovo_yb1_x91_rt5677_dev = NULL;
+}
+
 static void lenovo_yb1_x91_add_haptics_props(struct device *dev, int index,
 					     const char *name)
 {
@@ -387,6 +446,7 @@ static void lenovo_yb1_x91_remove_haptics_props(int index)
 
 static int __init lenovo_yb1_x91_init(struct device *dev)
 {
+	lenovo_yb1_x91_add_audio_props(dev);
 	lenovo_yb1_x91_add_haptics_props(dev, 0, YB1_X91_DRV2604_0_DEVICE);
 	lenovo_yb1_x91_add_haptics_props(dev, 1, YB1_X91_DRV2604_1_DEVICE);
 
@@ -397,6 +457,7 @@ static void lenovo_yb1_x91_exit(void)
 {
 	lenovo_yb1_x91_remove_haptics_props(1);
 	lenovo_yb1_x91_remove_haptics_props(0);
+	lenovo_yb1_x91_remove_audio_props();
 }
 
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
