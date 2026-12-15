Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354308;
	b=K/BsM2L4tI5kpio3I1KFL0tnzyzEVCQfrsz31y6EJTjwnBYolOnxKQgGdzPG7jzkiOVZ
	 k4acbcfxFhS7s+ErVl3hIRZbSfV9PBRRFPQqEsFkEZXs0GuVbbEHhFws88OucNC+Rpz7y
	 qsSSMXKZbK56YkKkgHIHxm8sacALGn5D7hK0tzERk4Fi3Lxk6hQfVSJG32b2syQV9ypK6
	 eqLfymhRchJZM3rSObDIHolPLwjqsMvszmLpF9Lr9mIarwz1DnHOgpxYFu02mSQ8gd/+3
	 u0y4RlOBrikq/XndYnoURtKpQDCWeQnrJ1lvMYGkr2GW8VBkBQqNk+XwM4cqCo7kDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SOUvPryD+u2DQB6R0IOSu0d+6I0LDYHdsZefK7KHh9I=;
	b=Zipu/vJqbz8nYDQ5puBcE95S7KKFV1dnylfOkesOIkC2hJWwxndUcc6+i0TSt0fdEehz
	 cF9AiSQjPFRjnOHoiCTEj+LW/73oM4GMsJgKutiJ5S14Q3LNjA629BlQ8arbPunr4OJhx
	 AybYVGT+GByfyRpovtzLiSbWPpR+XS0+JnX2TX+sIF2OSC55p+ecTe2NszyG0OKODbi8W
	 gvmWLDZrBME7yLNAel5sUxbK6Oblmflg/5JROWoscKW5xgR/iJi27Yl3PJPqMDFqnaXgU
	 8sNjwjarTfmyV6H54G2jxb9BIDirzI4s/03n83dYo1ZqIt2PToiKEGzEGe9mJ+L4HHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EULlRbcw;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C058D606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 17:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C058D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EULlRbcw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a43c0b706so1442630eec.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 09:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354307; x=1797959107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SOUvPryD+u2DQB6R0IOSu0d+6I0LDYHdsZefK7KHh9I=;
        b=EULlRbcwHi466N156cENX7sZfh22Ytslhcl+hY/uAbaH+Blk58GTGwfbvz3m41V+6d
         QYOJWJdfrrgfLEx1iXRWqBCKKrEZaZ7PpmUpUheDCtEBWJHkb5cV0ScXYgIe6r4IJF4U
         OFgtr0+K5NsNrBsu3gUwg0SqeWw/oBqZy5RqM3cPA8pe8pU0/84itCKQiRgUmUiTMM+L
         k3wcQF+9fDf4dnhovfOBSlr9yBGelQmBGsmgTsGhHryee8UTVYYCHsHWq632/hxKfLE4
         SKwuGL+xYX0shk+pjk+IUWx0PT0yP7KcGlUBM3PkuoeRKEDGP0BJQ1KtgNx2wT5Sl1qo
         xebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354307; x=1797959107;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SOUvPryD+u2DQB6R0IOSu0d+6I0LDYHdsZefK7KHh9I=;
        b=jPYUcVjTKqI9Xu+lpywK0gKaAOk7aSIWeN3m9DTuuXHcXdtDcZ0L1oCGM79/Ln+Whb
         MDPJ9F5lbrVSiu+0xbpcYLBt6+Va0rDRio88QKtExF8diGJbIwNRBex3DgBR6yVkYOSy
         XqjM0Gx/feEGNBvLf1CutOvn9Qyc91R0iL0TePgrqmV3fkAVC1nzarv95VKky8Desq5E
         lvAaO3FV4buEuHpF2/JV5HLX7zORulMTpDROK71+H1NyBkjeHi4FRQ/BPynD5Cfc4wxP
         JigkXXeguMtkeLRl4Y+1KDfgkJ6WvwNyVvKbgNWjFESIX/v2guXQP+40Dtqj07kEhnTN
         T2hA==
X-Gm-Message-State: AB4q+uEmd0koq94vf+pZHdRzKaDXpB0Xa+959xGNm2jlyJVcVWfNdRyp
	kyodOe88ky6pBeQOBNUc3AiNhYUyh+fgp8iceNjNdKp4bvPnUP0sJKe1ECF0TNMQ
X-Gm-Gg: AZFdTZdKwHIpqqiBsMl+5c7EYlmwNvxNtwYEVqOfyVYRY3sCZeYFLYdIr9Pt87pBzMA
	tMmjZt+fxLn9WBXzbiIqKN9UPP/OXspoJ6C2UvCEjgICIXZkiPMdIfqMOZCX+yn8wjPZc4XFmZQ
	3IokWT4sanoEEaiJVlzC6DVm+ODBo138qjXFzNCSc53jYmm+kOJGeH5tK/vbcIiLNHFGcimXMCr
	jzZZrK6/BVDDgLTXLLZoDZCPuaYPYjkuo7VU/0f4aEJM71sPfjPI1zfRAMZBA9NexufP2Yu9tU4
	ZpJU31I2kjABvtaCihSb0CCOSAbFOCux/OPdXwvDx2fiAIrVRecdjwdJAgAgf8WRVhUeg3+++3i
	i97VxSEtghdaNtw8hkmCUwgDGpoWr5ntu7SCmGpcmQu3tE5TPI1mUYvTuXbApUw5iTIsQVs4CBK
	FWImfmSvU88uMxNhuuYTOKtYtFCG1wsxOMMprdSlSm78i+1vxstdsRcaI+KU9ZxEpo/eKrO3Va7
	5N5ExNqA6hSvoKyqPCC2nPAChTCysPZWzxfO73Bv50JFu5UQllF4XpWCudINHu3/rVePbFhRq3C
	D8fnCfqg6CmfOxJi8cBo73U/86m54+y4ZsyCxKDRv97lFVLSriI+jsGX2i0uIK+nCWd8
X-Received: by 2002:a05:7300:7496:b0:387:4952:474c with SMTP id 5a478bee46e88-389fc93a796mr14013790eec.21.1797354306619;
        Tue, 15 Dec 2026 09:05:06 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm5490061eec.0.2026.12.15.09.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:05:06 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: Alex Hung <alexhung@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: intel-hid: Enable 5-button array on Huawei MateBook HZ-W19
Date: Tue, 15 Dec 2026 13:05:02 -0400
Message-ID: <20261215170502.1546579-1-mateusseiboth@gmail.com>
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

The volume rocker of the Huawei MateBook (2016, HZ-W19, Core m5-6Y54)
is wired to the Intel HID 5-button array, but intel-hid does not create
that input device by default, so pressing the rocker produces no events
on any input device.

Loading intel-hid with enable_5_button_array=Y creates the "Intel HID 5
button array" device and the rocker reports KEY_VOLUMEUP and
KEY_VOLUMEDOWN, with the keyboard, the touchpad and the other hotkeys
unaffected.

Add the machine to button_array_table so the array is enabled on it by
default. The DMI strings are the ones read on the machine:
sys_vendor "HUAWEI", board_name "HZ-W19".

Link: https://bugzilla.kernel.org/show_bug.cgi?id=197337
Reported-by: mojed123 <1913924809@qq.com>
Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/322
Tested-by: mojed123 <1913924809@qq.com>
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 drivers/platform/x86/intel/hid.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/intel/hid.c b/drivers/platform/x86/intel/hid.c
index b48773912..38f5ef0a9 100644
--- a/drivers/platform/x86/intel/hid.c
+++ b/drivers/platform/x86/intel/hid.c
@@ -172,6 +172,13 @@ static const struct dmi_system_id button_array_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "HP EliteBook x360 1030 G2"),
 		},
 	},
+	{
+		.ident = "Huawei MateBook 2016 (HZ-W19)",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
+			DMI_MATCH(DMI_BOARD_NAME, "HZ-W19"),
+		},
+	},
 	{ }
 };
 
-- 
2.56.1

