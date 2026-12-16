Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420961;
	b=sIm2+o7t6z574+lm2qc1J8XftFbJpysTGM1ROtHHH+G7nUodPijl1fxZjGi/YPvGmUyb
	 cMsOY7071/Kvs1p1DsInj3Os9rr5SNlQpwkmYgOe/27VyCJc3cSXlcc4usf6Dq0hnlEfe
	 IwMI2A/6sklpkW4x4h5zKrnK+ZeYsePi7VkF63llkXGfOtG3rDFc+HrW50lXj26+FyfQ8
	 EVzyk4pDbBwfao7ixjaPGgATswfz8bXyCNu4odSx0Ds48AAwCluPj66WJ0Ji0f+KFqMDe
	 puJopLjSF6Wy/RjltM7363aumJHAoXzOXhKOFiynB3I+U3W8TP0pirqf/fNfBkqZOpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420961;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dbvGavSvsAmkbmHAhRaBRoA2iXpW6bH2Plmf4ToKlhg=;
	b=S11/gZdOZD0RdkYFXmTIwERJDZ5+byNNylwRBR7Y9IHGDgUMBFyDBVkilTPBX+R8kt5F
	 WyxPBkBV0bVGOZCutTfpyS9LFOaGEv7uGJ9xxbEWW8tqrik5vA4Vh3v6mycImeRxswWn5
	 lEWQbo3nC2FxQSHj13POWgvxMZlL/Nh9Jl8nQnhqD0/WkmaiA+zGdKuGyT5eoevO5B1x4
	 c91l8WH0ck+T6kvJWxwzSbe0bsrPRlt+ABgJnbYkz/yp49ltKcvm7zzY/zd1hfYIXQ6ei
	 8UIRtgsqj6LHFtyLAYImZ6RBh7XFw1WXY/zi/Sab6NUFRTbpOujptKZfhgGb8EwoyrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB3bUg8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE4C606A686;
	Wed, 16 Dec 2026 11:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB3bUg8f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797420961;
	b=DVv0QV9bf55emAzcZKecpEtuRuQPSyu9KwO+FJffdLt8sU1lCbz2dLHhM3WvfjTtBH4u
	 vXzXrIGWwFGCLvPdg+84nXc/nUJe/nm1XDjY2RVsvAS/RR1cYGNiJ1KIlMmoz4rTIUpWO
	 J/HvUlQbK7dwnW2GjvcfFMaUmqCcceO+5kpl0OJfOeTYtonjPeq3gsLmlISFZvI3QPEVY
	 KUO81025plT44GRepaBshGK2Xgr7rKqTVFBkUwislzKpDBDapYCCPLt1ytt0DRXX0n1Z9
	 7KVRn3HWIWcHFNLGo8yj9FBaqiIypCWxKPexcGNWgwZolM1i/ej12SbEaUsNwI/zASw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420961;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dbvGavSvsAmkbmHAhRaBRoA2iXpW6bH2Plmf4ToKlhg=;
	b=bYPc8cMtcBZDpHpnq77sN/u/gwWb3tajBaAOPt7t1XGmgp72U8rv4gmYmRA4mgxdI37x
	 BVN9ocJPAOuq/odEVoBrt2tfsbym/G7tfZUkEZRWPtla0hhl/oNpBuAIIf/OvPts2cv8s
	 fHTt9epcPVIoivhCV3sKjTmJIH65nTChVKl6kJn3Th/ITYjw3ng2SXR2aiYuqUWNjuHTD
	 DqdEQpfHJ7+7SRMp7eVyk5b73AuZHmdxS9qUJzkZXu6nQIWG4YGSrOvLZ8HAU7k8hwaMg
	 W0olbeCNHBxquN1/UJsZkJMbHWzSAJVQpD3nMzki/ZzdS5HGInftIFsGPMYdQHZy2eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BF281F0156B;
	Wed, 16 Dec 2026 11:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420961;
	bh=dbvGavSvsAmkbmHAhRaBRoA2iXpW6bH2Plmf4ToKlhg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GB3bUg8f+AmTGT1o85q+J2LX6+HysGaqvLdoRPjRWz6y6JmSCjzwXJsX+DF4HmHYm
	 c+OZZuEPJynBli9Q2ZmvpMe+kvbbWIiuAUaqZcdzBqghn0GKLbgnYkuWJw1zPOQKls
	 l8LI1SXWKIaIlesrzhUkRd5o9DB+JgG62+aoqNykn3gKjd0z0yPzl/JpEUaIh81O9O
	 ANmiJb5kMF4AeTNQJ4Ib931CYj/Kg70Fngd5yb9xotCwo5y0+o6r8qJZCkl+c5ttmh
	 MjDv+a1sbvbDS48xu1vteEbQEzM6+5EnJTtnEd+wCDeGDZZmcVJIZBmQm3W7Hv5iH4
	 L2YC4u/1oqKYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B7E85465B;
	Wed, 16 Dec 2026 11:35:59 +0000 (UTC)
From: Alexandru Marc Serdeliuc via B4 Relay <devnull+serdeliuk.yahoo.com@kernel.org>
Subject: [PATCH 0/3] platform: arm64: Add an EC driver for the ASUS Zenbook
 A14 (Snapdragon X1)
Date: Wed, 16 Dec 2026 12:37:01 +0100
Message-Id: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN13ImsC/x3MSQqAMAxA0atI1gZsHFCvIi5qTTULBxoUQXp3i
 8u3+P8F5SCs0GcvBL5F5dgTTJ6BW+2+MMqcDFRQY8g0OFVo9VJc7XZYZIc0tx2V5OuJHKTsDOz
 l+ZfDGOMH94wk1mIAAAA=
X-Change-ID: 20261216-b4-asus-hamoa-ec-2d89232f5b2c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421021; l=2362;
 i=serdeliuk@yahoo.com; s=20240326; h=from:subject:message-id;
 bh=Etd70JXU8KPPIpkk6EgU2+gmdy8AxmY8OwSIdwabvzc=;
 b=Wa4rhgRTADfi3JyImfva+JsnzRTQu2z9sk3doZfQjwRK28dC7mdo9hAETDO8iTSzbupwgoOLk
 oP9DYer1Md5BVVSBuCuN6U6FH+BsHqq2wI/RkSxAkDbhFLeeXvhVGUO
X-Developer-Key: i=serdeliuk@yahoo.com; a=ed25519;
 pk=aWyveUE11qfDOOlRIFayXukrNn39BvZ9k9uq94dAsgY=
X-Endpoint-Received: by B4 Relay for serdeliuk@yahoo.com/20240326 with
 auth_id=147
X-Original-From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
Reply-To: serdeliuk@yahoo.com

The Zenbook A14 UX3407QA (Snapdragon X1, Purwa) has an ITE embedded
controller with ASUS firmware at 0x5b on i2c5. This series adds a
binding, a small driver and the DT node for it. For now the driver only
does the keyboard backlight.

Konrad suggested on the hid-asus thread to set the backlight through
asus-glymur-ec, as on the Snapdragon X2 Zenbooks. I tested that here. The
backlight commands at 0x5b work, but this EC has nothing at 0x76. Nothing
answers on that address, and the asus-glymur-ec and qcom-hamoa-ec reads
sent to 0x5b return only 0xff. On the X2 models the EC node sits at 0x76
with 0x5b as a sub-device. Here 0x5b is the only interface, so the node
is at 0x5b and it gets its own binding and driver. The mailbox access and
the backlight commands are taken from asus-glymur-ec.

Fn+F4 comes from the keyboard as KEY_KBDILLUMTOGGLE. The driver steps
through four levels on that key and reports the change with
LED_BRIGHT_HW_CHANGED, so the desktop shows the new level.

The keys are handled by hid-asus, sent separately:
https://lore.kernel.org/all/20261215-b4-hid-asus-a14-v3-1-ed33a645a3c8@yahoo.com/

The driver is named after the platform (Hamoa), while the compatible
names the only laptop I could test. The UX3407RA (X1E80100) likely has
the same EC, but I have no way to test it, so it is not added.

Tested on my UX3407QA with GNOME, including suspend and resume.

Signed-off-by: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
---
Alexandru Marc Serdeliuc (3):
      dt-bindings: embedded-controller: Add ASUS Zenbook A14 UX3407QA EC
      platform: arm64: Add a driver for the EC of the ASUS Zenbook A14 UX3407QA
      arm64: dts: qcom: x1p42100-asus-zenbook-a14: Add the embedded controller

 .../asus,zenbook-a14-ux3407qa-ec.yaml              |  53 ++++
 MAINTAINERS                                        |   7 +
 .../boot/dts/qcom/x1p42100-asus-zenbook-a14.dtsi   |   7 +
 drivers/platform/arm64/Kconfig                     |  15 +
 drivers/platform/arm64/Makefile                    |   1 +
 drivers/platform/arm64/asus-hamoa-ec.c             | 322 +++++++++++++++++++++
 6 files changed, 405 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-b4-asus-hamoa-ec-2d89232f5b2c

Best regards,
-- 
Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>


