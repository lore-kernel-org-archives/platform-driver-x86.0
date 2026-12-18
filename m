Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615422;
	b=5nh5DCwdUFd/KNsE6ulsnOLnY+Y0XMO4c0zAP94d2E7Dt/wFcqTyVXH3zOTTtmkg1S0p
	 FI/h4L4/5AW2ol9Ixq9hzPVAc8i8Pgpgivr54HJNE9nDHH8ri52nyR9BaLQaQikeD1+kD
	 JiKCXw6N/6Y04+u8/8BZEwCFTjP2fvZMky0tLqRH3nw7aWg+LTjE5Qxj5wwfjHG35s7TJ
	 r/FM94b6s7E7ZUelKet4HjmUWrZlbH3e1J9F8075LjxTiieAbUZ4i+XwYqKBIrhC20y3f
	 G/MuQIvb0Sdau2h50/q1NawYdWlNhBgB9MbTW2S/O5YpzVZ/i6EFvnhZYsbX4PAO4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615422;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3qeO6ydQKjDG3TeDzN8Ci9TXwUXpXrPmVqLC7tYnwyU=;
	b=DaVCX9A2g8AzSlMDYtb1T8da+Xj/xtNytml9lfSJgrbgwyCOAFLkr6Yhyrcnhjz8dBGb
	 vBoOpcVI9Dwes7K/ZlWEUmfMikTyc3FrSOrPWmFcJ/KR2LuEC/OSELg28c6CsTcUgPG4Y
	 0V+oeDrGfK8t6z4hrkp0e3SKTq/ppB44q1cKPiYzm4vjbSJ3az4wT6FW7G9MdHFc8s4tl
	 Anx3Gf8RzcfBM8q5PtnmhOpguh3K7PF6k9yDu2G3o/ocy8lUmiZAIUb0yXEdl871aRDyr
	 70Sq0AHLOnGkw4Cvxu1UgNdyAyCEztYTmX8aImqg1mSGIS3PmlsX2sjWf6p5kCigN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d+inN52s;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6747D606A32D
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 17:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6747D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=d+inN52s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797615416; bh=3qeO6ydQKjDG3TeDzN8Ci9TXwUXpXrPmVqLC7tYnwyU=;
	h=From:To:Cc:Subject:Date;
	b=d+inN52snn8yb/qHBlQXSF3Aze5awDNKemlcZ+sdZ8xUQBrhJ+8VoUm4ukTVgcpTh
	 5ve4xlGcSPSwC1EmoAyRgmW2zyEH/AaAX7rKXoh+dpCf7ZytISigDqzklQl61hSdJx
	 mc2TF7v5vmP0KAqLO6/cp+jMqI/L6CgvaJRccemc=
Received: from haozicheng-HyperX-OMEN-Gaming-Laptop-16-ap1xxx ([2409:8a02:2442:77f0:da64:83b2:fb49:4a40])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 9358447E; Sat, 19 Dec 2026 01:36:53 +0800
X-QQ-mid: xmsmtpt1797615413tkqn0ra6s
Message-ID: <tencent_8B314AECA171B8EF7D1A783A715B3B5C3407@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+8Qx5KjyR+2V6urrsSRVSAlKZH1nMgl2MkVaQDdw9whCxd84jr/
	 FM9mJFrYQtQaa0THmETF4V3C13rqvuyR28cFxiMgCgIXNUNKffbI14Ahw4OgNlOa/4JdsvC/CSz3
	 XJxvLyX0BsalYesoPXEGUT680FH4WxNlIYEicAGB4UyeFNuqEorIZUm5qJkqVDNlf81ZQirVQi2w
	 Wfg1SXdejiB4NRUd7OEooiIcemHnwnaUhACjx5eJklb1vLO6VQnn7r6pFcjZeiHhGIr+2TEQgCH3
	 Cex5b5R8YFhQa6QDmM/waL1OiUW2E7S/IjS1M8w2wv/Ck60ES2k07jvMZmaO4lNys7oNQkIHSb/Q
	 CpZxN1VKXWxRpAFYZ+igekvV6VfE3Upjs8gGhSCo+lITqbiikLqyNuauTKglXq+r4zxIf1C2Mcjv
	 kRHbAuUI3Q3xEocf2qMZ/RWgzhjNEXyJYYcMLQP/+QMpLYd40YW2fVGf+4QTX9FOOmOzhLTnmp2a
	 VK47Jj3Dx5cAEvSfhGXGhPZ3Tw2lxRnGq8Y9iarRXtNl5DN3Q4b0s57+ZsvtprfGdlIlp6zEUUZM
	 AFvUDDVx/YgDdk74xnP3vodwcvaG7jweMt/kMcot9zIyjCcjbOJSOiaXraWF4Het5mNEvO9feSHx
	 rkkfg6TcJ5Qq0Y0y1mhLzlTcgdlBncdHlDvabycGox0Lap1GEAROpQ9EhDuNtp7A9SLvPs9uc58o
	 yo06i/8+Gn5BbvygfNoBtgdnNvQO93xBCfycAm1WUFWZ9K0MUbE/RLSUGuFmsEYwu9zOK0w2AoZT
	 tbR4IaW/kSTCCQZ6qcBpMd6Q/LNz/I0BF0D1WFCz3cCsQ40Be0VqSrnfv+7VU7ABbtQWFkyNOXRO
	 U9hw+qxEXi9JBoxJaEhvbgVee/dohS/rXQ836UM7b3jlWakOo8KAh+3a0QR1RbDNhcLaPFUg8eNd
	 DFPUcva05j4NHjyI6G/aht8rHjOQmgs2qznbWtB48SLXmVUmJFzGdD0cmn0MC8Qb7Z2d8E43KQd+
	 OC1IhIhbOV7MLi2ck23+YCKJzapa52OrqMmytOnxbUXck7yliswwSw0g5bpxcwS7tdUvRQyQ==
X-QQ-XMRINFO: OCYC/FIMav1Xj8heiuL4p9SV6KZsNhqU7g==
From: Zicheng Hao <hao.zi.cheng.3.6@qq.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	Zicheng Hao <hao.zi.cheng.3.6@qq.com>
Subject: [PATCH] platform/x86: hp-wmi: Add DMI for OMEN 16-ap1xxx (8F06)
Date: Sat, 19 Dec 2026 01:32:44 +0800
X-OQ-MSGID: <20261218173244.143035-1-hao.zi.cheng.3.6@qq.com>
X-Mailer: git-send-email 2.53.0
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

The HP HyperX OMEN Gaming Laptop 16-ap1xxx (DMI board 8F06 with AMD
9955HX + NVIDIA RTX 5070 Laptop GPU 8GB VRAM) is missing from
hp_wmi_feature_boards[], so platform_profile is not exposed and the EC
stays in its default balanced power limit.

Reading EC offset 0x95 on Windows while switching the power limit in
OMEN Gaming Hub confirms that it matches omen_v1_legacy_board_params.

Tested on an HP HyperX OMEN Gaming Laptop 16-ap1xxx (board 8F06, kernel
7.4-rc7): after loading the patched hp-wmi module, platform_profile
exposes low-power, balanced, and performance profiles; fan RPM reporting
and pwm1_enable controls work without kernel errors; and switching to
performance mode raises CPU PPT LIMIT FAST and PPT LIMIT SLOW from a base
of 55 W to 145 W and the GPU power limit from a base of 80 W to 115 W.

Signed-off-by: Zicheng Hao <hao.zi.cheng.3.6@qq.com>
---
Known limitations on 8F06:

Functionality not yet supported; related patches are under review, so it
is not duplicated here:

1. The EC of 8F06 recognizes SRP{N}=0x00 as setting the fan to 0 rpm,
   while hp-wmi currently uses it to tell the EC pwm1_enable=2; it should
   be set to SRP{N}=0xff.
     * Related work under review: Megh Rana's "[PATCH 2/4] platform/x86:
       hp-wmi: Allow boards to override automatic fan target"
       Link: https://lore.kernel.org/platform-driver-x86/20261210051943.20472-3-meghrana2007@gmail.com/

2. The EC needs to keep refreshing HP_OMEN_EC_THERMAL_PROFILE_TIMER_OFFSET
   to keep the settings alive.
     * Related work under review: Megh Rana's "[PATCH 3/4] platform/x86:
       hp-wmi: Add periodic thermal profile keepalive" or Shuwen Bao's
       "[PATCH] platform/x86: hp-wmi: keep platform profile alive on OMEN
       16-am2xxx"
       Link: https://lore.kernel.org/platform-driver-x86/20261210051943.20472-4-meghrana2007@gmail.com/
       Link: https://lore.kernel.org/platform-driver-x86/SI2PR04MB589587B66BBC4F82507254D4A25F2@SI2PR04MB5895.apcprd04.prod.outlook.com/

Safety concerns on 8F06.  These are not driver bugs and hp-wmi currently
follows its expected semantics, but the resulting EC behavior is unsafe
and is not addressed by the patches above:

3. Through behavior testing on Windows, the EC of 8F06 seems *not to have*
   the capability to automatically adjust fan speed based on processor
   temperature; instead, it maintains a fixed speed of 2400 RPM and 2200
   RPM.  Even the automatic fan control mode of OMEN Gaming Hub seems to
   use software PWM fan control logic.  In performance mode with
   pwm1_enable = 2, this may cause *silent*, *unexpected* CPU overheating,
   and combined with point 4, it is more dangerous.

4. It seems that the EC, when operating in performance mode, *does not
   apply any thermal throttling policy* to the CPU.
   
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index c15fd9218..260076d67 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -398,6 +398,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8E41") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F06") },
+		.driver_data = (void *)&omen_v1_legacy_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,

base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
-- 
2.53.0

