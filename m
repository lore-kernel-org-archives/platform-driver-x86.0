Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529034;
	b=qDlCuT7WCIOL+0A0c3XARLCdcFm2177jKvrB6RbSWLS39eTBlKZ4RZjpKBYCDaarqpPo
	 EP3d+hjMxuWQbCstm+L4sJSK9HBn4E+q9IBjcu3LuZyB1NIVfMqInkl0KqYaC2ElI8NfI
	 4ajcXS+cQ7YHwpyqvR7qPl6piKrLlUvaeiJM5vLN4oP1nIC1vNh4FsV1EHPNSfkdWdcQ+
	 TlGXAiPEelKYlBp3NTQvYs7v0V5BsXzZBlHtc0TqcZHOx5yzDyQ9z8bYJ9e5PxH+mCm5P
	 peWbTg2d98XmtkEbWO4X78R5Y/oHw8PXjFq4YDaLJItAVM2GCAPCzgX1NWMNQQG7SVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529034;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=;
	b=s3mQ7WsiiXG0gekfj64pS/II6/0axih2D+FKvVEpzwpHGadRH4sbzGgTiWOfaj5toc+d
	 Wg5NJjXhx5naojiy4ysyKR7TCozejaCjsZRR6mFqWUCZVU6pHLN6kVZs2Pz/Oj/1dDMkR
	 oL1bPhrIXU2T5vkyvv7xRC4hNrWLH58c4kEbx6P4k8sQUTKU6TENjMs9926U7J03afmaZ
	 zRdJ4Jm6ucaovpw3uscTUSrVWVOj8xsrzzdFLKOrHxbvoeqluzJ6v/0YdaB2PpuXzvUDL
	 PjbZa+Gdh4KY2vGhu6hyhhJ8bALKxqVQaNfEvc2kVEamrris0UuY5ux41DNtt11WsoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EyB22rbr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C01606A332;
	Thu, 17 Dec 2026 17:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C01606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=EyB22rbr
ARC-Seal: i=1; a=rsa-sha256; t=1797528991; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=UtMqXNmSzLeM/j/m46o9gfZfgns6nlnGUFpkoqprGyvEQFoFMeRxkiAiUWYHxl3SnCruA+qoR+AxgYx5Mj6pRN7IIlivIlDIUSO8oT11OUJ0w5yT8nvT2UVNGTdlqtHmxcfwCkvaBwuRFUqRygofReJjvrC0aIdukksbuKxxaz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797528991; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=; 
	b=R+MDwFJj3lwGFjDLfHU35DWdzf+vEZ7h5SwJncfYJ94Byzqgo4zUzuE867O3KD9maQctQnz5L7ZOPQlgG4D9+EpYLo6qfyfUphl0gOnnPKPDFc+NqJCst+Bm/m3r8MyFr9v7nJuP8iiRMfYssm7v7CNDlwtsq84wqBUCciP5YR0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=EyB22rbrAeVtp0dkFfEceWTjnWbBmOqHc6hga6GbSOJrXtQzjU2EtbLhqSAk6aPzsPhWyFWi39vQhSKvpO9CpbgXineydoY1rmAbynTWUBOd5RHMCymFH2cMr0xhrRjb2t0ktZIrzO4utF7XSa6oqMr/hZsKczreabDm/WLt0aZAnQUCN/AYPBnmOGTZ+Y8FLmMOVYuqlHPOc47WoYcThtp2ZnGKF6janKH91FNLEBwEDHYLzx+PkGZA9xLH0xIRmRT/bvqqplZT+Vn6DIznCeVSGq9PAR2EE0gqBx015z5crPS9wZQtCHSwRIt1wgJa70hZA4xirjCIvIn/DZcEEw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=8egt4d2ZedFzc9uTijdXFXp+gQ+EoSXFSvEWBwOOwBs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797528990513861.0814486302777;
	Thu, 17 Dec 2026 09:36:30 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 01:35:35 +0800
Subject: [PATCH v3 3/6] platform/x86: ideapad-laptop: Use switch statements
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
Message-Id: <20261218-ideapad-battery-temp-v3-3-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-106ec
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

