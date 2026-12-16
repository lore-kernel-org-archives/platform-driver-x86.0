Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420961;
	b=bHJ1tg5BopP/kQgbkQ/Eiz7W9ORcEexELLeNaEjLoRlx5i6DLkVu4uAQQ/DOGvWzzQPc
	 FDGed7CWCkA30Gj4PpCCHNHRAVpRQkuv22mzvI1etAf+WxutR+SdGbLksG67ukP2vxE1p
	 FHIB8tI7kNmwvraWa3dzueQFUlWCDGG0fSXJVT7tutZ06cLKWr+yp1QSqSYDo/wohk8Bu
	 sE6X9GiunwF3bOR0dpUTEXCw+mPc65AELkRjuhwSjszG+E+CDqDRaa7864rN8Ft23R8Xg
	 oqEyyZ7P0ct1NuwW0L1J3CAXpe/T0p2+oDeGouS+4O3qxch5PB/fdkJmnuIO2WJkH8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Fdgl5LYAC5J2cj5W3qHqcsm4Umt5fsCDpJyciHJS1A=;
	b=vcGrFg0SaOTiVUlU6WOMwqB7MajYXruum/utfgV3WDPvXLNwi13jj9SuQt2Q4kqO/0yq
	 +Nlm8fW7NrCUQW3PQFq7No/qYcawM5z1MHyK/zEyjVm6hpQOcgragHlaISBn0r76Jttvd
	 WT0J1Hpz0MUMIHzsDZSU9eP5NEN8KNHOTsOAn7FQrOWxRA1J+Z15fZdgmiAt/vF1O9VC5
	 lspj8MLHM+g9rsIQaEhnpHJxqzTVfJb+Hmv4SSjAVcJ1JX6SfJyCdPW8oD6+Ct4MhDGWZ
	 y4hD4v4ZDSQVnHMl2EjTF2LU1Kppuuysq/1g11F7vGCBSur0HvsZwLOf1hvh3cdau4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMpFV+X+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC32606A321;
	Wed, 16 Dec 2026 11:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMpFV+X+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420960;
	b=OaBH6TtPrU9iVTZvGS0T7PCZyr/uUm27w+J4zYC1xa3wmFSEIV7TdWFQjubi6eq/Eztn
	 qliZJ6ny92dIswC3nVRYPrsNjx/z/QeQNAXS4z7nh97g8Y+ul6wr8f/pRmiCUZegSJzvM
	 t2RoeUqM9MilcM6/Cq5IoEu5WoZma/QXLda3b7tn2HIizBk3oamXeawp7SG1SYgGtmcFv
	 GEb3sK6xDATham/yxF/x6VzS3Rp9bEjaJU/2tu0TN9e8ZwK0CO54Uc2cSVpsfvDvZvVMy
	 qixIIyuctG2g4X+qvCmEjWGavFM4TLx/zIVvJ5yFxSLh1rACMnTz+JOL3H1/eD5kiPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Fdgl5LYAC5J2cj5W3qHqcsm4Umt5fsCDpJyciHJS1A=;
	b=pWLG+ShPrt5q/yI1VYCjmKUYS7krUVpc/EwIwgidus8YX9aT/CBU/6q6gLM/nLMDpx85
	 iJ6o8nBhLew3pC16cmAG/xrFIUa8sb+kayNPkyRdI6C1oxulU5pyRYFVJwsFF1VDy6936
	 OXiBJtfCQLVEN2aE7/9m0yNExPgHHPQA6IZEBt6JJzXgtn3ISGbu6kuYpdDVyaiGXd0Vn
	 JdNWmLbGzuWTQXn3du241+Xh7JyoR4vDAIP8Coes3zdVeExxukSfWsQl/0+cpuY4ciuQz
	 BoZKleQ7dl/zboW45USPcjJsZhycOnB2nVZ+y/zvdb8cjP+yja6JPlzZALEfSraJD/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42D1A1F0156E;
	Wed, 16 Dec 2026 11:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420960;
	bh=6Fdgl5LYAC5J2cj5W3qHqcsm4Umt5fsCDpJyciHJS1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cMpFV+X+gyw2468rdWhtxW0lnaFsmEJNKQPQ7qAHtA2HLTlAWYqNf4vitsD2lYt1c
	 PKsvulvXiQhWYIc3RvPI/5SkcyVrRjf0eDfzqy2YRpNE/isvEmfrsPeSGoB4k1vOTy
	 yvkM4x4Wpc6YIHVOU7YrVxsSz/RtqHNYbv0b+p2ohc6DmPBlNcsSh2O5bx5FvXpiuK
	 5i9bcKqp9rCucvqVHR6nglrT7Jpad+fSFOo4NyOQBNKAkEmvykAQtyKu3r6/FBOwhS
	 lK+afr5SWUREl5U88lofYACkLinJnGiG8nNrbHlyUBr6KZvLhK+l8c7U2egqYBC3Fw
	 2bTXTJsMLM7QQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3DB45466E;
	Wed, 16 Dec 2026 11:35:59 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 12:37:02 +0100
Subject: [PATCH 1/3] dt-bindings: embedded-controller: Add ASUS Zenbook A14
 UX3407QA EC
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-b4-asus-hamoa-ec-v1-1-54a0ac6944de@yahoo.com>
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421021; l=2354;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=VoPPUeenpE1GS6//QFt93txuDn3jpOpTd3UBWG7m36o=;
 b=2Mi8Irn+Xpt8YZtjNaCA4mWpS+F7JkX5qOiuh9CV3FvyG3+iktIDXfRgXuv0d+VFqhvW6IbW0
 nlvdUmeC0PJAlAOcA3aUz2kEWTHYukWK9EKiAVUIGozp30NJkvbfIId
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

The Snapdragon X1 based Zenbook A14 (UX3407QA) has an ITE embedded
controller with ASUS firmware. It has one I2C interface at 0x5b, used
for the keyboard backlight, the fans and the temperature sensors.

The EC of the Snapdragon X2 Zenbooks (asus,zenbook-a16-ux3607oa-ec) has
the same interface at 0x5b, but its main interface is a Qualcomm derived
one at 0x76. That one does not exist here, so this EC gets its own
binding.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 .../asus,zenbook-a14-ux3407qa-ec.yaml              | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/Documentation/devicetree/bindings/embedded-controller/asus,zenbook-a14-ux3407qa-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/asus,zenbook-a14-ux3407qa-ec.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..a249429fc36d7c6a6c318c6c65e553ee006a6dbc
--- /dev/null
+++ b/Documentation/devicetree/bindings/embedded-controller/asus,zenbook-a14-ux3407qa-ec.yaml
@@ -0,0 +1,53 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/embedded-controller/asus,zenbook-a14-ux3407qa-ec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASUS Zenbook A14 (UX3407QA)-class Embedded Controller
+
+maintainers:
+  - Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
+
+description:
+  The Qualcomm Snapdragon X1 series-based ASUS Zenbook A14 (and similar
+  machines) come with a custom EC firmware. Unlike the Snapdragon X2 based
+  machines, it has no interface derived from the Qualcomm reference ("Hamoa
+  CRD EC") implementation. Everything goes through the custom ASUS interface.
+
+properties:
+  compatible:
+    enum:
+      - asus,zenbook-a14-ux3407qa-ec
+
+  reg:
+    const: 0x5b
+
+  interrupts:
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        embedded-controller@5b {
+            compatible = "asus,zenbook-a14-ux3407qa-ec";
+            reg = <0x5b>;
+
+            #thermal-sensor-cells = <1>;
+        };
+    };
+...

-- 
2.51.0


