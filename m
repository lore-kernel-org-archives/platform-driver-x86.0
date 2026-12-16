Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457970;
	b=zBK1tqVLgLX3HVN6dQwIVtcP2TL3B+OztqMmf+p2ER+APn3A1GCORMhdI8U9dieLcQrk
	 U3DIq2Y1si/+yNZfVzpZflWyR6Ds716kOk5iYUOn0SPz8k0ftHb8u7EM0Vo9QaT+R4KZD
	 ZauRCLAWzzToN+qK7nHLpGawfzIJNSUp/RIScCRuBWonw7zCql9IkHfoMJnZDHRu0NkXc
	 oujk+Nqu0YwcDxhNexu3wFXmSUsgAuQ0yuvDx1nidS/BlGrU7H0LA+haMa4TrHl48StuB
	 suikwIq3SPaKbt7rKEIOLcouETv7THzRBzWojkDORD3KPE1wRLMATAkvm+TtSx+9FkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
	b=wryMKEpZnTrAPfaNvUU9mlmoefupSNZ0aLGTbM34k6SM+gjNUdtGHFv9o42zyByPwK3t
	 Ox2YmRsNbCvW4t2u9QSr+uOsQeArVMSNcw7XjpBG2qExbqo+1zp//J7TP9BMir1pOcpwC
	 A2u61zsgpblRL59t16eQbJ0PQa1plfz8FVJV0LdDAVqH3DpD/x6j+ss1dwNkqTh26OOnc
	 4q7XaOlH0TuwNQnuZ4Rk7hiHOtPvNNSkVWNGRDGs/eUW6owwzyhMi3yjtdVlTV737hkqG
	 +MBE5SJ49+dG60PvuBlN2JXxVZETvAu6R7BmpqElsQD4rQXMwh4zvEojehwqVV8nBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B65606A322
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwBSoKCr
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f53ed6a424so504155ad.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457969; x=1798062769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=pwBSoKCrQlMpx5GSaTn2r4YF0aTTuJU4IRseYxRk+6izGarme2Fx4IVCJxWv1A4PGR
         Tq5/SCmbzgf+nuG9KQsSEsueSXDQdpW+il50uBKAVovVx/68goj7QN/3zeDdf2fE4gTz
         G8BnNoU5oLV+f/VAX4LQ2PBjkvReEJ8snzGWg+jsuP84vyt5XUwYnjmMBJZLVvJ6ogHv
         Tooyj/iRfr5CH7a8w4V6MQNfyx+I/36iq7KrqUhDJXUX0kBinRrRunmSO/Qtp6rbrAu7
         VwCjD2vYpigCJ4/ipy/laFz2zMaKHnjmrTKpeDMUFPNKsvhUQ+2M2GknEBTNlwadx8aW
         jyNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457969; x=1798062769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6K+DhHxn36KVaZYvwCUaM4+7vn2iTkIkQ6C2ID4QMtE=;
        b=OB1u2KJSXCMPbmiV4uccE//als6LOXHQ88i0+XxrDHBucUpYOXGHa6RPmwJmXFG6rQ
         WH0QnBSImKGtcKTE9IrkiaNPJPCgaHhM3aYfdv7WXKy21UqbhcdDtpkj3I9YWG1opY/Z
         jMvPXGalELlNWsvqe0IMkGU+O4g1avbIF2rq+7f4xft9JwhnSCWlBknl7R3t6gefO224
         p+ZEUGvfhbOKGqxFN7ik5Vur5E7vnMUpYr9uKUk6rGuJHkJf/iJG6/T18vN8MU3KVseR
         AbzGsCZl+yxzIyp8vaYU9OVJWfaOK2et0zAKcpDFagFrv9bsup3lyEUgeqys412IEtV7
         Q0IA==
X-Forwarded-Encrypted: i=1; AL+hErHwVh0YdNPYweiBGzwF8AzzkT2cI/jA6qCD0S2Y8gHHmke4ZFcXH2te5gSE+oUjq0PXXYQ3l06lx7VqXamB6Ls7fNeF@vger.kernel.org
X-Gm-Message-State: AB4q+uEHI/NjGMN2ddUXfW+5a1qdA9MLUV/Q8i+I5+nKG7c6l5XJU2t1
	Ul9v/DFnDzZU56YpxlVvzCtKo87ZBWmC0p2lubbNG9gMyTHv8qamUtQj
X-Gm-Gg: AZFdTZewr9jlHYty/2tPFJhVR8eI8E8myScr52aHN/oe5ZWlq4VnjNajwf4tam3XW+u
	6oo8WlZdTQYebMyn26tD8l6rU6UaUZd577XOBP68vOc5ZMxJrb1tz2EaFwiEooyYY3dD0eOOOkB
	r6msskkt6kijG7nEFM3dgIeNd4L4yseVppfnqpQzNUq21uqkuAsawBuvwzfGFMhFYNFqn1sxy/D
	cHgDrAf9O/ylGxd/KL566vebtH9y7HyKtxgck3Up1lvnHqrdfKjxo4DKZw7/UdPq7JSS+V1uVfe
	mZCPCyU5oMfqO2ISRKy418AIMD9mEwcBmxGtYMqnFpBQrB+JhwuSmWGYT734sAf/Mhv0EN3NITx
	LOhRd/1V6/OmbwfGUNBfttBogbT/1KwnqMqKdJKONzN+oZG/PHo3O3UnQD2cVV2cGp+bRbklrFX
	8rbtWigIJb3zuULGJ8EqxkgW5Ht5/yxL2SgqmymqtWjvJr5mxzp34jVJ75cU5A6B90rBlqkWBfl
	0eW08+L2F3f38LLDV7cuMj+wYFM6wr1gv2uk9clqLsMPGWjG9eTbBBtN3Dpz6jT//inEOypEUNe
	HLef0KJQqBoBiqxJyTmyVefi4Eb1x4V4NAn4s3vBaiaGLUu2QqDGexQVO2bHLb+B/PZNWdsvGmr
	L5fJYjGdgO8Pq6QkH0iOo1uxcrRVue9tH7bdhhkEeKfTFtku0MI7rm4uVYA4O9B/rcqB/CMyCPc
	Fh1m1VghZh
X-Received: by 2002:a17:903:41c8:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f545d6b3f4mr583505ad.10.1797457968940;
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc028sm56060085ad.74.2026.12.16.13.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:52:48 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: embedded-controller: Add HP OmniBook 5 16 EC
Date: Thu, 17 Dec 2026 03:22:32 +0530
Message-ID: <20261216215233.1962-2-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 (Snapdragon X2) has an embedded controller on I2C
at address 0x76. It runs the fan and the keyboard backlight, reports the
fan speed and its thermistor temperatures, and signals hotkeys and
backlight changes on an interrupt line.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 .../hp,omnibook-5-16-bf1xxx-ec.yaml           | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml

diff --git a/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
new file mode 100644
index 0000000000..c87a378126
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/hp,omnibook-5-16-bf1xxx-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HP OmniBook 5 16 Embedded Controller
+
+maintainers:
+  - Rahul Pon <theflyingrahul@gmail.com>
+
+description:
+  The embedded controller of the HP OmniBook 5 16 (Snapdragon X2), on an
+  I2C bus. It runs the fan and the keyboard backlight and reports the fan
+  speed and its thermistor temperatures. Its four thermistors can serve
+  as thermal sensors, indexed 0 to 3.
+
+properties:
+  compatible:
+    const: hp,omnibook-5-16-bf1xxx-ec
+
+  reg:
+    const: 0x76
+
+  interrupts:
+    description: The EC's event line, signalling hotkeys and backlight changes.
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@76 {
+            compatible = "hp,omnibook-5-16-bf1xxx-ec";
+            reg = <0x76>;
+            interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...
-- 
2.53.0

