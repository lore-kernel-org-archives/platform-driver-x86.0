Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391566;
	b=E+uGG8q81VEBmklGcpIHRKJ6rTAd1POnxLV/8dKaTaw7CWXYtsD24PqJuk6CRJZNtzHM
	 NwEEd9EQfMa7C1jJDMe0Nc3LSBabppuBiyqZ2zgskt8nN1aN5/33GSaJqcPtW4porH618
	 iabPf+SsqVAxGPYI8vFAH+chMiv22jrplfl9Y31lahfcx8ZSXlVek15e/I0LKaBA7lrk8
	 +P61lkciIAOTywq8rCy9w2XMF2ljQKSy0Gyzuh0r32OXVxF6pvf8tkieRK/pJ1iHEBlG2
	 BGXTrEk56oISoYkRJA79qWN/Was1KW3dmNHweAKRoWUjQ861vCiPwJE6eu4SKoD2MkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
	b=foe9m+/oFPAbDlKbg8KVfxJIBuE5CHBnyNrCwevNyh39diDJr1mYZtgQvbmlJmZ5aRK2
	 foJOOojvqgNIUCddcWxffuSwEzYFrCepX1YUXsfWdxVnynsKIL3MKSdk5GOoX4dI9Se7+
	 gfg9CZDfJ2xeJ1d3DN8pLy258nK0nc7USP5tEV6V/i59PHSm9K99wk1gPuTRaJelKQpR0
	 3Ql1Ny3MgGZBMAVxmg98Jx/9pEWy2G9s5Py95JGSdMQfaIzSStYJcqbV+/8J9QU7C6qIw
	 y8oQ9M9Jg4FbDKSSL7MT207tFclthhYFgOqpR8Ovi+4qDdrLAz2OgdrVXroQkFtKyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAnExq6P;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE79606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 03:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAnExq6P
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so3493758c88.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 19:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391565; x=1797996365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
        b=UAnExq6POHZkAwLiBk9pfToyyAgrrrTeHgpeRB/rwlHIZlmVYiHZMCgig1nyJWiOym
         SiNt2VifrH7Um+rDDU0Njqb1TFdtkQu5U2+PYa1sZtJWz3q+5XUDOt37sKUKk0GvBxdJ
         iHMX5I22MtbwxBdXsY1BKh2H30EqU1HhcHJiAu3vhaYZPS5TfqgRLhwV5i1iWeKlc+q9
         Wt2YNfoCxbujoOBpE0esvbk1MGAgtnCTrNXl5XVM8SlcdP8GiofjmBXOmFIJqMzUPCr3
         iNHPkImE1oM7sBkucEwJ5eGM/Ky5DlwaCSsaRdkwkNxqDJfHXuB8gwkpYqnjcKI9B1V1
         K/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391565; x=1797996365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZarBBrPyInVkK0L6Df2Yw8b1HvdFqZym1ZyQHCt8i0U=;
        b=plOzJ0SOSSGqnLxxcFLSqC1aiKDUDKW3IaqWwIidGt4mRtuuiS60RH/aiMQQRWhEO0
         3iUXsPZvfk5xWsJcqvDPp8p2iHdFWkZ7eJpoiD1EAnsiR8xQb8DPiLoBEABj5HENTdN7
         yiGjjhYK99z0vQSVJvf0hqTDkimmjWtUN0f7SzuEvfhzpEjTmljFCXVagr+17lnDRJGk
         50T0oWlfSB15UL0fpRkS2jo3dOODsnjAXzHrT2hE0RBHsROH6n0LT1N9jdhkb8WKR7y1
         MAkmXm/8o8gre/ZfnnuKRaswyrTeZJm2PugdEaHBfjkL9dF1VV8ZWJ9NC/OWc7LO8JuM
         qV/w==
X-Forwarded-Encrypted: i=1; AL+hErGXmhTXnWBGD9DxsjO2CTkGPjWhwGK8KWI22njNcN09tE5VCzS0LEf9NoF4Em04eML8TjLJpB7heaCnitrVHAxgoBZj@vger.kernel.org
X-Gm-Message-State: AB4q+uHtHgkHVWojP7MhqpeC9vlks9XGGA4RPcjVQn48ixUZr2C9NHHj
	7EFQX8ffMYIdFiwW1dIYeHar5fq1jG2/fUGT9g0GZ6+YndzbGzJAkdEu
X-Gm-Gg: AZFdTZdeldQkClgydqCiQQvQ+GSylccUSHNT09qWOHkYLBHokV/x8fPS8ryV9eT7Ccb
	A150SZfDVR7r6nSaSa6549FGMb+MLDjBX4TiHW+SgGxQ+Z+Y3yyB4DPateBzYD27Of/41MFOjAj
	lFTQ+uyU+vBU0x5b87rRsBB8Ig4Z440Oh47/IPWRlWjuvDlgOJCouCaA5pD7W7A2hpD1dQTQj6B
	hovIKrmesJlqKMTDXHLiLSREGTpj5tPEVvwnvuDRbRgDvGkOSl7F4/B3TnDrIPs23sgNQGg8rRm
	44MKQE0sa95CgX/UkAG7W9eWG59HFKy0FmMlEMmHrIHxQyMXmnyrz3Q+W5CIOHi5mkiC35hvXHn
	2RwEGijGuEjGzS+1XdaHOvRq2TBEi+LNz1//12r5g5bSabr6xqbJaJ5oSQuGRSQ21Dg/m/BLXxi
	B4yA87vkF2/wFIjfMCoPauq8fC5Nk+SFqdNiqmohT9Mobl3YcQSgTnEp5k2hj2eBHqRutK597rr
	FZ9zKtNolpB3yv0+Gi0Q3icbQ6BKZmYi046SKu4tgP45QbABIZcSlT+LpfDj2KBTYxgRONl4KN3
	j01fgNUpvi6q96FX1J/CxUdPx1LyYsns9XScLGeVBNnJc66MXA8=
X-Received: by 2002:a05:701a:cb9c:20b0:1b5:c3a5:3e6 with SMTP id a92af1059eb24-1b8e242db48mr916944c88.0.1797391564738;
        Tue, 15 Dec 2026 19:26:04 -0800 (PST)
Received: from Machine ([2601:204:cd80:e00::4242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm8063101c88.2.2026.12.15.19.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:26:04 -0800 (PST)
From: Craig Chessher <cymirk874@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	hansg@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Craig Chessher <cymirk874@gmail.com>
Subject: [PATCH v3] platform/asus: asus-nb-wmi: Ignore GX651AR event 0x5e
Date: Tue, 15 Dec 2026 19:25:44 -0800
Message-ID: <20261216032545.14833-1-cymirk874@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
References: <ccbea36b-de6c-ca6b-206e-2156a70ab5de@linux.intel.com>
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

The ASUS ROG Zephyrus Duo GX651AR reports WMI event 0x5e when
the detachable keyboard is attached or detached. The asus-nb-wmi
driver also handles this event as a wireless-console enable event,
where it can be interpreted as a wireless key event.

Add a model-specific quirk to ignore event 0x5e on the GX651AR.
Keep handling of events 0x5d and 0x5f unchanged and leave other
ASUS models unaffected.

Signed-off-by: Craig Chessher <cymirk874@gmail.com>
---
 drivers/platform/x86/asus-nb-wmi.c | 17 ++++++++++++++++-
 drivers/platform/x86/asus-wmi.h    |  3 +++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/asus-nb-wmi.c b/drivers/platform/x86/asus-nb-wmi.c
index aeb461b1644d..96e26348edb7 100644
--- a/drivers/platform/x86/asus-nb-wmi.c
+++ b/drivers/platform/x86/asus-nb-wmi.c
@@ -150,6 +150,10 @@ static struct quirk_entry quirk_asus_zenbook_duo_kbd = {
 	.key_wlan_event = ASUS_WMI_KEY_IGNORE,
 };
 
+static struct quirk_entry quirk_asus_gx651ar = {
+	.ignore_wlan_enable_event = true,
+};
+
 static struct quirk_entry quirk_asus_z13 = {
 	.key_wlan_event = ASUS_WMI_KEY_ARMOURY,
 	.tablet_switch_mode = asus_wmi_kbd_dock_devid,
@@ -562,6 +566,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_z13,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ROG Zephyrus Duo GX651AR",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUS"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "ROG Zephyrus Duo GX651AR"),
+		},
+		.driver_data = &quirk_asus_gx651ar,
+	},
 	{},
 };
 
@@ -687,7 +700,9 @@ static void asus_nb_wmi_key_filter(struct asus_wmi_driver *asus_wmi, int *code,
 	case 0x5D: /* Wireless console Toggle */
 	case 0x5E: /* Wireless console Enable / Keyboard Attach, Detach */
 	case 0x5F: /* Wireless console Disable / Special Key */
-		if (quirks->key_wlan_event)
+		if (*code == 0x5E && quirks->ignore_wlan_enable_event)
+			*code = ASUS_WMI_KEY_IGNORE;
+		else if (quirks->key_wlan_event)
 			*code = quirks->key_wlan_event;
 		break;
 	}
diff --git a/drivers/platform/x86/asus-wmi.h b/drivers/platform/x86/asus-wmi.h
index 5cd4392b964e..50c91991f7f9 100644
--- a/drivers/platform/x86/asus-wmi.h
+++ b/drivers/platform/x86/asus-wmi.h
@@ -52,6 +52,9 @@ struct quirk_entry {
 	 */
 	int no_display_toggle;
 	u32 xusb2pr;
+
+	/* Ignore the wireless-enable event when it means keyboard attach/detach. */
+	bool ignore_wlan_enable_event;
 };
 
 struct asus_wmi_driver {
-- 
2.56.1

