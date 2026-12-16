Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439692;
	b=qxlO6KcXgvxnPpFRlhQMwY9s2upC5aIxs9lmPP2++HyMGCDOE28fsF+rxvLYYuwLkOLn
	 VfXyICdYjpD4JBPXyCIyu/xMNA1w8F+uPIwNp/jNGnUpBdORB04BsgL7em1tU/fVbdQVs
	 vEK/J2E+/hgFupuu0rHFKHG1cUYWgeLpKTr+uGAz2qzgeAdlOUDmrzIwlCZp0pEMPN938
	 JD/WvyUoxdDkzfkGPcMVwWc+7R7xoLOOsaUmS8VIXcW7cQ+3mkohJIN1hN/4UYPDDEMm7
	 onYbj0L9eAnw8uVseC1VslINqy5c53Aec7SndEyX5vLzp9uwSagBj8204hemgG8MsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
	b=ZlSXp7fGgyY/6fc4Klcmxcfuf5cIZM8fMgz2nNQfrcQrFv4eytD+CXe4wjGbPnlOOIsq
	 U7eyarPCbtcl+UqabyA2ats52VWYa7ncVL3kk/+mx7zq0VgSfZW1Ym6DBT0rCPLdTPIzn
	 BX7faM6FMQXPiWQG0/Myxm/iq1RBpRwzhc704qP1fHcXuefgKTHHyU/a16pcPu90YsJi6
	 hV9NqputxSLiOW/LBNzwKyvjour4PUwYfiLe5BF7P0CBANkSOfbLPDfMQ2eGpjSgNzWdi
	 R71DyNJYtopPVGp4tBlg43+/seY/GHdsBvI3aF/NCoA8RT6itoX1AGjZpQQhtDpoqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A67606A32E
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 16:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A67606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so6011415eec.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 08:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439691; x=1798044491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=Bd9pQXoo8WV3K4ACq7xugbme8eX4mr5jSPbYxF7vdyuQj+dgf1ooKMZobxmdaJKl+v
         ysGRs0DC4lZq07oVdl9xwAplpSjVgEbQ6S/EIL+hyV1Pmj4kSyI5IaoTJrfkzypjayH1
         5gBlFZM5kzZx1BIJTepLR/D5x+0b+pJJNDsXo415i8j2vwu6ira/WXwO+OzHs7qo6XAA
         KXrFiLxrCyn2Kt0uEEzBmRgpf3TJ30ahSG+duuKzUvZjxylRqK+bZ+56l690ujsQOWKg
         xYzI7yu5Cj2/nXW5lRX3gMqt0PtslXwR/LwSRThLaqYo9hWneFXaEKOwa/oyH2pEMgCz
         kYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439691; x=1798044491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=Q11GU5FdGpard8tNQg1CZWPfrfmcurF4Zr//jzvTouaYEHTupPTE5+uSExpyicG+H/
         dPDp2gfIvq3HZtKUbWxnYIaIn/rMKPOf0sgJ24Pe+CvjHVbGnyl3muYkteVI/kPwqgv0
         KJbihMks92vFxYkLGAowQ2CM5YFBB8obGpzFpVU1/dfkyB73FJ1tWimz5FwUjfxzi0Lb
         7ECgVC8GmvjO1X6/5IHnEeJYXsl6SutL/KRagPef5DlQT97O221NljKZ1ghdT74NRWt/
         qqb/z5G/xXP65ZK0AdbxeYR9F30i0qQSjG8lyeuRucFpoxPggZnNZCKf09X1xoE8c2Si
         AJlA==
X-Forwarded-Encrypted: i=1; AL+hErE7e+vp1hTCueBmuNC30c01w2ZzatdLx2dIXoBngwS+dF7wcn/7VS+9vdWNZ6QQ20w9icVJaefIOhtyRg0p991BTqGs@vger.kernel.org
X-Gm-Message-State: AB4q+uFnv5Ap+5nF/Qhh9FR0X8boqO2CL7WG90Tl7vxMm0fRdA23jieR
	nwZFuJK6jw1mkZbGnC65hmRBWLmbEYuSmUlF6W0KRQ7pSjkk1p8AP1I=
X-Gm-Gg: AZFdTZfklyydcLFnrlNJ6gBvxYPiEH371awmw1Gh/1U2KwuCCgRKgu2ktjefSox3hSJ
	LgF0gQb4aoXgmjtrXvFEJIGAlv4VWzvL0d2JNIPiQlyxCB/Jd3nB2WasH0vT4sNC3VBwcfxfRVQ
	XBhfjJuDthYeXjhBLNTDrJ2nl0GWhqzxjxMLN3t23lhARikojD0HvjDlGpWunY3kkfRLo09PZa6
	sss4IMTrMJj5YYeAT3f6/SjwkKQMfesIEWsZYVF7GRgwQYeLAGqlol12hHf74nD5IZO9ShAGTY4
	5W/OY0SErMSgoXcH3yceCBTLfUrJpLEgM2op6McBR9ImMFU9OHUej5FeC/4wJamVfhSI0PcQo8U
	PeAJROEO+UrAfYATc/5rqQJRY2hduIet6svN65PKdihkE6w0Dato2zRuy6lsHW1UOK3i2WNaN85
	Q6vkjYB838slYreMBfbGDudEg48ED0C07TGJEs1C+MkaFyqjmmTlsQKLsBH788qQxEJNFjohsAX
	e/7uBFtGSxQusJbdTFjvq1H1ZUxUrR2BMX2u6kSo50taSMtyD+YY42qWuLtIJJVFoDKgjX/ijgf
	fWAAHNrQcs0hye2AlD3pJe1XRPJGeuppPFXaLxMW5FKz2kWFdDpBLS/r0t0mSQtefgRb6bMme2G
	0CItyx7Yd0sGVMOWjYm+W75SsYb3AXP5rijs=
X-Received: by 2002:a05:693c:65d9:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a595198e8mr2487011eec.2.1797439690357;
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm12705915eec.14.2026.12.16.08.48.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Vadim Pasternak <vadimp@nvidia.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/mellanox: mlxreg-hotplug: Clear hpdev.pdev after unregistering it
Date: Thu, 17 Dec 2026 00:48:05 +0800
Message-ID: <rc-300c-20261202-vc-208-a44952eafb34@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mlxreg_hotplug_device_destroy() unregisters data->hpdev.pdev for
MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION items (the line cards of the
modular systems) but, unlike the I2C branch, leaves the pointer set.
The data lives in static tables in mlx-platform, and
mlxreg_hotplug_unset_irq() destroys every slot on remove. So once a line
card has been extracted, a root unbind or unload of mlxreg-hotplug
unregisters the freed platform device again, running device_del() and
put_device() on freed memory. The same happens on the second unbind
after an unbind/bind cycle with a line card present.

Clear data->hpdev.pdev after unregistering it, as the
MLXREG_HOTPLUG_DEVICE_DEFAULT_ACTION branch does for its client and
adapter.

Fixes: bb1023b6da37 ("platform/mellanox: mlxreg-hotplug: Extend logic for hotplug devices operations")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yuanfu Xie's patch [1] changes work initialization in probe.
This patch covers the hotplug device teardown path.

[1] https://lore.kernel.org/r/20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_MELLANOX_PLATFORM=y CONFIG_MLXREG_HOTPLUG=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding or unloading mlxreg-hotplug (or mlx-platform) after a line card was extracted, or a second unbind after an unbind/bind cycle with a line card present; NVIDIA modular switches (DMI board VMOD0011) only, and only root controls the unbind.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/mellanox/mlxreg-hotplug.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/mellanox/mlxreg-hotplug.c b/drivers/platform/mellanox/mlxreg-hotplug.c
index 79a9d38440a4..ca10649b3ffb 100644
--- a/drivers/platform/mellanox/mlxreg-hotplug.c
+++ b/drivers/platform/mellanox/mlxreg-hotplug.c
@@ -193,8 +193,10 @@ mlxreg_hotplug_device_destroy(struct mlxreg_hotplug_priv_data *priv,
 		}
 		break;
 	case MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION:
-		if (data->hpdev.pdev)
+		if (data->hpdev.pdev) {
 			platform_device_unregister(data->hpdev.pdev);
+			data->hpdev.pdev = NULL;
+		}
 		break;
 	default:
 		break;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
