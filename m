Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117215;
	b=TYMDJ69gU/INNFTeHWqTuNdrGuWSBL+1LeOO/xwMOHUlxOBZnJrX69Obj8F9qHpEqHwH
	 8JoFnUTPTjwPIzILnawoKzK907ALFkOU022EioHHcyQtgqbSrTOOtwBaAFZeUlwWKlPT6
	 LS7Kb72zRgN2ol/R5uLYU82JTDHTlxikUN+wi7mLNwrtLPMFXvZpWyR+/NtoTsVMdmhS4
	 56TfRw4VdMqEnfXO8MY9JC+xOcpVp2MRCtLn4SxIctck6/lQenAZgSAebdbdFG3Gf2zOU
	 2CWWOXF75x7+lfgYER60TlHlNsmhQEPaoINfm3Fn57PCZbuw1diJ1AB8geVT8vi5Rkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117215;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hE+Pen+DD90yDx7x9hKq9wAZIYkqq+HQjOkEXXdo07k=;
	b=t+fADeIO4C+r1qYig2ZLrUxi3vxJstaKkVumEkzj3bQ65fjWhvPkPyAuQ6cEUz/FTbaR
	 HpC18yp4zJlI3SJFDHU5mmwfnLpY6wzArfwqp4qpT2pI5iJPHI40dayULZLKFKWobNf/k
	 7b9LutWnt2rrmiRZnrsdBph9rQctUrHxqKRq+B9YE/SuhMnrp+OFT4HJ5z2garfmuHlBI
	 WWocYWM+MSH++RwOFcX2KPH+sFHZ1NSgl7nMc3kz+A70HvQgqAB634QSfsg0Cium8A1w1
	 fwsTxF343Rvc6K8bCvUYv+DQdxAiSP2kW2gdGn2BFefUT7AX8F8xOqtS+/sx7EhHr2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6npqYB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6F5606A31A;
	Sat, 12 Dec 2026 23:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az6npqYB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797117214;
	b=tow1r9jjNM0DaCuhlkX7XCeGYA9qj1twnSbaQ0uh47Wzi5AfouGUniOeF68sFyW7Z9cQ
	 /OuYeKQwDyPXdmvPcVdLp5AzbX9L0gD0lhqX2j3DMP9Jk/8rFtX+VO6/7gxPJr5Pyieoh
	 +d/fW43akFGpUKcmMiL7e3SQq6UXpLAz1ixS2rF9ewUXT4SNabglKVVegS0dbIu+FO4KZ
	 Ii+QFRhHW+XrMUrrtD8gxSBkeRI2asKA1OUQTMSnXXKofr5v6RpTnBe9P71wcngsGysQ3
	 sHMZPHs61TKG4wbMSYerNRVkVJMSIkPtHuB2QGB/SaaluLlQ60l/X140YPyXPSLUVNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797117214;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hE+Pen+DD90yDx7x9hKq9wAZIYkqq+HQjOkEXXdo07k=;
	b=UQiPw3dCyv58wDlCGnU+1B5Q4ieizg/GZPy8lMIl9WruC4j1GantZ1Rk/QxCof5znSzX
	 SQBHvKE4qZaCxOaKmFSAzw+b47kUAY0OyrOFts0Ego21dVXVoJ3jTIcaE25hbcfNcpP3E
	 j5Qqrs9SnUoc32cHZjyeQWqv0NaJSPQdpD0gqrCe/EeBJGP6yrhd9PXpm7f4Y0xS1FVEB
	 6KdtT1pMOtyFFs+rbwhCkf4nd/NllSCpsSR58vbWJhdRvsM6WGYZ9m718kIBHKf6chEaI
	 n53oPdifcfOSiccFf10q6hAMjZT1Wmx8oc14MvpebebrbgAoqIcCzoRTfDzZFFrwZ4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDB001F00936;
	Sat, 12 Dec 2026 23:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117214;
	bh=hE+Pen+DD90yDx7x9hKq9wAZIYkqq+HQjOkEXXdo07k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=az6npqYB6rGr/mWmcLtTlkNqIQY13Xlsu6T+MnimKqUkAlJjrdn9QPbi58HLwvsOq
	 5mlFssSQveaz1HyHIs5Att/Ivwmsz9nuxknqeTppm+JOX3nrqjsuMjYZiD4GPGCtor
	 +eqxjQQjF5cfBo+jNoAv4n+K7iYyLzEsvoAujD3ZTEnMTyICDoH6JBcdbF1s3nQz3p
	 86qR+juJShH+QB9vAGeqJj9EDMu+JxFgYnOUUesK1BlQpgbJcg/1/DGk+Noz/hnjGH
	 i3yHAg05jRDFXt8Uy/W/nmeS8mnjbTLF1dxjH+JQxS/8ujbZ6d3driLvo9ewBezWbn
	 XhrdaCRoWvX9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D4365310E;
	Sat, 12 Dec 2026 23:13:33 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 00:13:29 +0100
Subject: [PATCH] platform/asus: asus-wmi: Downgrade fan curve default
 warning to debug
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
Message-Id: <20261213-asus-wmi-fan-curve-debug-v1-1-d41adb5db4e0@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvgxFLQq4iLNPnbjmCUjGmF0
 rsb7fJbvLeSISuMLs1KGbOaPlOFHBoKk08jWGM1uaPrxMmJvRXj5aE8+MSh5Bkc0ZeRW+AcYxB
 pY0c1f2UM+vmvr7fdVvo7wvv3o237AiLmJ358AAAA
X-Change-ID: 20261213-asus-wmi-fan-curve-debug-4ee9ddc114d6
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Armandas Kvietkus <armandas.kvietkus@proton.me>, fxzxaxon@outlook.com, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797117212; l=1682;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=lT5pfMsq9bfaYFjET/LzlyPkPQzHYDMe3T86LB+GCaY=;
 b=8YnzzYCqgXc/TkBmGJDs0QKQYTaz0YG5XnAiK9y4pqHlHh4ekTh+1WRu5G61QnhSHE8iXXuDI
 X1jEV086qKUDkn2F+3eo3aF5Q0zRfNwRQgfJMYkdvq1U2jVqNpwrTnc
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

When the firmware does not support custom fan curves,
fan_curve_check_present() probes ASUS_WMI_DEVID_CPU_FAN_CURVE,
ASUS_WMI_DEVID_GPU_FAN_CURVE, and ASUS_WMI_DEVID_MID_FAN_CURVE via
fan_curve_get_factory_default(). On unsupported laptops (such as the
ASUS Vivobook 15 M1502YA), asus_wmi_evaluate_method_buf() returns
-ENODEV, which fan_curve_check_present() treats as non-fatal, yet
fan_curve_get_factory_default() logs three pr_warn() messages on every
boot.

Downgrade the log message in fan_curve_get_factory_default() from
pr_warn() to pr_debug().

Tested on an ASUS Vivobook 15 M1502YA: the three
fan_curve_get_factory_default() warnings no longer appear in dmesg.

Reported-by: fxzxaxon@outlook.com
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221441
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/platform/asus/asus-wmi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..100274697 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -3672,7 +3672,7 @@ static int fan_curve_get_factory_default(struct asus_wmi *asus, u32 fan_dev)
 	err = asus_wmi_evaluate_method_buf(asus->dsts_id, fan_dev, mode, buf,
 					   FAN_CURVE_BUF_LEN);
 	if (err) {
-		pr_warn("%s (0x%08x) failed: %d\n", __func__, fan_dev, err);
+		pr_debug("%s (0x%08x) failed: %d\n", __func__, fan_dev, err);
 		return err;
 	}
 

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-asus-wmi-fan-curve-debug-4ee9ddc114d6

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


