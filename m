Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420961;
	b=1G3ygGzl1nRlAqYCwS7Hf3rSKHAVaJHLAj/06vLk7HI3PMsml4bi2zYmT4/YjlyKQti0
	 BHvRFW2CZPGxfltJoiOgPRIg9VKEOl87+HdpHd9jDemkNv5xWR4CxdWmG7Ly5d7c7bkNp
	 RAudUBZx6zu1dKXoRcl5ZL3YeAkCV3IQ0XnL1RgD4k1SYFx3Qr7k4LmL94jHu3u6PUf6d
	 YXBu2eUtm2iVhw/msQG8BciKrrrx/klMPNvcQY0yqUhgd2stp9O+Z1XuFVMJ4eodTx2zx
	 oRgfcv1yzBB8GJefubNwDwgFEDkemx6kOsSS2S2Ft1Kf7XK8MhdVazA/i1UROK9LUCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+cME9EJ137mbCskyXkjNLuTvmwA89AUjIOjesO9Ooq8=;
	b=x8snlLFwfHeeBlYN6dvVRDg2BuqKFRRk9cCDR+oyT3PAfpZQRZKqpgcseQs/T1TwBd+b
	 MGJIjQ/V5/ru404ctvIJ4wy5aZd6Jx/FbeNEJLZRq1bTiDJcRbvVaeT5z6xK1GN018Swc
	 PWmLLOuC+YGyGM4SAmWw5zUBZ2UGL6NenklTVMmSXioLnagwBSGd2hJPbRjb+lNHO2i3z
	 um5DzKNk3bSyv6xAqEexa7EcCcMkTrRfmEHT1l4QO7YoX72JGxzYfoRyA796hCH9EmQiu
	 AjvrhRDP+mjKejyBquudl1UWNHz8cO7cQKIxeHzg90MwXJFKIfXPOuFW5AXQio4kwkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDocrCL2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7613E606A33A;
	Wed, 16 Dec 2026 11:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDocrCL2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420961;
	b=11D4hI6X2ce1MEp+SYs6+qHQHOUsmNGIUsnYLhQInZ7k6hV1ruUVJ+9l/AqwJ4n75nTU
	 CsBmfDIiLmxlJrICt+XhDftWb3M5DuaPBnOwvMNc5QzfSz7HhFKLD4/jKBiOHDhlZ5qoO
	 uLJyyqQgdGt0pniUYlfc3GS43aOqgLAFfKzQrzyxyN0uLYKe0X1SFLvJ/bR9f/7nGsJN8
	 XXwZNlF6+HwZkym9LRIJzP+Q++CZlJEZKXnwYOvBLgqfAN4RYVy4De9AXZQxapdbj+YBW
	 T6588WuNH+hwU7+tl34JD28Na7J2gvnIy69FUOaNRmIXZFivTDrTiEVxfmaYu9ikiaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+cME9EJ137mbCskyXkjNLuTvmwA89AUjIOjesO9Ooq8=;
	b=eU+QD5SbSO0PZ4BDst0cNqR8g9MdlEckZ8JilAtAw1cr7OjCEd3m6WGlxERMHQrb1Xm8
	 gAILN6as3d3p+korrzi3bSZBSi64yWI65qG7aReKOg7T12+e5r+QonNG4IZ6PFDBJun/y
	 OADoM8uTq9PLjzc/F0R0EaPJxLGmhDh9M4WO4oEm5eQ1obG4rl6O6s+nagMehzyGYrWYV
	 7fiEW+bSfCV7FXFosLlc4DGL0x0rksEfC6UzriXn6LctH8wCRIt9uwkXjAkF5292EQWFQ
	 r2BMfBipJXHHxqoYp7Xa0uVTYmNR4h0IVQEyjDxsU1gYtUHZDAy8CgKgeQZlcRar8tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1BA21F01567;
	Wed, 16 Dec 2026 11:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420961;
	bh=+cME9EJ137mbCskyXkjNLuTvmwA89AUjIOjesO9Ooq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iDocrCL2vxK4hz2ti4dZf0Ong/FucoBwMXlsDq2B+vxZk4QRHqft3GMWsDfPru9uL
	 PKrryFOTGYUg6+mppw1/MCvN1pqUwUwyfpCckU5FQ52K1uvDoSvIfwFjscGNy/Utzk
	 2DMnLpcF25FP9i6v2WfBb53sI+cKAuBXljMWNpT6GsRLqZpA6fSZDa49FHKD0xnjZL
	 hSyAW0EKrYueBhZ1WP6g2nUiBhlzBRmNJhHRJ36KfK9o4KmbL8zZs+7O0T5pU1S1v3
	 jIphIh5qQouRN04Rd8vMm4ekwsRwwxT5scRTZZBDOL/BVYEY6vpmxdCWYW65WVcWrp
	 StHxGZrd1hHyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E84A54672;
	Wed, 16 Dec 2026 11:36:00 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 12:37:04 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: x1p42100-asus-zenbook-a14: Add the
 embedded controller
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
Message-Id: <20261216-b4-asus-hamoa-ec-v1-3-54a0ac6944de@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421021; l=976;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=57KCuGZoGu3foa3Fkkr3yPCYOfDlii7GTOgdXb8H7QE=;
 b=wPhS72m76yX2lYLooeGlFlOjgyDTlQASpzM+eHYmvIf+GW9k6QpRBlCDpSbJG1qIurFpA8A78
 kuo4PQlGNNSAAekWrnSN41dwxVS4jRUbGSpGbn4uOz9OQpP0pqL2G76
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com
Content-Transfer-Encoding: 7bit

From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

Describe the embedded controller at 0x5b on i2c5. It is added only for
the X1P42100 variant (UX3407QA), the one it was tested on.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
 arch/arm64/boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi b/arch/arm64/boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi
index b5226c1ae370a1278c476941d0d037b3e1318f90..8f55fd2a5fe27e16c6557ca70d6342c67bddc17f 100644
--- a/arch/arm64/boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi
@@ -86,6 +86,13 @@ &gpu_zap_shader {
 	firmware-name = "qcom/x1p42100/ASUSTeK/zenbook-a14/qcdxkmsucpurwa.mbn";
 };
 
+&i2c5 {
+	embedded-controller@5b {
+		compatible = "asus,zenbook-a14-ux3407qa-ec";
+		reg = <0x5b>;
+	};
+};
+
 &pcie4_port0 {
 	wifi@0 {
 		compatible = "pci17cb,1103";

-- 
2.51.0


