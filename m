Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459798;
	b=3g1ZNBQgqcrZvmE2fJ3dfTu6GSD4HgOCbXWxYFUuak0vA/VlvwfaMeYe4iEU8t3xj4/i
	 ldavcv6EeYMmqfatNBRQy9kukK5eQmimlzQafyU9SpXNMYmOReKvX7rqtlTUrznJsKk5M
	 Shx0d7OUcAnoIz0YqohWYWo/pw1j5JRjepDLCFp4w+3zcS7OCbjBd8sgftvK819BNb7q4
	 r24zKIJpJ53gM6+ueVSzZAamCZ7PRiXQ1+nZqpQgDc+cZkRGSRdWp7r70Ec2JNWMsMNSU
	 eUmDaIkFOn0T6jvj6OAL8i1XigliB/igLOtMLMFo73QahutzLMdH6iPYP+Fz08GKdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459798;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=RVIpbXogJISAmU0IhalFZzX67Uq2o01wZQG2JTKyIc8=;
	b=UFElmBRNM3WPckhjr//SHfQZ3xbIe84IIh6hTkAuidujYLuqdcZuWeFT83ezGGxfXD+W
	 mnO2ZsruZyWGcL1HK9hatrXMU0wjKjxaaNyHoPQKdpeV4yhux4E3puPy0o2rNtpDwZs8f
	 6lrZJHybNdh3EORin/R0GuLCPF5hpj4pQRgvho3fAj6gHIHHg+nvNYGOrRCCVIdWhWOzz
	 Y9JQhyLWuwWJR0ePpI4NGmFcwc2r1XWDtc6Ww4XvAMxdn3G+5i5gr+Uygb+1XmZWnRZmQ
	 w84Abg/pTy2x5nPC669Zu35bu9AbFdHkq3Q9pNxb8g2Ze5pnmES5AgN5FfHe25NWQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=kIegKJVK;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=pRifNI0Y;
	arc=none smtp.remote-ip=188.121.53.56
Received: from sxplsmtpa04-06.prod.sxb1.secureserver.net (sxplsmtpa04-06.prod.sxb1.secureserver.net [188.121.53.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CA2606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 22:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=kIegKJVK;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=pRifNI0Y
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxOlxPmjOcIyTdxOpxQcFW; Wed, 16 Dec 2026 22:23:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459784;
	bh=RVIpbXogJISAmU0IhalFZzX67Uq2o01wZQG2JTKyIc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kIegKJVK6kf9RpwAd1nbaOHdcaV4oohdgsBPT2cnslyhEuEWd+1ki33dADi98QR0E
	 8VYIlY0Wjddri1NYfSM0Yri+TOnSxyMGd16bWU9NM/JmIjiD8ETkI8SEerejA0Ja6b
	 gc3dGBw25m6Q5zIP6xst7eEvP3gFF7Oo3+XLlbp9d37gwQh7g8PunjWgAJwxpZ/OQ/
	 nwwayNwqz2DrozrUig/TuCr3p3MISe+ApWCXcCeVyuP66vT/0nwFwIXGSXYCQ/ooxg
	 TfMs0JWLhtnPspJw6kNgQyuicOW/gO470gzfPfUHcKT9djXyYk9QZXxUsL/CZVW1Il
	 VfcLBnmDbzLZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459784;
	bh=RVIpbXogJISAmU0IhalFZzX67Uq2o01wZQG2JTKyIc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pRifNI0YEh0ppOynC9qQSgNgJglytpaG+f168A0NFJlBWs0+gmwkgnMdCUqLnPMDP
	 IHfTBA9F+ERT5QWTuq8YVbnPBkbWeICx5nrsmeusmPCivYIAw9aT+JY0LqpuUt0l6D
	 w7v1BVDNbXcUtyz+xShiSSifws4REonbdRyREapAiesnWSKe8UufWk2DskfvVp/Yak
	 S6iW0dqQWaFcq81Bg11klwTzDC+xYZnSnjF4gv7LkEJZ2HFSVdZ0Tf5A4jlLwXo39X
	 izq9SzCbGV2R9qXvTNrX0xCJ10PeIc+8nRDToGOpEGVFPq8MvU/CbvQAPZzicZ54GL
	 PCD7Zfl3nln1Q==
X-CMAE-Analysis: v=2.4 cv=Zb6IpcVA c=1 sm=1 tr=0 ts=6b230f48
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17 a=t3YNmgBSAAAA:8
 a=Vvb3TWMM-0adL_MJllkA:9 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: ec0ba7e51c82113d09a5298c3dd6afe8:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH 3/7] platform/x86: acerhdf: Restore firmware fan control after teardown
Date: Wed, 16 Dec 2026 23:22:32 +0100
Message-ID: <20261216222238.58175-4-peter@piie.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216222238.58175-1-peter@piie.net>
References: <20261216222238.58175-1-peter@piie.net>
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
X-CMAE-Envelope: MS4xfHI3qpQMhzhT9+8tAxXcpQp6IUlo2aPi7cz2QzDg4L6aMsbkqXAc9AnpJHDh9jtSQuQxbyctQ1SSgAqReFlFbDe4jOPcC7Z7Nqi+rU4ikZpPs2vLAJO5
 hHWzBAittJH3z1oKdwZVdTJoGCkj29NTljlVzb54IkFOcZg5R8fh1DEUSez7NdSdGem+8HN7DgnKS0ez8IeJV5P6Hh/taJYy7Nrwf4k0AuosQt+MVWGsjyeC
 jORTpiShGdAq2zjlxeUHTycWXK/tEasoqDUFcPo8FAc=

acerhdf writes AUTO before unregistering its thermal devices. A pending
thermal update can still request OFF after that write, leaving the fan
forced off when the module unloads.

Unregister the thermal and platform devices before the final AUTO write
so no remaining driver callback can override the firmware handoff.

Assisted-by: Codex (gpt-6.2-sol)
Signed-off-by: Peter Kaestle <peter@piie.net>
---
 drivers/platform/x86/acerhdf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/acerhdf.c b/drivers/platform/x86/acerhdf.c
index e3ca3e22bd0d..39e8a9fa62a9 100644
--- a/drivers/platform/x86/acerhdf.c
+++ b/drivers/platform/x86/acerhdf.c
@@ -37,7 +37,7 @@
  */
 #undef START_IN_KERNEL_MODE
 
-#define DRV_VER "1.0.1"
+#define DRV_VER "1.0.2"
 
 /*
  * According to the Atom N270 datasheet,
@@ -718,9 +718,9 @@ static int __init acerhdf_init(void)
 
 static void __exit acerhdf_exit(void)
 {
-	acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
 	acerhdf_unregister_thermal();
 	acerhdf_unregister_platform();
+	acerhdf_change_fanstate(ACERHDF_FAN_AUTO);
 }
 
 MODULE_LICENSE("GPL");
