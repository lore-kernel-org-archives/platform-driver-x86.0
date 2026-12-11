Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998514;
	b=pUSu6rgTrXeJhMmOudKoju80TbhTefuR1yd8gIzR8vtjD7uc5jV+rPVQbBTCr4ho6v8f
	 5spCvg5C6qWFQUjixt5SCTAb6ya/bx6lD1nF60uaEb94wAhs8hGbabOCL7wTAeCY86rg7
	 lDiDpg+DJmaPh/B683eMxkFcppRV0z8uiOLfCTof3QKWvSUhA52QbK7E46cTfQ2a2BsYM
	 MztAR6/zv87//E4Om5NUOW7UJEhZVXig0yR+trcgR9HtS85jiJYpv8/sg3GH5HCsAJAZ/
	 SH9Q9Xts7Xt3FumUTinJdzK1WsfJ43HuOwsoCjHmHWk8hgV123pyemADdr56Qd/AuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
	b=t56N0ZzCslkkXWFSZ9GrxTyRmBiy2R9FDtvRW6YfgbK+XA2cwYz3kqSNnQ4+B+UMFuxC
	 8gwDjCpXbSQjXGzSygv5Yk5fObBnwvh2ETriQ55Yv4JUrKlAmfnaQRUjQti/puAonthS2
	 Yqu3FFmCO8kU3XlFEznShuyjUcKh5h1i5XfQrAZYM+c2Q4CGsVm+kyRCRP7vSyjcIqrgo
	 hFJGSORaJzL7hkCXj6LCGxmGDlI2qlnhezcCPryTOWKYumYRtENPaZuEqrRv7RqGxyw6G
	 wvhVTMsODyvPvCagAuIgJlqbSdwcC1IqrN12L1Emq3R6FCkZsNa8N/1tH7sGBEkojew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9s+yQxl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0CA606A330
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 14:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0CA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I9s+yQxl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc20334795so8706675e9.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 06:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998513; x=1797603313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
        b=I9s+yQxl3KlySzkx9yhRHys3ihRWIhE53Utri0E6NedZ8L8IMZssBGJ820Mfv9/S9y
         oH3Eq8t8GaRchWGnibnRGkzRCjUiSpWOElDJEQ7QNOy1i9G9wGtiFh5o8O/bJcLktsMh
         2GV6Ua0fLLR84v77HXhYOUpDbchlUQfrOhtRJCFlFbm7sHy3briF1Kym/dm8fKjRgTw3
         X0XUhSjPKSv+xg055jZ1vIzjutZ0GAOs8wuHbk9l4UlJUksXvgijUsOOzPX2m7woqtu+
         isBcifXJ6THmy8Ggd/p+Y3q52Z1lk4JbUli/UVZAeq3OPVsSJtz4TRjFQYJpHlB2ppxZ
         crpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998513; x=1797603313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=90t8SD/CM0vHxkYheDBv1h3HZKT1TmlZtvlZbKUPuCo=;
        b=XxS8iigU1/wIgI74LGsWX7Y+Q9AYQVt1Trj0p3IVj+144fK5L3rt4ibL7gxXbqsEBm
         zi8tblDl4b3XkW24yRqrQJJSDfRXHIt3gAGBjW8zzsjUMn2s03jVhqmYAN32XpD84ljL
         0Otkx8J7kvyv4ThASfr32gSnYzFc4QwWvdeHKto9VS3Pr4APiUx+6vW02fuMSUgfRXxd
         w3aZlVv1fcSp4SeWbAkSD1SV2o3anVggU2mqbz/xAbj/fn3jY1QL5TmGUQ+AJqH64dUe
         go05fm3b1DyrPkgYYQEJ4EFx1j/NCSzHx57qhFydHNuhO2nyfc1SAIZ4QJIO6qMYZwyP
         Z5tQ==
X-Forwarded-Encrypted: i=1; AL+hErEi99RqfdaMaOp9s6OF6Ic1nmdKWcfgTdsZ1GlQ8BUcm+Cm3RyvyyBZdDJTNMj/KZpoco13jqy9HxXVBfhxO04fzi6Z@vger.kernel.org
X-Gm-Message-State: APuU4Z/K+3HLBtpNaTDKiItfSDY5hZ/QMwG5IE5VH3GwCq5lj3/8yzQu
	/sX+Ud5IhGCDEkpgw8WCV/DsI0SFqe1A6JKjyQjhn8khWlxNNGWcvn5N
X-Gm-Gg: AZFdTZcrGx/NG4mOgcPzSkjBiT475rZSPYMaDQJ9NPOdPkesaCnmWiRGCA7c1uRGymH
	xbAVgvtvyfeXFhsa/IMhFVtx1oUetMGa5ZLwuApqy63Ol3jGFhydqKXrhDLYhIQqotbODkmQAzI
	rLojMckaKPaNPMGD8QZJAoSXR3CDlEk6AXELnurHxTsgYGQBOKq29ZuRIc23/QROAhH2kTDJrdo
	FxI6GLeBDnz2FhKQWuy1dvrLl4NlPRlTLokZzZKH/hylhlvagyobCCL7z4yzFwzs19jfGSbK9fR
	chNK8MC8MW+0punb4iG2Yv8bcmbvGf1wf9VC4z61HBPT+DYiCJe8xYwgQULYj7sBED1Mis+Ds+p
	IsKF4mocgTsda5NzjN4eDCaRF2qbbRFyPe3nATNHDIxtKvbUX502jgD2gvVRDE/V66pftnUgcYP
	iai7413xEMcwOuN3D3Riq/UnE24h1avYpNSign18JUvB1aFpmlHMVh1t3s481oUpJ0hp7jVZAzt
	8rH83TtRQTxRiBZbC+eMNqSbf4i0Jef/WCQU62LiGR9KWXTiC0B1VU6jK/86va8hRVVW9DOjUdZ
	F1nCFLttbv5PXtEgN8dsUUNcFFxjaNFvby2+uYQ3FHNv/I742smEy6ni1JnE0Apfuem7jAPlREE
	ufjqBXOlNc19ikHU6h4X6Z1//OG4519zcBw3p0ZFFnIoEdSBA+nnKsidqgFbz2Q==
X-Received: by 2002:a05:600c:4f08:b0:4bc:2b18:79d with SMTP id 5b1f17b1804b1-4bc2b180c26mr35590385e9.12.1796998512590;
        Fri, 11 Dec 2026 06:15:12 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm6285311f8f.48.2026.12.11.06.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:15:12 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Kurt Borja <kuurtb@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
Date: Fri, 11 Dec 2026 15:14:48 +0100
Message-ID: <20261211141448.761440-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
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

lwmi_attr_01_is_supported() probes LWMI_FEATURE_VALUE_GET for CUSTOM
(0xff) and NONE (0x00) modes and rejects any mode whose returned value
is 0. Because attribute visibility is determined once at probe from a
runtime value, valid attributes whose current value happens to be 0
during probe (depending on the active thermal profile or state) are
hidden for the lifetime of the binding.

For example, on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW), runtime
LENOVO_CAPABILITY_DATA_01 advertises gpu_nv_cpu_boost (0x020bff00)
with supported = 0x0407 (includes VALID|GET|SET), default_value = 0
(20 in Quiet mode, 0 in other modes), min_value = 0, and max_value = 20.
WMI Other Mode implements both GetFeatureValue() (reading EC0.GCDB) and
SetFeatureValue() (writing EC0.GCDB and notifying \_SB.NPCF). At probe
time EC0.GCDB reads 0, so both mode probes return 0 and
gpu_nv_cpu_boost is hidden. The same issue affects other zero-minimum
attributes such as gpu_nv_ppab (0x0201ff00, range 0..25, reading
EC0.CGDB) whenever they read 0 at probe.

Keep preferring a mode that returns a non-zero value, so attributes
visible today keep their visibility and cv_mode_id; only currently
hidden attributes can become visible. When no mode returns a non-zero
value, fall back to a 0-returning mode (preferring cd_mode_id) only if
capdata01 reports full VALID|GET|SET support and a valid zero-based
range (min_value == 0 && max_value > 0).

Across all eight capability tables (CD01-CD08) in the 82XW BIOS, only
CPU tau, GPU ppab, and GPU cpu_boost satisfy this predicate and all
three read real EC registers, while every stubbed GET has supported == 0
or no capdata01 entry. Legion 7 16IAX10 (83KY) [1] is likewise
unaffected: its zero-minimum capdata01 entries also have max_value == 0,
and its stubbed CPU FPPT attribute has no capdata01 entry. Requiring
max_value > 0 is a conservative restriction that also excludes entries
advertising support with an empty 0..0 range.

[1] https://lore.kernel.org/r/DG60P3SHXR8H.3NSEHMZ6J7XRC@gmail.com/

Fixes: 03bb5147da08 ("platform/x86: lenovo-wmi-other: Limit adding attributes to supported devices")
Cc: stable@vger.kernel.org
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
---
Notes:
- Based on pdx86/review-ilpo-next (f5982feac39a), on top of Rong Zhang's
  lwmi-no-singleton v2 series (744ec3e964de) which introduces
  tunable_attr_01_ctx.
- Because earlier/stable trees (7.1-7.4) still use tunable_attr->cv_mode_id
  instead of ctx->cv_mode_id, stable backporting will require a trivial
  context adaptation; happy to send a rebase onto pdx86/fixes or a stable
  backport if preferred.
- Live-tested on Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) with an equivalent
  v7.3.6 backport (gpu_nv_cpu_boost exposed with cur=0/def=0/min=0/max=20;
  write in Balanced returns -EBUSY); compile-tested with W=1 on
  review-ilpo-next.

 drivers/platform/x86/lenovo/wmi-other.c | 55 +++++++++++++++++++------
 1 file changed, 43 insertions(+), 12 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 60c8a03f6..3c2860a4f 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -1327,9 +1327,11 @@ static ssize_t attr_current_value_show(struct kobject *kobj,
  *
  * If the attribute capdata shows it is supported, attempt to determine the mode
  * for the current value property get/set methods using a similar pattern to the
- * capdata table check. If the value returned by either mode is 0 or an error,
- * assume that mode is not supported. Otherwise, store the successful mode in the
- * cv_mode_id field of tunable_attr_01_ctx.
+ * capdata table check. Prefer a mode whose get method returns a non-zero value.
+ * If no mode returns a non-zero value, accept a mode returning 0 only when
+ * capdata indicates full VALID|GET|SET support and a valid zero-based range
+ * (min_value == 0 && max_value > 0), preferring cd_mode_id. Store the chosen
+ * mode in the cv_mode_id field of tunable_attr_01_ctx.
  *
  * If any of the above checks fail then the attribute is not fully supported.
  *
@@ -1341,10 +1343,13 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 	struct tunable_attr_01_ctx *ctx = tunable_to_ctx(priv, tunable_attr);
 	u8 modes[2] = { LWMI_GZ_THERMAL_MODE_CUSTOM, LWMI_GZ_THERMAL_MODE_NONE };
 	struct wmi_method_args_32 args = {};
+	bool zero_mode_found = false;
 	bool cd_mode_found = false;
 	bool cv_mode_found = false;
 	struct capdata01 capdata;
+	u8 zero_mode_id = 0;
 	int retval, ret, i;
+	bool zero_allowed;
 
 	if (ctx->initialized)
 		return true;
@@ -1367,26 +1372,52 @@ static bool lwmi_attr_01_is_supported(struct lwmi_om_priv *priv,
 
 	dev_dbg(&priv->wdev->dev, "cd_mode_id: %#010x\n", args.arg0);
 
-	/* Determine cv_mode_id, returns 1 if supported  */
+	zero_allowed = (capdata.supported & LWMI_SUPP_VALID) &&
+		       (capdata.supported & LWMI_SUPP_GET) &&
+		       (capdata.supported & LWMI_SUPP_SET) &&
+		       capdata.min_value == 0 && capdata.max_value > 0;
+
+	/* Determine cv_mode_id */
 	for (i = 0; i < ARRAY_SIZE(modes); i++) {
 		args.arg0 = tunable_attr_01_id(tunable_attr, modes[i]);
 
 		ret = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
 					    (u8 *)&args, sizeof(args),
 					    &retval);
-		if (ret || !retval)
+		if (ret)
 			continue;
 
-		ctx->cv_mode_id = modes[i];
-		cv_mode_found = true;
-		break;
+		if (retval) {
+			ctx->cv_mode_id = modes[i];
+			cv_mode_found = true;
+			break;
+		}
+
+		/*
+		 * Some firmware returns 0 for unsupported modes/attributes,
+		 * while 0 is also a valid current value when min_value == 0.
+		 * Keep checking remaining modes for a non-zero response first,
+		 * and only fall back to a 0-returning mode (preferring
+		 * cd_mode_id) if none return non-zero.
+		 */
+		if (zero_allowed &&
+		    (!zero_mode_found || modes[i] == ctx->cd_mode_id)) {
+			zero_mode_id = modes[i];
+			zero_mode_found = true;
+		}
 	}
 
-	if (!cv_mode_found)
-		return cv_mode_found;
+	if (!cv_mode_found) {
+		if (!zero_mode_found)
+			return false;
+
+		ctx->cv_mode_id = zero_mode_id;
+	}
 
-	dev_dbg(&priv->wdev->dev, "cv_mode_id: %#010x, attribute support level: %#010x\n",
-		args.arg0, capdata.supported);
+	dev_dbg(&priv->wdev->dev,
+		"cv_mode_id: %#010x, attribute support level: %#010x\n",
+		tunable_attr_01_id(tunable_attr, ctx->cv_mode_id),
+		capdata.supported);
 
 	ctx->initialized = true;
 	return true;

base-commit: f5982feac39a9181dfacf83bd3ee93b6ec79c14c
-- 
2.56.1

