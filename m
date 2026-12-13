Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182155;
	b=ZD31Jsr8v9Wy4dQWiFgvAntHp95DE9Oy92VfLf1Zo6+/Fo4/SGnqlOrLBmxa1tzfO4ZC
	 dYZu1Jon9uTKwcipBVRuE4orHFU2ttqe5dpvAi2GU9i1AtAa4nsDxGIv/NUFF+F384ohE
	 FL02c3SNabKmTP/UwnmWauq38qZ+tmbdLKC3Mp8cXCGD0Ye7bLji6IG8odQ0YQ/LrS9Ui
	 aCP+N8Tb63nFfnaxmBg4sYdzaGnzhl3lNc17M09EBiReTNU/KNAe/k5WP2U1b/0aqC8P5
	 /ZJmiMs7MdGy3VVumO7TiFYHvG+MUKx+aE9H8sRyFUyHxWlCcVrYbD3+cSmmUdZg2cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182155;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=9nYU707BrULi+YxH0DJiinW/yPxoJfxPCrzo84HqiWE=;
	b=aFixt87AwEN5QhLCX8oF7yt7R3HEeVlsdKI0WiXiNyGDkAt51wczs4e/dyLpntwXVz64
	 HEKFIE5KnBgOmWeLtqHs5ptsihgTYFgDegBkfjFzkEvgbyYwpX9sWB/lxDWEiO1x8uASg
	 uakLEnbGnLmEBt89qdKVvXMCaapRnzAVW4+djl+iwLa4RpSIQ2cRaK392LoisMfTPvFRB
	 DovmJXagy4DlPJ6+84QJ5Gkih4XvKJ6PWvH96eKCedOOYwMWTNbuzvl9o1L+2B65txWf6
	 muWCYjpsTyUF7ZYNYm1ph1ZT/MTuPw9j0X2jrFe8i+ChJJFKijNK0Z/Chiqf20jshFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=H3ElzHdh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB35606A69A;
	Sun, 13 Dec 2026 17:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB35606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=H3ElzHdh
ARC-Seal: i=1; a=rsa-sha256; t=1797182031; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KCgM2fooMBUfLxh8Ho5Za6Slgaf7wF0TcJYS5VKStxshD9ikUJjn0nFi3tbaYXPecPmzi9FmjdGw+RyDlZ+rq8ZnR4VK1nER0mpfGGPYdgE1IimTHhja3WOwrnk+uaWz5Jk5tEp+mgmqbUI7Ogev98yLhzD7ofgJzkFTIGAIslY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182031; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9nYU707BrULi+YxH0DJiinW/yPxoJfxPCrzo84HqiWE=; 
	b=l119InDp5FT8LJl/sn4afa0Rz3HWTGyqSgcbAmWJYeQFemQigG+fBLRyYoJL5DGERHqENpdczm7+b9WsJb0Z7KJkkqQN9voJNqHvQzRzR1Ec8VxG3XcTk16chMFugGGsctm12uT32QROP6HFHWiG3wbc0b++n5qPnkLOsQtAF+0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=H3ElzHdhaRQ1dgxi+0XN15eTPOMVXQQPStLPmJaxDMpbcfDOX2ywMSYH+J7WJ5p4/j0+49Rkb6Bg5qp5NcyypScRIDqUE/Yq2zGheW4Ly+Rfu7Hb9V9dWoYUbMvdJ1gjFTrsWbl3aGBK9lj/ugnJDHXLzg4qU/co0NP4n8IXCRy3M1o118OwiCmNYDnVHCpJJ2rOsZCnkcG8N+avkqEelp618i/97HaX4qEEHDtiaJVw5oTkYGFHyvaVwkb6MGCQ4uOBGoJGx+mZcgWPuB92Cb+O6eRGLKvBA523mAQ+vqQ3WmnXtNbspRgiQT47vdfA9GdEGBjXT6HYQhIx13MElA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=9nYU707BrULi+YxH0DJiinW/yPxoJfxPCrzo84HqiWE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182030491818.1126658726605;
	Sun, 13 Dec 2026 09:13:50 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 14 Dec 2026 01:12:55 +0800
Subject: [PATCH 5/6] platform/x86: lenovo-wmi-other: Repeat HWMON channels
 with designated initializer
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
Message-Id: <20261214-lwmi-fan-pwm-v1-5-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently all repeated HWMON channels are open-coded, which is hard to
read and maintain.

Introduce LWMI_FAN_CHANNEL_INFO() to conveniently repeat them with a
designated range initializer.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/platform/x86/lenovo/wmi-other.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index af347a5c45cf..9f0fb9f84618 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -488,17 +488,13 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 	return -EOPNOTSUPP;
 }
 
+#define LWMI_FAN_CHANNEL_INFO(_type, _flags) \
+	HWMON_CHANNEL_INFO(_type, [0 ... LWMI_FAN_NR - 1] = (_flags))
+
 static const struct hwmon_channel_info * const lwmi_om_hwmon_info[] = {
-	/* Must match LWMI_FAN_NR. */
-	HWMON_CHANNEL_INFO(fan,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX,
-			   HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
-			   HWMON_F_MIN | HWMON_F_MAX),
+	LWMI_FAN_CHANNEL_INFO(fan,
+			      HWMON_F_INPUT | HWMON_F_TARGET | HWMON_F_DIV |
+			      HWMON_F_MIN | HWMON_F_MAX),
 	NULL
 };
 

-- 
2.55.0

