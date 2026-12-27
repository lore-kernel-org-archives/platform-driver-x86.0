Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=qg1qOmG+sHVRVJtKtt4dasmiX/4Iy5L9ZIRqM80/wObO8AjabD7x59xyzEh5EGcu6PJI
	 YxYT9gX0FTlOqfMcCkppruOvt+vousSJWlU2svjEis6VHbO5szY0FXwW76VpdneEnnMN4
	 tdGrv8BYjGRmG6O5/9liglju+NFZxTm0NMBNCJGEeGSzZYjjU7S9SEqfyyYSltWrrpvxJ
	 ypUe4KF93XKIDG82/Z9o59y/2Jr6C+puMw42Qa35DbAfHGsqD3ahA/J9VzvpgN7gZqpxE
	 LFOYZ+PU6BYseYLC9t4mgZ8J5XrmNTlCfHP4KPGIJxy0RG9FluQdlcwt224YVFoPWbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/y/sN1836rr/XXdbdTTVAQ9zJV0KlQT6UeubDdvTXQM=;
	b=5bXpgwqpaRQEJIfpz6xEKOMIi57ZlJISw6eyl/jFagi1VJScE582UF8KX9oVYq440An0
	 8+pdKfMLi65dNQvSgVYndfnpJ0e/YL160MpakCPJ5LFtc0ujcddodDImvFIanO2HpCx/N
	 1/sMc3aBMvUR6ao3/b1WXIx01cN1bOx85v9FDFrsgsCrgjOh5f/zDwZZkp9tfwq+S6h0u
	 yqIBODSazDXevMnnyVpQFwYdpA70lTDmCDCBQyGLOHEIM7gp8/8r3NOgU9M9ZecCgjMCQ
	 YUNwd3Nv+s6UkPYXRktAZCG/uW7jUhivInVwIFTnFfTACbTrNiMYbMM6DlRqXbWmRkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv01z+7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D540606A33A;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cv01z+7i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384881;
	b=Vts9oc72vQgd3rb6ByyJ0BngNrjmyOZr4trgOlXr+yXuBJPZKx8TdLtftb4A7T1/ZF/J
	 lOfYm23sm4KPRGdFiP68OlecbPq90jGjRNrMFVrj8U7Bk58EvH9LyG21Skt1Dfjieoz05
	 mpU6LRf+Si1Ib/69sWYwlaC0i1jbonig+RRcuPk7kx7gmuqElDsPwLvNwzhWT/+3EPRmT
	 gcsDfjT5Thhwekh1OflA/A01iERv1P/xC2LMLJonI2gZrFos/WbX3PZPTHU93GTVgF7eA
	 V6h7I3tzmsGj3PNtMeO6BZ6UUumxc1fJEHFMT406clxJVmNj+y5rRa2+Gonf5s311Cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/y/sN1836rr/XXdbdTTVAQ9zJV0KlQT6UeubDdvTXQM=;
	b=3HtXhMnnSig+5yFvSBszlNnkmWo3ystgwSAYd59QkeaWZJIAMdp2q48cQWeJ3HNzpwOo
	 DDCv7rA+3KWTlweVSTEzauGeiw/V/Ob2TgwVXEk0UWFhxIKUUsCm31fwjWIFG2/8T2P9W
	 LsvocpI9j6HjfEEgRZ3oNJazQ+mhrjkDzEIcmOk0UnPtjNVpaeXAPC3r4B4Rdioq/Ovy7
	 l/+crFlKpOfo8F0iMR5XmBQzB1rEs8VUd7OqePAEc1AmLKLApuhi+h+ZFASPg81ITHqGR
	 B0qX4rkUwxAsSX/4Jk7sGjmLcqbVH/HFozxuc84RcZfA/ssPlw2CesOhNkriYA7L9cw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA8001F000D9;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384880;
	bh=/y/sN1836rr/XXdbdTTVAQ9zJV0KlQT6UeubDdvTXQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cv01z+7ianDEy87EjVf2w8dg3rnbjv0y5T31lgKBi31Ei8XOVeOIS0rK+hrOPO4tF
	 OrVwBsC9P/qufKp96KzopAmKhE71iz3+5h3591KR9l8mvTM2LE2NX+oqa3WeksPZs1
	 uNzqiJcHQJIAK/jRaQMwikTtqXXPj8L7FviapR+nW4y69mH32sxJkPBSQSBU/8UaiX
	 tSiQtfz8no8WGDBlcRMsydNrbZNh2pTs05yqUBcKg4xRhboF2hxpfcZuSC9l3/xpq4
	 c2jf0SfldqKDYVuseup6rAkZoz1Awvh7ydW9aSwQfY6LY20KryOis4lnfVI9zAlWmc
	 btQpJnUKyyLTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E5305810E;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:19 +0100
Subject: [PATCH 3/6] platform/lenovo: wmi-other: Add IDEA4003 to battery
 hook deconfliction list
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
Message-Id: <20261227-lenovo-arm64-83sr-v1-3-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
To: Sergio Melas <sergiomelas@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Jackie Dong <xy-jackie@139.com>, Dave Carey <carvsdriver@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=1249;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=Tfn9QBV0mHZBGNzCgUmmeTK67tGWxF6hOY1iLb5dUvY=;
 b=8kLlNPGqdI0U9tYId6JCR0Wg0ejwWeaH4qTJrT0ivmBUIgArv4AVHbGKMlJNL6PPYFNf9ZBLV
 3u/WvFOk3qXBW3XKu8KGubKxobJLA3tgR6k+KJdInt0PXbwswVITvQG
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Arm64 Lenovo laptops with IDEA4003 implement GBMD/SBMC battery
conservation mode via ideapad-laptop just like VPC2004 systems. Without
IDEA4003 in lwmi_psy_deconflict_list[], lenovo-wmi-other also tries to
register a battery extension on BAT0 and fails at boot with:

  ACPI: battery: hook failed to load: Lenovo WMI Other Battery Extension

Add IDEA4003 alongside VPC2004 in lwmi_psy_deconflict_list[] so
lenovo-wmi-other yields battery hook registration to ideapad-laptop.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/lenovo/wmi-other.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/lenovo/wmi-other.c b/drivers/platform/lenovo/wmi-other.c
index a1ed4885bf..498be0a103 100644
--- a/drivers/platform/lenovo/wmi-other.c
+++ b/drivers/platform/lenovo/wmi-other.c
@@ -970,7 +970,7 @@ struct lwmi_psy_deconflict {
 static const struct lwmi_psy_deconflict lwmi_psy_deconflict_list[] = {
 #if IS_ENABLED(CONFIG_IDEAPAD_LAPTOP)
 	{
-		.hids = LWMI_PSY_DECONFLICT_STRS("VPC2004"),
+		.hids = LWMI_PSY_DECONFLICT_STRS("VPC2004", "IDEA4003"),
 		.methods = LWMI_PSY_DECONFLICT_STRS("GBMD", "SBMC"),
 	},
 #endif /* IS_ENABLED(CONFIG_IDEAPAD_LAPTOP) */

-- 
2.55.0


