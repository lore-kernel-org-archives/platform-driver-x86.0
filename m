Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398376;
	b=r3WcW5RE7unYCT6RIScAvOpEzCV9K6uXjFlTuEKzjuOsLknj2jHMIGG6CcNAeIZK3KwN
	 m/TfvWxymUxkvSb+OwKFS+TLEeubjyf9UvIVzJ9VwhcxqH/n5+A+cYQDFWtTlA7FUu1Oo
	 +LoARrmIbnoeezZJ6gxwz1TETCBU8Xykngn0CJ309DOZUgsVJvNSOGXjtKtmt2uEfilMJ
	 viY9Z5xDc7QfvTntQ1oBvruYCwjJ9KP8/iNarnVpsbhARLT7tUTyR7eabyDmc9JrpLzw5
	 AhSW+T5+siW36EYZhc66d+kvUrWsebT261njL5Hfhs6xoXdszim7rKvyxdAW1bJC3gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398376;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sPi2EI1Ljiu1Rl/hlgCj1VUG3m/VNi8g4su3V5Bkr6s=;
	b=WzFA1v4vxJmAJHIy6vmLLHmwLnWi4OCfzv/4dehdnJE+3TarwomOPjUuhRw5KsoQu8Or
	 p4BFhqshBX/d47GEgpV4bc63MYd7fmbDMV/ocrRk1+JbIyTQLCMjlkRka6BTnT/RXD45s
	 fTNaGGgmLr03KVfqP7QmoSMwePHewIj5j3385HRiTZnHJ9HQhhixOEzqj7SkCLTedoKpT
	 NM4FzRukTiKUWkf98gSUriT2upV69YDyxppirlO4tqRIeUX3cdwGiH5dKx/Lh4KfMQWSQ
	 hA3RJr+aou/LPxR29g2jQo1q46z9+wZ8FCWiJJEdRakQ+cZFqWhFIbQibj5XrYW4Epg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=IfeIOMWS;
	arc=none smtp.remote-ip=79.135.106.100
Received: from mail-106100.protonmail.ch (mail-106100.protonmail.ch [79.135.106.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147FC606A326
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 05:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147FC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=IfeIOMWS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797398372; x=1797657572;
	bh=sPi2EI1Ljiu1Rl/hlgCj1VUG3m/VNi8g4su3V5Bkr6s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IfeIOMWSrT+hHryTVmtWGz63m1UzVgV691NuC2c+7shhky/EEelX0Tj76UGp9z7DL
	 HwQJj5Aj8lMNEQLfLvfnLBc6OTNp9972G/5TfiEhTH5b37n7jyZCvvDW/hjpwDK42i
	 QFcVfV5vnKuBmacjxLDmAeZhoXUTxeNaB2cYSvUvP+ntw1ScalOmOp4jU2sPtq8cDS
	 QHhkWU6MyKZA68UbGfZoj6KlE32KMY7L/UznxNDRLCph6JxnvIC36o/gHoy3H/kNpu
	 ypLQYp5WD8Ucet1Tsn4GiOPV0HpXOXQp/5sxWoyEpkre0L6GZ4COBP2D2xFC5/V+XB
	 fvAdvFe7Fsy7Q==
Date: Wed, 16 Dec 2026 05:19:25 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH v2 0/2] platform/x86: asus-armoury: fix notifications for grouped attributes
Message-ID: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: a6413b61ce370e9067e8a5aebd5bc716d9217996
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Both fixes are the same mistake: the code identifies an attribute by
attr->attr.name, but callers always pass a current_value attribute, and
that name is always "current_value". sysfs_notify() therefore resolves
nothing, and asus_bios_requires_reboot() never matches.

Patch 1 threads the group name down to the notify calls; patch 2 uses
it for the reboot check, so it needs patch 1.

Changes in v2:
- Rebased onto pdx86/for-next.
- Link to v1: https://lore.kernel.org/r/20260828111232.74443-1-yaseen@ghoul=
.dev

---
Ahmed Yaseen (2):
      platform/x86: asus-armoury: fix sysfs_notify() of grouped attributes
      platform/x86: asus-armoury: fix pending_reboot for grouped attributes

 drivers/platform/asus/asus-armoury.c | 23 ++++++++++++-----------
 drivers/platform/asus/asus-armoury.h | 16 +++++++++-------
 2 files changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
change-id: 20261125-asus-armoury-grouped-notify-a3153b01bfd0

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


