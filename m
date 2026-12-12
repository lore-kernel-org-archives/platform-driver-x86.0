Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097760;
	b=1nOoJ0vrcIdSjZJkg1+c99aEx73LPJkFONfkvcrx1Q8eqS91B55F+5/vg3hvvHuFjJ+c
	 NaV27L2bQeu1zK2XcX8SJhFqGt2VSUQMmooRPAc93uUpeif1/Y8iuRcJsOyZQ4z+Lu7Wu
	 ZWIdyzlpd2lf+3MkQBI7+ao3lYmNcnQsBOs448Yovz9A2aPQo1GyeOHnjvSa5eH/Iuhwv
	 OrfF5BOX4qH4nlQsxtDeQk6hTZHZvabE9V8EUmCXLbE5GaFWoPbGTuPgC0W7Zo9uFzKhA
	 tb7hTb5hn9MCNjtmdNLA8kjwETL68tW9R+0AGD6kHXTjhRuKJYa1q/MndGQ1IsP+g6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
	b=UAbUnmeedI1z2V00G2GOOBaTjVakVb0OMCURe8ns39aLFn/dD47Gt+okMULmGOggtsZ9
	 pFowTsLUeqYzzFoAUmmYvNbYEZi2+8DpO0OoL8NzOgDEqIEZdCri3Sk+YBkNRDOeBO824
	 heGR+3i2JuLOFqSkCiTTIrk99VPgcKNJnVaLD0GIGpc/uFiXUb1WXnIzCyW7ePTrXz+gr
	 NsvwBmNB4vEd29VxwtKOBL2s4JfL+E1W2ecCm5DNc60fEP3CcN57cEJ203RO+dL1RBklW
	 ar9D2ogvQ9ypdbJlGIFXfKhYtibi8cYodmYmYJc+FSDeZQ+r8zcKKTJDGayWiZ7ZuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3OVbmyg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51539606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51539606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g3OVbmyg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so3115599eec.1
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097759; x=1797702559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
        b=g3OVbmyg+FS4aBa9Y9A7YTPzr+kH3DKmkNj2v/WpNIuXwXbxy+I8OWD9/61W0cLSd4
         2xqIDRpr3+qLC5hXhpMfRXy36klmsE/Sj4Onn4ugtyxa+XDxICNGa6RJHeRDZ/qsaJXR
         Uc7S9sAVc/MVPCQiHfU+PBmIqznEpfnN85At41S03F7HjSBLc5DlS7C7SA/9Mql+tj4X
         moqi2WWLRg0/mu4gCVlTMsdVMyszQM9FKdRT68SvLNV40iTaIj+xqJOjzspyxzmIU8N6
         q5v0WfhKAN40oc7ZnJshnYxGhdevoivfkZSrlzMa1LpdQGYFBNh+viLbzcXgavmZHYUQ
         G9rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097759; x=1797702559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M0U2DQc+G7HuIZD+xBdgvAWB+okddWeQIVOmDSnFIMI=;
        b=UsOK3ZX/pFsgjmAAYwPQ6Nn3y/spcT/YCikvOpsQnFdBeMMTTbxox1oTDRcbz/eUm/
         K1kuUjd/uxqhzwiwzuH80sNHpyEQIbp+aezHw6wmz5/BWUUFQDTXnj3mbSqEa+H+BqOG
         DReXWKLi8Ap2q8d4m+CX1tZoB8ts/ZSJYDdiAz5drmGva00vQ5459k4VphyIO8UQ2jUN
         Y+jL/Eg4ya1UaTe7OF5KvusmUInE0NEwDPPEDmJGEAO5P9S5I8QfD9N8RrshwW9yd7X9
         7ixuMZt71a8NJgKucRA3lHAoQPLfKVBEd45AtwqbSvCPyf8cWK/khdgaxrmUzyuHMqA4
         uKPw==
X-Forwarded-Encrypted: i=1; AL+hErF6tMMY5NULYHyNq8iiyuljnyIWafx3N/VqA5pARCB5X0ajra60L0r0NszRV53woidIHiOGFYCQgMx+07L8sdxGRyFt@vger.kernel.org
X-Gm-Message-State: APuU4Z9dVHPthGyhIn81vAjp+530Y0hobto6qy9tutx3W7zzjT6JVYih
	BR+sB3UjrCfBSDbrIXc66G9JaAKXnEo4fZrdBKE4Xs6b5kYkrL27+CIO
X-Gm-Gg: AZFdTZc1jw9Dg9x2HhSU50tVRuQ015zaJtYvl/G3M9tURxINjZCXSx6SZQ/fMRBolKo
	i4TEJEb6/qjJJh/OezqLTklVBFkVCgQl9v5XkR2mJ1K6/DoMCgTjxAJTiQ0IjJjewqnYZlxI2YI
	g7hDwX3BId4f9D5i174vGFTDLpLGe+mJ/lq7X48Vj51uirV5c6itZRPeRws81mG2vOBbecuH7pZ
	yaqKrj+Xbd2KEiZuxkU6P+BJQ/lMP5mjNvj4pKrRPCucUtVsBwG3rRjg9eWrhoKn9HRPN0tPrkS
	Lh1UH29BZU6q3pNlXK80KDl01isb+UMPI79+zZj5ywY0cDslcXR7OB1gCgjft8WE3tqyegM++40
	CF39ATcDoSm3NsFpTTbLsvxjpTv/9YrmSie16wbu/mXY982/3rVdlecnanqNtu0gKEY2Wlja3Gz
	mVNZzVzG15GzGnQl28YJOWsLFpE/W3BdNs8hZ6oHjR+7rBQoBedYCUP5glALO3PArShG73ouCzv
	6NgkGLzJdAkC/NdUFuImr4VmMXpRdc2g61v+OiTMu/f3PriMdMUQRTy+5e0OF3OePJCeVeQbSdE
	NlqDThaM2JuiRN3qlIEMPMHEp4TEsZuNKV5JHQsHvCoStXFU/YG/
X-Received: by 2002:a05:7300:e402:b0:386:b070:6f1c with SMTP id 5a478bee46e88-389f63830c1mr2948729eec.21.1797097759221;
        Sat, 12 Dec 2026 09:49:19 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:18 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org,
	Alessandro Sangiuliano <alex22_7@hotmail.com>,
	Radhey Kalra <radheykalra901@gmail.com>
Subject: [PATCH v5 0/4] platform/x86: hp-wmi: fix platform profile values, fan freeze, boot initialization profile and s2idle Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:17:59 +0530
Message-ID: <20261212174803.19785-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123152917.14260-3-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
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

