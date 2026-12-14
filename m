Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265752;
	b=10T0gmomu8LBqu4EeHHVVrcVcgWjyHBIUZ0aMPsLUvLY6NunowYrz3AV1tB23+JKNhoh
	 V22wPqynXOzpY2lqb68iNUOO45DPNVR6C0q/2MIn4W4XX7fsPQybK9gjTgNuAfIrameIw
	 RgP2CdFAf4JS+//+T3jH1/Jf1i8CgEkuhjT8C17PaFHrrMPsF4fLsLlcGN9Hd7M9PEfwg
	 t04U8zPMkITvSwgE1ZG0IbPVmiux9ke/8RGAIskcHIOYolzheFXHm5Gol1GmoNsEs0SBm
	 x7LBXq64fIYjcXvwOoU14e2oQdT6PnLuwApe/B9AAUnEkb87IM/9GyG+U6dlOM622oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wo5MKvR70XCkVerTcR7xLh9cyMkvF7a2vdgvROGBbmM=;
	b=XruonFf6Iyhi0ke1A7lMZqX1POswrj2gp6z8S3MAB1hHR7WyzIk3P5F1FbjV9welncmf
	 Ph0MY7Q2QOvkyQb+Stlg5L+PhCm5Co5hkoz4+CcdNvWw6xwcXjuyqpJeQCyRRvdg/YDex
	 sxU/QWm1TOLeM5oZKvKL+2o3u90Xwg0kw2zCx2YKfe4I1iMNxPcthhxKbhAxDziXBfuLT
	 xw3exukcucziWEdMxEKKE43WywIQA7oTIasmbTTDzeBm7iJoBjLBBTE9xwpovxS/afUsd
	 fLOxEqzVe7LVTDa6QXaU7fpYMjrC36tOvo8xLNarVrCh0P2G9kgiH1K+kYQuUbU41ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnZaYFQ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DBE606A32F;
	Mon, 14 Dec 2026 16:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnZaYFQ3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797265751;
	b=XhhBPZZWj1BuFKromS2X084y5dNx/jsVD+3MtqgTS7L8GD1L4WRIVgmCQvSmkUEW1bbZ
	 wHcaKZoXgeKFq1T2lZd8gtUTZCxxYMg4+ypFJMDrizmbASylxaWeuNTaNrHsOWQfZy0WL
	 jXaIeTwwNYdjqPVsuRPvgrm6XBthotrXzCfiKYS6RQEWP+uYpwdwyl/gOUJ0dJfgHum1Y
	 Nm8/81wMUMpzWQv/QvKV9dTF02sM018MzdSvouFibFhJRN708MX+xjkyY4ZIJn/UhGHLx
	 NH7x6TmcLav1Slkgse3DDVxMOK2u0kV0UwcIca4BFxItO4uHNN02/hK/FbBSgh5WVhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Wo5MKvR70XCkVerTcR7xLh9cyMkvF7a2vdgvROGBbmM=;
	b=agyd8iPPZTbO4n5zSNNprqgntI+mgNU7FnZjZF72IkFBqLNqHfLevvHabbIexhiMScGZ
	 cuPhS66yB1BorfCdMs1QiE+9zgr3Wj1GlF8KBRe9QZeAYjtXsIEwlmNnrsSqj+GHmv4h6
	 FQAeqOttLllNJDDre98glRslDF5x4srmknA6a6cKyE01fcAy5UsiWavixjNZopC+NnWUv
	 ItKpz4HssW8hO0Pb2+QZ4jWk+aDewQ8xCRa/GrHhvOQNAm+cY7ab+iSFd51Gk2vz2zuw4
	 l0IFMEPpN+SENcOEqAllSAin7Q8y5yguspG79FRrGXU1y7cqcYVzMD3bTjHkKtf94Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C4401F01565;
	Mon, 14 Dec 2026 16:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265751;
	bh=Wo5MKvR70XCkVerTcR7xLh9cyMkvF7a2vdgvROGBbmM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VnZaYFQ3LQvt3izbCUvjngvVbiZd/Oo1/1s7sz1SM1/VWxbF9hTAkdEEUwVaRlIZR
	 oysOwfj/QxCaA9v1Yy1fGtr8iEYJVa1Gpoqa0sYyZFDLNCbKo1Mfg1/fuBQghLtj9D
	 72IQZGlgvKfk37k5BLF91hgt048kUcCEQMrtd2ja3ykUVfX0ES1rj+Z0q+okQVmMw6
	 KbmlMF4j6V3YpYXVGnbU7WFqObv3iyil4/LeBmeiFsHapkz0QFn20ClU9TGloeb3aS
	 F5c/nFS9WWv/Eh3WycQtYeCfTBPwzRO0DS6u28BAK1etIiQ+rWUbEJ572RzWtYMhoL
	 K3IqjiGvGb+qQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA04B53C2B;
	Mon, 14 Dec 2026 16:29:10 +0000 (UTC)
From: Ziqiang Xia via B4 Relay <devnull+xiazq123666.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:29:09 -0800
Subject: [PATCH v4 1/2] Documentation: ABI: testing: Add emdoor-intel-wmi
 sysfs ABI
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
Message-Id: <20261214-emdoor-intel-wmi-rfc-v4-1-220a659792f9@gmail.com>
References: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
In-Reply-To: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, Ziqiang Xia <xiazq123666@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797265749; l=1523;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=YPi53SRn/Zh9Q5N54bVHsdt2ZfThIXfpmrAzoI0vBJY=;
 b=8JClL7+MMpZxmV8eu1L2sCMizbxOsTbL8WNtobFZ46/tgkfaafM0qe1cVphJcGn4O1xjrZ8+5
 gKCIb3srbQ/CSNkLKs/aamNY70F/i2yejUV9IBTDAwNN2sifHiWGYIK
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=
X-Endpoint-Received: by B4 Relay for xiazq123666@gmail.com/20261113 with
 auth_id=1513
X-Original-From: Ziqiang Xia <xiazq123666@gmail.com>
Reply-To: xiazq123666@gmail.com
Content-Transfer-Encoding: 7bit

From: Ziqiang Xia <xiazq123666@gmail.com>

Document the read-only touchpad_enabled sysfs attribute exposed by
the Emdoor Intel EWMI platform driver.

Signed-off-by: Ziqiang Xia <xiazq123666@gmail.com>
---
 Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi | 7 +++++++
 MAINTAINERS                                                 | 6 ++++++
 2 files changed, 13 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
new file mode 100644
index 000000000..9dd1c6d6c
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
@@ -0,0 +1,7 @@
+What:		/sys/bus/wmi/devices/0B30FD67-1B62-4FCA-B10B-50DC7ADE6A39-*/touchpad_enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		(RO) Firmware touchpad enable state ("0" or "1") queried via
+		WMCD GTPS (0x03/0x07).
diff --git a/MAINTAINERS b/MAINTAINERS
index 981eb3fdb..70c976ffe 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9848,6 +9848,12 @@ T:	git git://linuxtv.org/media.git
 F:	Documentation/admin-guide/media/em28xx*
 F:	drivers/media/usb/em28xx/
 
+EMDOOR INTEL EWMI DRIVER
+M:	Ziqiang Xia <xiazq123666@gmail.com>
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/sysfs-bus-wmi-devices-emdoor-ewmi
+
 EMMC CMDQ HOST CONTROLLER INTERFACE (CQHCI) DRIVER
 M:	Adrian Hunter <adrian.hunter@intel.com>
 M:	Asutosh Das <quic_asutoshd@quicinc.com>

-- 
2.56.1


