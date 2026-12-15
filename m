Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315910;
	b=zZwgm9imFj4aW//3OWM8VTBh0l4gyYTKUoCFdw16J498bq+l9+FLy/4GLCRBEaSaMYza
	 3fhgL6d2WRBK334BdswvPJAiTkK9cXfWynlbm9kNqNqalMXZzEPxL2VHghwwn+lKgwdjY
	 Mxnd1bTPK846zWurxgoWz4mVR/Ia4DhLgqrDAW9YqDiCqHI4XYP6Q0NHsrUcngPmn4AlX
	 Z7FVVcgOFP+bCMbvwEi27nD2WWw0xVRUkPgYFl54DIhtALmhw9RIrRrlp89W1wvgaGdSu
	 CB++0nAiWCHY2Slu0zF2CTWLUMxHPICP+fmKlkZm/xLSYdp0H49vs48u5DvC+g+c0bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315910;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iuoUlLfHHhAjNNU2Dm7IYjABp8BJJbDwdJ8OonXGZiU=;
	b=Idn9UfKdcXqIkpmaxf2TNi5PnGkPNeNSaL7TrCYQ5YFRddvVuE25Nc+SK3JMECLF6wO3
	 PWzl07Q5XqpUHHwQbYWLthdQMeb0CH3MnR7ALfNdZKpzMVA2UDdSleIahfma2oIyfRFol
	 ef6oi64TpQellhAuaZBCSbLXX4ld+6xh5N0WcyslnnWO2fiwo+UQjCOeBCB1fY5CjkqVf
	 Mj6PGh6XkKlYTUSmOTG5xBJedqthwCpVJZJIpXuBCcQcLKYXfJIT+fcDuUKm2uJyyF9up
	 cB87wwctALbQyr/WYYldmmqIfDoOLXj8i72jHfHyO49JOykPprmjZ42RKGfsjvRXRRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWgLJzZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE06606A31D;
	Tue, 15 Dec 2026 06:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWgLJzZF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797315910;
	b=iDUnhOxgmwBlhK64kbP9F5YuYpsPwc3kHGm9pse7yRoqtk/IaQoVc8F8eHLmvjGwP4W6
	 91/4R/2h9pRfi8gm2xlk4aPeJPx2ulNzWHjlD9zlTh6iO6ABBLpvniX0oQSuLIOPsuyhJ
	 98xS1VbSCiCPbGhpMKDMmNhWnW1uchf2MmN1ZARlNupO0k566mUuY5UGU60jQ5nsersI9
	 0I+SpjwxwI+277SP4WldYDtqato+W2lBdisBPeDNNt0U8JyV/JLg77K6H1yNnZkWxvNxc
	 jRrcTq6ZOxpndEEMw2kKh3frUYOGzPHhIJFo7vN4piKNc8bje9/sjQTerlMS0rWwV6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797315910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iuoUlLfHHhAjNNU2Dm7IYjABp8BJJbDwdJ8OonXGZiU=;
	b=YBTnDAVvw+p+FoHr0Tl6M2b7RQdECapb6xf9UFUX9Ry77qXkO/WOKdc7knIJLH4UmNov
	 pWwcqyNFKf1vE9c/gdsqdB12mYBum9OEKX7x/O13nbWqFjtDMG4aobATGKll9GR7fhO6w
	 yiEUdMhwIzN2dj/HcztoeGTjDWmUHU+/X2heC4VA89Y+olAx4IEJZk4+y0wikrjIZjIls
	 PR8KVvrT8xCAG9WT6YPkuvWYTZJyZYSiGvvtnvCdc3M79YRJX3OcpgZ8fgUN5jjF7hDcW
	 2G/yFjb3t3QQEYcC/MfkG34KJ2wTeLR1+cDZ21Anq3c+9iqHsh/Uwqw64Kv/vidXzBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9DFAF1F00936;
	Tue, 15 Dec 2026 06:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315910;
	bh=iuoUlLfHHhAjNNU2Dm7IYjABp8BJJbDwdJ8OonXGZiU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SWgLJzZFul+4w6Mr9VGYta7n7OpbMIQMY97BTuBaz6xOL2IjXn0VyXs0al/6Gn3V5
	 ZTgsCpd947LwQ/geRALdSkpQkaz6ZYdZVi75bgn4UYPq/ElmumNXofR/sES93YBRkN
	 cVtMtmbkcdOZRECVoZyGYO/Cy59hchrBy+J74lopPF8f2iUYGnDZ53yBg66RPkBTHS
	 +OI85VqRiqpvzKru7+OKYc2XRukv/vq+vqQdSm1+QdO23k+Y/+qiAt+e56dbhw46iH
	 Zc2KcPNioLqMu64b6ynu90LYL+6Kyd/zFb3/Yoa8TpgeJjhH5PCOYWGGH+BCqzYlql
	 jAiGIrS86XRYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B7A953FD3;
	Tue, 15 Dec 2026 06:25:09 +0000 (UTC)
From: Sourajyoti Basak via B4 Relay <devnull+wiz28.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:55:03 +0530
Subject: [PATCH] platform/x86: ideapad-laptop: Add IdeaPad 3 15ALC6 Ub to
 DYTC v4 list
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
Message-Id: <20261215-ideapad-dytc-82ku-v1-1-5a52436d6cef@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1lOwFYt4lWEWsYkaBUdaK4p4d
 6su3+L/AwJ74QB1doDnVYL8pwT9ycD1OHWshJLB5MZqo8tExhlJ0b44VZkxKkJLZVvltkCG1M2
 eW9me5/f3OsRmYLfcIzjPC6iPlj91AAAA
X-Change-ID: 20261215-ideapad-dytc-82ku-da6d5f8063ae
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sourajyoti Basak <wiz28@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2836;
 i=wiz28@protonmail.com; h=from:subject:message-id;
 bh=XWUL2uejvO6mWjM/SXwINOi164MFy5TKHX1mnlIZvQM=;
 b=owEBbQKS/ZANAwAKAVFIHiywO/RaAcsmYgBrIN1EdGrpFtVQI38kd2gaf0kIZISuU3rB64B80
 Vft5xquM6+JAjMEAAEKAB0WIQQgHAwNVCJBw6uKChlRSB4ssDv0WgUCayDdRAAKCRBRSB4ssDv0
 Wv7gD/4gIjifP065vt2W8dkD2zMYxH6P7qX2EpLELG5J71Z/PV8S7m6VnK/hSS1JhmbDft8gjVP
 Q0NSangTQScu/5gpkix2JbuZbDf6rrDNc9KQTGXPQrdUu37p+XgQX1t4+ONZDBgCkqDAM0hSALc
 5Ec18UDLXMnibw+gjjK4lq62+Rxxzf7ugFyhyloa61iYqRzyyBuOze23VX3F1ThGTDsHvOBHbg8
 sniH1RmDkpKeLFqCfZifUfwWlu1o3Ukrzn+3on9+AXrcTQJpT6wNfJPku5b0+GdWQ0bubznceWo
 JI2N7fjCGW4agDqmhtxq3nvDpyPzF/lxwsc3GZVIcH22FRZTt84KBucRk26FTPFbYW2+CfjQuat
 PUxlUoRR7pet+BegXjfIuty4fi93dAbX8nK+8iffUPBw+jZ6io23dFdIyh+4+sDmgfPDNrjBhQX
 I40B8xmP+CuXIYaHp/HbyANWbbatL7JOZAzxAOLHtiGPKNQyqols587p+0CLlKhZtWB7YvSTg0Q
 eAy6S4EGNI/ge8hULde1xzxs4RbP6XvJLwKvxTnboUAs60IyHerNJy4G3dRqt28yqKzRzJ07M0t
 nR7J/PZ+LI3f4xLSLJ58j20cPHw+QpNB9lYm2KaeGAjsQA3rJzzjuaMRFehUrg6OE/nHv7uA9KZ
 FVmugmW4DX+ANvA==
X-Developer-Key: i=wiz28@protonmail.com; a=openpgp;
 fpr=201C0C0D542241C3AB8A0A1951481E2CB03BF45A
X-Endpoint-Received: by B4 Relay for wiz28@protonmail.com/default with
 auth_id=1862
X-Original-From: Sourajyoti Basak <wiz28@protonmail.com>
Reply-To: wiz28@protonmail.com
Content-Transfer-Encoding: 7bit

From: Sourajyoti Basak <wiz28@protonmail.com>

The IdeaPad 3 15ALC6 Ub (82KU) implements DYTC version 4, but it is not
in ideapad_dytc_v4_allow_table, so no platform profile is registered
unless ideapad_laptop.allow_v4_dytc=Y is passed. Without it the driver
logs "DYTC_VERSION 4 support may not work" and desktop tools report that
power profiles are not supported.

Add the machine to the allow table. Match on the product version so that
only the tested variant is covered.

With the parameter set on 7.4-rc6, the same all-core load under
low-power, balanced and performance settled at about 14, 17 and 24 W
package power, with the fan levelling off at 2800, 3200 and 3800 RPM.

Tested with the for-next driver built as a module against 7.4-rc6 on
BIOS GLCN68WW: with this change the three profiles appear without the
parameter.

An AI assistant (Claude) helped write the test script and
draft this message.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
---
Details of the load test mentioned in the commit message: all cores
loaded for 150 s per profile, on AC power, after 60 s of idle, one run
each. Averages over the last minute:

  profile      clock     package  CPU temp  fan
  low-power    2.85 GHz  14 W     61 C      2800 RPM
  balanced     3.03 GHz  17 W     66 C      3200 RPM
  performance  3.42 GHz  24 W     76 C      3800 RPM

With this patch and without the parameter, Fn+Q switches profiles, the
selected profile is kept across suspend to RAM, and switching works
after resume.

Other 15ALC6 owners report needing the same parameter:
https://discuss.cachyos.org/t/lenovo-ideapad-3-15alc6-power-profiles-unavailable-until-adding-ideapad-laptop-allow-v4-dytc-y/32862

I only have the Ub variant, so I have limited the match to it. If
someone with the other variant can confirm with their DMI strings, it
could be broadened.

Independent of my pending battery series:
https://patch.msgid.link/20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index a28e7f8df..feaff5eb4 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -1187,6 +1187,13 @@ static const struct dmi_system_id ideapad_dytc_v4_allow_table[] = {
 			DMI_MATCH(DMI_PRODUCT_VERSION, "V14 G2 ITL")
 		}
 	},
+	{
+		/* Ideapad 3 15ALC6 Ub */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_VERSION, "IdeaPad 3 15ALC6 Ub")
+		}
+	},
 	{}
 };
 

---
base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
change-id: 20261215-ideapad-dytc-82ku-da6d5f8063ae

Best regards,
--  
Sourajyoti Basak <wiz28@protonmail.com>


