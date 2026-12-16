Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443699;
	b=4zQP4erMjEIE+ryL8zzIskgxByaDRssUaCS1lvnGbuTj0Ogk2xm/zQXb+6YJfGe4odrJ
	 jNh0iXslM4/S+lVQckS/v2CzzWaYhzeYJypEU+L2mOggmkHHM7t3+zetAz96YL394HTs1
	 nuDWRkrddxUDvED/tF95bkCwvvtdSqgzKxHOlWohE4PCh/MpEGbqr+41ziYnqEQz61MD7
	 HPjnxYwejIrZP5TfYfJV7kl06hWY7CSomNl2DQSkmGI4huyXZHL11sj1z0Qt7MIM2f4f4
	 qEGc6ZuksN62BXZu3oiyNLWv0BIk0zK4Hov3Kf6LyijJJ5DNwF1dcdwH+ri3klUb/CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443699;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=;
	b=MgjxrU+mMtTeq4HdLMDCcFPLkx+YbgwWNHQ56OnEtass7D+l4u50+YZ37wtk/HQBgzNH
	 CYiyGPuaEi+pLopUlxEQxIQRjqYJ9QIfUK3OiXOeX+168hl7c6GFa2QJCI0gY2Kbryeg2
	 Hrwd3HQ/xLo6fjHqlnmKbPRR+o5pPAHwKe/KFA7/xV0NsOe27AQ5wOvCwAL1X5LOw4uBd
	 rB9fIRGEUaCHU14PEk0x63jeWO4HLKmA3U08kPCzz9/nO/caduO83OMqmm+mDygiyN1Ew
	 QEjS0uxb0VijSrUYAfs19q7vMJpU+Ssh+LIAJYLkPhKBGHzcU7br0TsnLTse51P0mKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b="Qw/WKgxO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAB0606A31D;
	Wed, 16 Dec 2026 17:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Qw/WKgxO
ARC-Seal: i=1; a=rsa-sha256; t=1797443664; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VVw1waL0UiJzwKu7Euo5iwnZZJ7qX+EmbzA0jDVvitAtwH8o4RRubHvnLAp2ZId18udxgbB83UCOGDT28O9Bg1584bPZxlsVt/8HXGb2pRDIbIOCmD6HsjxNn/kBb/J1n9pdiP9ZaqyKFsXltq0qQcsulLNoE1ddNVTAiJk8BlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443664; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=; 
	b=C5YePVLTivDLmNBOnQevp6NNB544r0Xguw/J83MyWs5nBxpIOzF8AF2u+E5vO0/AKNr23afwbEwKXgZmrYnoMeP4o8X4LPLOoMVhkgTL3kXn9577dWwpi8VyvGH+zV3PX+HLmR5zWBXfNYbcyzSsf4H4KSOj3UCB8M2nm5hM1rE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Qw/WKgxOWIb2+05gY2e5YbhMIyiQQzVOCXGCFNbm3dEUc+wyxgb2eKEapp7g4O+mu9a5ShbxDh1eiOvSD3kTAlWI8IJeqqsKtaFHRA1DDo74+Kw581ou6gJIOm9I/a+wAYJvHVbtM0xkb+69MFx91aYRQhEWlZ+mi2bsIXbiXOZZRQlNJZogQVuN6QvMJQsDDVG2VwanwRJv2jbbUbeB1LIr9woUb/qRffTOzAq2hl7MtHGgVoIV3NLr4yVtS/0MKdrDlJ4wOfuOUlj8jdZPy5c2007hYsXjc518CW3wwEUd9SVfok+zQUYELKLwPi7BQjvJU2MAUoJu+PzbfGO72Q==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443662163284.63682176273153;
	Wed, 16 Dec 2026 09:54:22 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 17 Dec 2026 01:53:43 +0800
Subject: [PATCH v2 3/6] platform/x86: ideapad-laptop: Use switch statements
 for battery extension properties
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
Message-Id: <20261217-ideapad-battery-temp-v2-3-c7378a8f3574@rong.moe>
References: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
In-Reply-To: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

Refactor battery extension callbacks to match properties with switch
statements, instead of assuming POWER_SUPPLY_PROP_CHARGE_TYPES as the
only property. In this manner, we can add support for more properties
later.

No functional change intended.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- New patch.
---
 drivers/platform/x86/lenovo/ideapad-laptop.c | 33 ++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/ideapad-laptop.c b/drivers/platform/x86/lenovo/ideapad-laptop.c
index a038fe12391e..9e3366042292 100644
--- a/drivers/platform/x86/lenovo/ideapad-laptop.c
+++ b/drivers/platform/x86/lenovo/ideapad-laptop.c
@@ -2504,7 +2504,12 @@ static int ideapad_psy_ext_set_prop(struct power_supply *psy, const struct power
 {
 	struct ideapad_private *priv = ext_data;
 
-	return ideapad_set_charge_types(priv, val->intval);
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_TYPES:
+		return ideapad_set_charge_types(priv, val->intval);
+	default:
+		return -EINVAL;
+	}
 }
 
 static int ideapad_get_charge_types(struct ideapad_private *priv, unsigned long result,
@@ -2540,14 +2545,19 @@ static int ideapad_psy_ext_get_prop(struct power_supply *psy, const struct power
 	unsigned long result;
 	int err;
 
-	scoped_guard(mutex, &priv->gbmd_sbmc_mutex) {
-		err = eval_gbmd(priv->adev->handle, &result);
-		if (err)
-			return err;
-	}
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_TYPES:
+		scoped_guard(mutex, &priv->gbmd_sbmc_mutex) {
+			err = eval_gbmd(priv->adev->handle, &result);
+			if (err)
+				return err;
+		}
 
-	return ideapad_get_charge_types(priv, result,
-					(enum power_supply_charge_type *)&val->intval);
+		return ideapad_get_charge_types(priv, result,
+						(enum power_supply_charge_type *)&val->intval);
+	default:
+		return -EINVAL;
+	}
 }
 
 static int ideapad_psy_prop_is_writeable(struct power_supply *psy,
@@ -2555,7 +2565,12 @@ static int ideapad_psy_prop_is_writeable(struct power_supply *psy,
 					 void *data,
 					 enum power_supply_property psp)
 {
-	return true;
+	switch (psp) {
+	case POWER_SUPPLY_PROP_CHARGE_TYPES:
+		return true;
+	default:
+		return false;
+	}
 }
 
 static const enum power_supply_property ideapad_power_supply_props[] = {

-- 
2.55.0

