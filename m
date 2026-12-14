Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261778;
	b=aygDlylLfti0Cb/RAwcYt3/s+7jLSP1Ks9x/KX78mzUvbaNnnSfDEDWLk9B7lXaextu3
	 w2wi5tUWiFn07Ab/8jSO2MEfPmh0ImE+NM1EJVpljF3VuZepDLyQwqgG7IZn0caU9IZzs
	 EszBzlgaVxovcIa0LiUlnk0MQSy2wjWhRKXSVysddBVXYoJiXAAYetWnRpt+BjglU8Ukv
	 J+mZ7ItrW78mzkt17ZDslL36dlUd4dD9bc04EypVTLd2hL9z9PLp/tZO+ihqSPseeWyTO
	 izKKbLpTTuqyV1ES6O262cnRS6eMNVePsqQBp8kpewNPalO6QakeC8E5uBPy7hcyufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
	b=NU+i2EZ2Xf8ecrhBYv5oXO3YpbqQ8uem1GeL81/NALIpRlMrkv7L1ebgyuRX3Hfh7PY1
	 Yf2bWnrPt9JFMHML5QfLtgQtuhwNBG2IddN7zw9AFycEUm4s2BE/7m94c4ZfJMRhYuvQD
	 LRSTNTG/PqmQ8LZaaaO20pfljR1FWmLBmvY9DnDEnVQNsKvOxYoRJGHXaofNOmRNGKlVe
	 8uV6uBGyZMOqrIk718xBn0JgLV4gswFCeTz3DFkd5drm/PqpxN6nFq/4ZWfAhiQTjLfTQ
	 5yzJgxEMmZkvyYAXoXDPNjutSk0n+Kx2pczLGkkZbJH2qJstU5Lbc/F/8n2laR6lSag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w9/JHc2/";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F83606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9/JHc2/
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so4632627eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261777; x=1797866577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
        b=w9/JHc2/TQ+8ATzyM0I1iEPmVSqP5Y+fNOnyMqilcJFQPwYOhQTfjKYybBSOXqHS+O
         3HlmJ2yUnahodxAEE/nHPywbBC+paMKWDmaEAn3X5nxZ9Sgck1cPlDGUFZI5VYmpxWuV
         u/xmRd+NOqHctD+8FU/AF41Gp5QYY23qI/mLoNPF+cq0Mawe4Jo6nHJXJ98a8zyqbFjC
         04fw4wSNEh74sZ9ibhF6ZridnUARUxvk4uz77VbFpjuIcYZkntkWUFf4m73pi0TQCxRq
         jP236kTazX9YuqwBTgJcLaHl7+QyVBS9qpOeoiPMRudfjosoY085ME47Ou9rMcB23jnu
         jyLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261777; x=1797866577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwAt7bVVBmrQOMW/f682Ncc1uh3wI/9SzEnDKsbJXIg=;
        b=p3wh4tfHG4hvM8lSpV7Rl9IoHmY37cLDvmLwLF7HTkQ4MvZ0jIoDmw9SlL+T3ZAFdg
         F2058VzD1vFDeKviaFgnJ0mgal+eIEbacw8alC59QtL3Zgzr2X84eeFKfw7RCZxGUYnm
         yO97F7utbvxrOeGk1qo3KukNfkL1sRifJ94o79o55883YBTPzB+6JoVe3XfIk5QoLuHo
         BaVEb2x4XWocxdWE0I97BSjnqOO9VBfCwWJNZ+KYLlHmOr9+bnwSmdI1NdZLwley7eo2
         EIO4YrkzVwklN+5OMRbK4t3d25ewqPq7brb5kU/AWZJSCp0ZTCtrZbhL8mlMQvG8UMc0
         u1QA==
X-Forwarded-Encrypted: i=1; AL+hErE4PasFZv6LGMnSD8x2EOGxO0PvHlS9wWr5LMxGRhOKOPHVyy49K+88cB/Zq0f4C3PM+WBstnAP4HkbQkKg4MjwKzMK@vger.kernel.org
X-Gm-Message-State: AB4q+uFfrcDms9l5m+KIWj+SSo4zYShs5rRcL/s13nizHI1UTLLFkwO3
	VbecoZKYoXnimaJn82iv/B/pbDbhuiFvZ8LjA/J5o1SAed8QnUgkurAS
X-Gm-Gg: AZFdTZeboNcHX1ESfbedjPuNALXNB2f7kNLcT10qfxorNHqtc6KjQkAkDJFjCa6GsuR
	r8m2PwL0ER2VQRdHj2UicsJOh+cvc/8kR20EEns1RPyUyOGaR7QXpEq0jGCFP2qsw+fJvDEVobp
	U87ppWsgeSVNsJcqVdNMnHlz9t1Fvyypm9W66H0YCCACTth4WP7zzWwlE0H/w1GIuGpOQ8SYilE
	CXZ7Ui+rMXz6O7I8xlJYoeuBhZKaX4aoZKqCtBvOPbVckAMPZGJrFlFp0omYvfqYuDOB+rEGsV7
	6AIBPSbX0LDllGRZbWB5UeYae3YSC/xWrvmixlUaaTpYfR1s8ICipquBVkOp6/x5Iy5O0L5j9oo
	CFuDozJtop/I0JqRVYD1Dyk0zUXLn2og37c+DKnWp8e7Bbnne4FDbhrkrVTO+pwEl9s0i6N4a4h
	VVZt7De9vmDkWmwostkegHemP71RQuD2C2Ld9XF11ie/4rp0y4lE68PbU3p2X9gh6N67PNWkBBX
	7ab1AP2aVKga7nDLU8qGW53Fj0AiY2C5eOU9kbfoTstHXQvebmjYrVcgJl5EUg4IP8x335g6cI6
	Ln7oduPtYFNhuPqoC5bng3tdqcVWiZdGBjEnAgsppmVpxtsd5IEk
X-Received: by 2002:a05:7301:6506:b0:36a:15ee:c20e with SMTP id 5a478bee46e88-389f63d8430mr8995509eec.33.1797261776607;
        Mon, 14 Dec 2026 07:22:56 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:56 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v6 0/4] hp-wmi: fix platform profile values, fan freeze, boot initialization profile and s2idle Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:46 +0530
Message-ID: <20261214152050.31388-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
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

changes for v3:
made patches seprate for clean merge (thought it would be better?)

- v3 changes are mainly for fan freeze pointed out by ilpo,
- added a bool in fan profile params struct 'hp_wmi_fan_speed_auto_reapply'
created a new victus_s_ec_fan_profile_prams with new bool. 
- also made that bool a wraper and re-made the 'if' statement with it

changes for v4:
as per feedback from ilpo,

- drop tested-by tags from both commits.
- redo of commit msg for 'fix fan freeze during load for Victus 15-fb0xxx'.
- redo of commit comment added (on check no warnings were produced).

changes for v5:
add two new commits from disscussion on thread related to boot profile
state and s2idle handling.
https://lore.kernel.org/all/GVXPR03MB115256CD467A5B914F417057EB74F2@GVXPR03MB11525.eurprd03.prod.outlook.com/

- add a seprate check for mapping distinct profiles and add fixes tag,
  ("platform/x86: hp-wmi: fix platform profile values for Victus 
  15-fb0xxx (8A3D)")
  - From feedback of Radhey, Fixes: dcabd63cd12c11 ("platform/x86: 
    hp-wmi: Add Victus 15-fb0xxx support")
- add a guard(mutex)(&active_platform_profile_lock) for ("platform/x86:
  hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)")

New Patches:
Tested-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Tested-by: Radhey Kalra <radheykalra901@gmail.com>

Reported-by: Alessandro Sangiuliano <alex22_7@hotmail.com>
Closes: https://lore.kernel.org/all/GVXPR03MB11525569FC01F3EC3F6C4C885B7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- reorder thermal_profile_setup() to start before hp_wmi_hwmon_init() for 
  ("platform/x86: hp-wmi: fix boot initialization order for Victus 
  15-fb0xxx (8A3D)")
  - expects zero regression

Closes: https://lore.kernel.org/all/GVXPR03MB11525E27F42103778B0DA822CB7562@GVXPR03MB11525.eurprd03.prod.outlook.com/
- handle resume and platform_device -ENVAL in ("platform/x86: hp-wmi: 
  handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)")

changes for v6:
  - rephrase and fix punctuation on comment for thermal profile modes
  check ("platform/x86: hp-wmi: fix platform profile values for Victus
  15-fb0xxx (8A3D)")
    - On feedback of ilpo
  - commit msg: fix 0x3 -> 0x03 and flow of msg ("platform/x86: hp-wmi:
  fix boot initialization order for Victus 15-fb0xxx (8A3D)")

Sourav Nayak (4):
  platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx
    (8A3D)
  platform/x86: hp-wmi: fix boot initialization order for Victus
    15-fb0xxx (8A3D)
  platform/x86: hp-wmi: handle active platform profile in s2idle on
    Victus 15-fb0xxx (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 84 ++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 4 deletions(-)

-- 
2.56.1

