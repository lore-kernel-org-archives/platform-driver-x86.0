Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539759;
	b=w/eBxdJPz7kxAO9casXJefZL4OI/2QKyRg8/hfA4RlL4dMXe5OUpBxq9Qs8P+v6h6mY1
	 w53BgvuJaEQYcEdJzRwzaOiXX3/mEdzuFnIwX9v9BPgvI2/DWvpYcqDuTp8dncGOa2DFS
	 M197TPDHIaEhDBvCmQ/gfcBQZCvQYZD/Q6/AKsUyMkMJia/pQjcBOL+gCrZVdGwBEVnBz
	 lLDfpts+4Zrgdz1u25uxU7k9OYgwIE0tRbQ1EjS1+E/zKYL1YCKNYBr0abqWajru+6nzK
	 EkkgAHgtv8LceIAWULfxX14RzDF5IdQSJd72Yoo/gUCaeE26dq8Ll7Gj8dmNeZ1RHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539759;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5D74Il5+iVnUUklrYaDcXQf6+UXUe6siVI+aCtwXsdw=;
	b=GL1Ph/oTgqW65EM4hZTczcgcVlTW4udkLTaevgy5zKhT2Lk2Pp3LML0Adup2wWgtoY/L
	 CUWA0FuvD5Uce5CQzfrlimuPgIXznuYx9UojbmZWrH9rb8l5qRUN2yJMb1I6oUhyl9iD0
	 qlZ2e2DbJbc3vjuRU0r96xbBSwG3hbQ5nFTDGmP8w6erGCH3dS100X6bcNawNPbWMFG4f
	 QmfVdlccpfy/JH+3dX25/85RiC5Un9JxszuT3NwGlrztkpNKDGO1Mfo/5BqxsD/RsAQVU
	 z4pngoO1ZugCcPGIurNnqoFhK08hhEt2mQAUfclzWZian3p5F3XP/zJJ0wqZ/6kHfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=RCzBYVs6;
	arc=none smtp.remote-ip=31.44.14.19
Received: from forward503d.mail.yandex.net (forward503d.mail.yandex.net [31.44.14.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0860606A31D;
	Thu, 17 Dec 2026 20:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0860606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=RCzBYVs6
Received: from mail-nwsmtp-smtp-production-main-14 (mail-nwsmtp-smtp-production-main-14.yp-c.yandex.net)
	by forward503d.mail.yandex.net (postfix) with ESMTPS id AC499100065;
	Thu, 17 Dec 2026 23:35:45 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-14 with ESMTPSA id eZhl9e6g7iE0-sUR09R7I;
	Thu, 17 Dec 2026 23:35:44 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797539744; bh=5D74Il5+iVnUUklrYaDcXQf6+UXUe6siVI+aCtwXsdw=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=RCzBYVs6kzppnQ67wnQq9FG9bifGiY3B/SIWqBYXf8EPHDvrCrtA4RqgCPS4mha3f
	 7Ql+ARflpLR7KCUJ4AzZoaawFplZAXZsqILoFUo5MfJds7hCCbGAsEsamrSebTP436
	 +Fm7Jo3bk7cOCUpzrW/BGiDAil2q34c+4InmmDYE=
Authentication-Results: mail-nwsmtp-smtp-production-main-14; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zheng Shuyang <yhshzh0@gmail.com>,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	=?UTF-8?q?Ren=C3=A9=20Fritz?= <rf@colorcube.de>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Date: Thu, 17 Dec 2026 23:35:40 +0300
Message-ID: <20261217203540.346246-1-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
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

Hi Fuwei,

Tested v6 on HONOR MagicBook Pro 16 (2024, DRA-XX, iGPU-only):
- platform_profile_choices reports "balanced performance"; switching
  balanced <-> performance via sysfs and Fn+P on AC works cleanly.
- Fn+P on battery is handled cleanly (0x2a6 is no longer logged as an
  unknown key) and keeps the profile at balanced.
- Writing performance via sysfs on battery returns 0 on DRA-XX (the
  firmware does not return -ENODEV from \STUB), and the profile
  immediately syncs back to balanced via the EC event rather than
  leaving the cache stale.
- When the EC is in HUNTER (mode 3), platform_profile reads
  performance, and writing performance again keeps raw \GTUB at 0x03
  (does not downgrade it to 0x01).
- One minor note: entering HUNTER (mode 3) emits WMI event 0x02a8
  ("Unknown key pressed, code: 0x02a8"), which isn't currently handled
  alongside 0x2a0/0x2a1/0x2a5/0x2a6.
- Existing fn_lock_state, charge_control_thresholds, platform::micmute
  LED, and hotkeys continue to work with no regressions.

Tested-by: Denis Yakovlev <mfthesun@vivaldi.net>
