Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107722;
	b=ivexBq4DQlFinhCQuks60rRX/lmQvnya+YPZdhyPZcwPzXhz3J4QLB8aey+OmFYLdZDb
	 2OP6d/DJBJd+L3L56eOA0eGSs8oHqGjwhPLMmrdChC5KR97t2u8C41WQMIndBPP74jG6h
	 mo6yugRscOJGHX62wjJQz6El0C/QofFASNXFsmLxLebWOE/TOL2AHv/K31bGW/d+uxh6U
	 aRJ8ltqF2bmHBw4D95RLDQxH27AS5uiUDp6edtMga1tIcb7TQKyaEgq8geHGzFVqR215t
	 zHzsoVHs/dGei4G5qwr0l5MK8sH3NLnNxJDssK1F+cDJB8zQFQES8J3K7IVedALdNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107722;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JQyY7jpbK7kWAxXNets/2p5NupM8NDSC+j/HHTPEAVk=;
	b=G6nnta7ojIlB7EzlRy60KkJIlcDfoV96vto482RX7pih/sVJ8GwMhWnwV2xhJ5YyEAC6
	 nIbbLSetJADXDcVD7XjYGF5/Zv185TkQrerLwzQPGDXLjy73efZrV4zC3HLkXg0Zhyazr
	 AgnwPyqj9aQLq8Jnp3tVaCay65eLOrZlY3a2vmQT6E+vchvbx+aSk5QRy48ekolGwnlRl
	 ff799R2icxVaYJ8nQur0eVycKI4DQjd746CbIn2KN4Zo61XCElDonXSwv0jc/Vk/irbW9
	 /YIiagS02xs5u/1MnVtlouF3oQLwzDTWgaP3vgG3TVEQwE5kcWoPNvpjH5wD6TyiboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=OUZirSrH;
	arc=none smtp.remote-ip=195.121.94.186
Received: from ewsoutbound.kpnmail.nl (unknown [195.121.94.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E55606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 20:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=OUZirSrH
X-KPN-MessageId: 87ba36cb-f66b-11f1-b88d-00505699b430
Received: from smtp.kpnmail.nl (unknown [10.31.155.6])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 87ba36cb-f66b-11f1-b88d-00505699b430;
	Sat, 12 Dec 2026 21:35:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=JQyY7jpbK7kWAxXNets/2p5NupM8NDSC+j/HHTPEAVk=;
	b=OUZirSrHzn4j3KG4IxwGXMd5Lb83Z3yJUPfX3d+nkFaAeWUb1iwYj9fw36HXjv+9sUVr1ojrm6Ik+
	 bqGGo2mx1nW2OQWZFPaQSVVXeYILW0ZPQvUsSSMVwVNxFoR3F5RY/Esr5VpH0ZC7ajGDIpwc/Co45k
	 y9wkP2Msaufew8xY=
X-KPN-MID: 33|b3yp4EikAml535JRvOTbskT/nw5OuLvU3L0ZJ4ULHLMQLhPTRQmHHZWbR1UQgzE
 MM1+G+wNZVWGXxY1I+kMMCDG0fKGQF6u4hUs32jpm5yY=
X-KPN-VerifiedSender: No
X-CMASSUN: 33|NGyJC5LQRPdQHJ5lb7HoXTya24vn7A6GokxIux/zKJ7vvpzTd/ZP9v1IuTjv4qW
 NdB/PkVvYzX1J5zfgDRFdgw==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id 87a20345-f66b-11f1-b1ef-00505699772e;
	Sat, 12 Dec 2026 21:35:12 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH] platform/x86: acer-wmi-battery: Drop newline from force parameter description
Date: Sat, 12 Dec 2026 21:35:07 +0100
Message-ID: <20261212203507.1486482-1-jelle@vdwaa.nl>
X-Mailer: git-send-email 2.56.1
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

modinfo appends the parameter type after the description, so the
trailing newline moves "(bool)" onto a newline.

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
---
 drivers/platform/x86/acer-wmi-battery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index a1c8841731d9..75e9cac88c08 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -45,7 +45,7 @@
 
 static bool force;
 module_param_unsafe(force, bool, 0);
-MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");
+MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices");
 
 struct get_battery_health_control_status_input {
 	u8 battery_no;
-- 
2.56.1

