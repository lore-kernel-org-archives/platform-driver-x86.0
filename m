Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182108;
	b=jHAiZSi5tSjxtQX5HsV6WTPwk69vbdtUD9Dl1rmI0vRehJiEEWO8ddiBXLhtvueXdH5L
	 gQrkjiC7MA2768shPoJc8EdOEljD9f40l2JdTqwWD6GCKl8zVyD4WiL1w9aXvxHdoQ3PN
	 8a7rP3MUI1rwzV+8en3fG7D7USgTWEMeCuEQxcR9J+rHdgk4RpOhcv3r1R1Y/YrUuhQsP
	 d2MFHV6JMC+EDetDzZL82/0+bASPFGl/RTj345J5hbciLF6nGvPB6aAk/KbLSFAYR1qf5
	 0cH343plbDtWrZSpwcLQADkVd6n3O3OPMD4jw+3PBdOANdlDsSFIG13gI/BzyGpQddQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182108;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=YGPqCZ5kA6sLM4oyhJVIER/VGpJg6MX4owL8vxxq7hI=;
	b=rvDonrdbIXAX0AeZUSQUXjMdBVAzczjrFxfYIdpjOP5a1YcBL8uH9na077Tb+CmlSomE
	 rL93ySfhswt5FsdVYu10aE/7LrOQkGhDElC5F3bWrYrhELrGYMQQ22eaYFubjr23+0vgY
	 FHzWYj1Thtt1h9w7Akl6y0hQwkHUHcoyvYv0QcuIxDY8puH8bxI0q+ZLuqdqf3P8ZLFFN
	 X2l+H32k2+WZW1odv3EOMpWswzDckvXSRkfF7IcekUJg+Z10eaUPjEocJU5GcyiitMuaS
	 lDhU/ODAz+/ZAr5urtJNQCb7lP+Cw8Ort2qG22NDY7jRxrV7Kd6eSW//EM2ws51e+jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Dtgwlr+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AA7606A31D;
	Sun, 13 Dec 2026 17:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34AA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Dtgwlr+Q
ARC-Seal: i=1; a=rsa-sha256; t=1797182023; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=G5hliFe6V0+DJL6waCDgB2s9uam5l8uJQHd/0j6Kh0+p8qK3aAYMczq2i/YO0bUOk9r+IZkZcujHBBz3Kb53+u4/gGA57nmEkkaolL7H1Dloz8tPjBnI0gfIaYDmTNv3sG6hvCTs8LOmYYaRtAj+pECUt6GToOUgdvCD8TcCfyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182023; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=YGPqCZ5kA6sLM4oyhJVIER/VGpJg6MX4owL8vxxq7hI=; 
	b=Q2CLwxCG6Bgg8Jm0NC1+QKSEaed99CT53mqtlmgIYwNod4PfcykBgGQHvtZspaKqdjcluPgxFeTS3W2cIeUbGUoUQ9MGRP1VGs2sYABwRA3a0FK3gFnQ5pAytNWRn/miMBgQscFNPXsIAF8aeqLmljD/DYF2O9Fv+e3aYofonWY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Dtgwlr+QNA8XEdpqyNezpvxmtDxuaJzorKi/IgvpOHn5zIPgkBAGJ8O39ItZEFthRd/Kwk9MnEnadA9YqTiZ5ysVKPacXwyUB7RAAjQ4Z9F86H+txy4G8owsAYSy85iBIMAePZw6iLqucc3oPAigkEe8bORQ0Onoi6QKcJT9ooUpEcn7Z9nAY2x1wGe6s+CpvI7SS1pR7ZPEV4zk41lfHmxF1sBJK+guccOPJ39zN0roYvfPIbhvKT2FPLFDcNqxjBeSN3TggO9ExqY53ajwhu+7LQQjkmXA7Zxvm8Yhnw4De3/ntJFy1yBOE3BnVS0R7odbxV9JQQ3kh7ivPl6IWA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=YGPqCZ5kA6sLM4oyhJVIER/VGpJg6MX4owL8vxxq7hI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182022113291.10437320981373;
	Sun, 13 Dec 2026 09:13:42 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Mon, 14 Dec 2026 01:12:53 +0800
Subject: [PATCH 3/6] platform/x86: lenovo-wmi-other: Return -EIO on invalid
 fan RPM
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
Message-Id: <20261214-lwmi-fan-pwm-v1-3-b4d6d62811bd@rong.moe>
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

From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

Some Lenovo firmware returns U32_MAX (0xffffffff) from GetFeatureValue()
to signal an unavailable or invalid fan RPM reading. Meanwhile,
most EC firmware uses 1-byte fields to represent (RPM / LWMI_FAN_DIV),
and any value larger than (0xff * LWMI_FAN_DIV) is technically
impossible (no cooling fan can spin that fast anyway).

Currently lwmi_om_fan_get_set() passes that value straight through, so
fanX_input reports nonsense RPM instead of failing.

Reject any value larger than LWMI_FAN_RPM_MAX by returning -EIO from
lwmi_om_fan_get_set().

Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v1:
- Picked from https://msgid.link/20261212-fix-lenovo-wmi-other-ro-fans-v2-1-99106e414897@gmail.com
- Reject any value larger than (0xff * 100) instead of only the ones
  equal to 0xffffffff
- Massage commit message
- Drop my Reviewed-by tag in favor of Co-developed-by

Changes in original v2:
- Split the U32_MAX -> -EIO check into a separate preceding patch and
  label it with LWMI_FAN_RPM_INVALID (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
---
 drivers/platform/x86/lenovo/wmi-other.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 87f314bf42f3..ff8f2a7b6419 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -283,6 +283,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval > LWMI_FAN_RPM_MAX)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}

-- 
2.55.0

