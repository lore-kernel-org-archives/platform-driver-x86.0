Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826143;
	b=xSQA2dmkcTxqQ09lu6oVL42dWOy3isw2IJaMo9cpiR0ep+gPh9ZDVofWb6oaKrD1OxDt
	 D0FyTFgqyftjWFFmF4hHwJ+RhtCMyqiXCodsP3UdzdVi0nXjX7qtaElG081o8BDC2pd3x
	 ZzsSvuOJ/ueJCYyuxSzD/Qe/3ioKyN40bzYVXLkmvIzQgKARo74RtKshoOThigiWOpd52
	 doQorsXLX+NEZXreSLyfTyw85UR/OMRGSoStzRbOwNr+kZZZuY6qEzTvlt/IVBQjUngJh
	 jE1wYzwH8qHHmx1lWMnfo9P4OHPbQ71nnDG4sjLLU/4lhGYvQ0zrsJHkyadSafUsqSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
	b=IsXfdC2rDNZU43ve/WPSFaJibcjzxk3/dd54MSE2q6nubxaI59z1I7JIomweAjTcCaTF
	 6NwcwczVx/3UdGiqA+SDqLt+bktk9pviUAJjipcF7Iy0VOIidXOV+CeaxTjPmtVA7Qj4j
	 Kbp0/jpa+iIEnA+Tgzw/J+x1MDlKPpP5lR6L6fVZaIc4IbBkUGmYqCQOI5BxdmSJnAnzC
	 fzgTs8BPgZ19sMFWoM3RnlGuEOxsXCKnpgYaF9o0egSvhp7lWqBLtOqAzLY2ypUpG2VId
	 hqWVqGQTRjn0cxKF29JiZWsIbFB/dfDADlEFE5KYwTcS6GAQn/QAunYjqVAu173Jlow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxYfhkPz;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED457606A31A
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 04:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED457606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VxYfhkPz
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1748116a12.2
        for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 20:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797826142; x=1798430942; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
        b=VxYfhkPzzcIXu74lNUFN+kFqSzyT0lIChW5yGY4JynjkuwKVifWtq6uB1+f/qTW3Ux
         kBOVxBE7dGBUCt8jSgw8Rjkem9A+9sm4FExvCWffs1LNAQXknHt4lhtteFExKrLxFJT8
         05yzHWTRk6a1/ybaqTaSMOzHycRuhVyvWC3IKIeHw1uIrLu0GjZHkusE++tkPv1r6CFW
         wYD322tFRsPF4GQtqhHJJSDWj3StxI2rjvJxbkmobZke6u/V7lvvt287mY51KCdnh3Y3
         CxrZvJvzR6pfO8YVk6HQ+5VcckN3IltAd59Ffox7zbeg7cuDjJ4T2Z7ZISyqALwSBmU3
         6Vpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826142; x=1798430942;
        h=mime-version:content-transfer-encoding:content-type:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3wET+f1s1YjS0ZpIvNPi/f68FTJzhtPa1TraMU8Q/38=;
        b=JFqP26z7HCpWV6Uk1Af8FQi+tvWSQqfjPYCJmgtsS66FrPMbSB5nKDe7kMH7Dc7ytU
         k1m0I0ytR4F03/MBmrmCl9kxGWRFA+y4zxJDqKhQ6eQMWL93dpPw3s9DMCZRpN45F5dA
         k3OCiDij8Wfuon7IRa/iOmldZCHQaiKvDC2xEvI8ZP8m0aPA0lRvlNVl2OT3ss0B/xci
         SuvOrD3y1+oeY5NzPaoUPUrzsxJ2LWr+q4rSNCZeqEW3JumWP3zkDrzWjm0yvtdfhrLA
         YmmyBTuAhtQ/TJaRTUzgCvYBWZLLTi0hTTzpdn4CUeKFBoWtRmRUuD8TGXpRAzuBvYNJ
         Fw8A==
X-Gm-Message-State: AB4q+uGFL9zLA/ruT1wJjwVbNVA6ClUU3LKRS1MVcSdxj8YUIhVYCOJu
	4k4DJIh1Dvz+vzCMYwZwHXTD/VwLstQx8/1SH7QhVH2uQgUMb/bERJNE
X-Gm-Gg: AZFdTZdmfZyvJxE/nDah8tn4fdKV5owsa2wiisskoDkfaNA2VlhLXRLEaY3AyuMVcm9
	cIa0UFTEdGWpbP6dLfDfRM2QJUoApE0UGRwD5dFHo6XfizqDMiUxSNZ5qWFh6teAKAt0lnG2Ltx
	AoXx3Qz6r0Ezzwk8Zj9t4koHs1co1DKoFfvC3MzDI+YCKEYGBQG5v/i4cVzoCEULegFHlnw2ceY
	1fKtHEGHiJNKn/bOb33t+Je4B9e4kG3bbRODtXEry/kRAjVkrlnbLW3JR7ECk/OmonyepcF/ogr
	zm9xVZIo4zvPx/9ifNili6g4jqUD8Eqtv2enHy8dghsvxlLRwHfDwjyMqXbHs5OOgExWKsq4X3Z
	W+wnTAdD4v0wNBw5oAsIEhP6rzfhGkSPPhNrsqbJgiVKc/c5CqFq0o7+EaxemElPmMVMyPBx4vo
	ncw5T4lGj00sXuYVPuURB8sir+ujsKKnDMzaESYYKl/OZZqI7npGdgSlTgCs8XqH32NzsULVd1l
	UDoIGOFf7+obwhIpDMDQDS+IaHK5DsukOdPZof4JJx1RcNq3VO+HQpw3tAywVe8jizF9GgkWRNZ
	Hm5wRpAV3aN6N8eZLbcgNZRCqJMDrizjLO85KPORKXqfT7kvLP6hDPe48ORxt6C50GxGT2mSlj1
	JgPbJA5UlBwOCTF/MORtWwIPKtjS+eg==
X-Received: by 2002:a05:6a21:8b0a:b0:3f9:da1e:970b with SMTP id adf61e73a8af0-42cb778741dmr5103087637.52.1797826141703;
        Sun, 20 Dec 2026 20:09:01 -0800 (PST)
Received: from espodesktop-pop.fin-pleco.ts.net ([103.187.6.94])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm4402220a12.22.2026.12.20.20.08.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:09:01 -0800 (PST)
From: Jed Esposito <jed.espo@gmail.com>
Date: Mon, 21 Dec 2026 17:04:03 +1300
Subject: [PATCH] platform/x86: hp-wmi: Set the EC thermal profile offset for
 8C99
To: Hans de Goede <hansg@kernel.org>,
    Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
    linux-kernel@vger.kernel.org
Message-ID: <179782613696.775071.13370808290913032013@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Board 8C99 (Victus 16-r1xxx) uses victus_s_board_params, whose EC thermal
profile offset is unknown. So the driver warns "Unknown EC layout" at boot,
cannot read the profile back from hardware, and forces balanced at load.

On this board the firmware's thermal-profile WMI method writes EC 0x59
(OGHM), and EC 0x59 reads 0x01 in performance and 0x00 in balanced and
low-power. Those are the bytes victus_s already sends. Add params that
keep them and set the offset to 0x59, and use them for 8C99.

Tested with the same change on v7.2, on a Victus 16-r1xxx (8C99) with
BIOS F.20: no boot warning; EC 0x59 follows every profile change; after
reloading the module, performance, balanced and low-power each read back
correctly. Compile-tested on for-next.

Signed-off-by: Jed Esposito <jed.espo@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index d4b840bf8..6c6e69ff1 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -139,6 +139,13 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.restore_on_resume = true,
 };
 
+static const struct thermal_profile_params victus_s_ec59_thermal_params = {
+	.performance	= HP_VICTUS_S_THERMAL_PROFILE_PERFORMANCE,
+	.balanced	= HP_VICTUS_S_THERMAL_PROFILE_DEFAULT,
+	.low_power	= HP_VICTUS_S_THERMAL_PROFILE_DEFAULT,
+	.ec_tp_offset	= HP_VICTUS_S_EC_THERMAL_PROFILE_OFFSET,
+};
+
 static const struct thermal_profile_params omen_v1_thermal_params = {
 	.performance	= HP_OMEN_V1_THERMAL_PROFILE_PERFORMANCE,
 	.balanced	= HP_OMEN_V1_THERMAL_PROFILE_DEFAULT,
@@ -200,6 +207,11 @@ static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.fan_profile		= &victus_s_ec_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params victus_s_ec59_board_params = {
+	.thermal_profile	= &victus_s_ec59_thermal_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params omen_v1_board_params = {
 	.thermal_profile	= &omen_v1_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -372,7 +384,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C99") },
-		.driver_data = (void *)&victus_s_board_params,
+		.driver_data = (void *)&victus_s_ec59_board_params,
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C9A") },

base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.43.0

