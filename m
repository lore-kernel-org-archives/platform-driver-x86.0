Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398392;
	b=AJ+UdUE5Ei9YRTrmRbWBJo2A4wLYfUJE7jb4ShByIC2iUeRj8Ossm4iizhWBRvJWAdqW
	 vLXUA6eSC0Bed2YzB6Oyd94NRdhcdtEVWm7yKu6eM4KYWNSXZFB4ibmwuiFrCyzKqIlyc
	 pQMWG9t8Ao5eX7K3aG+RGQuN7yJ/YgaQ90xezOT8j/6w0i465DIzmEj3foT7Z0t/wJcCV
	 PrIJrZj1K4h/ZQ+ShlZEWtFG8UG2m8KrMfAkrs1ETQg4iMoMEQDQNRwnhnxDI9DLl0uRZ
	 cH+6BZVabLC6isoIHcHq+9ut5aFFJoDeNH4HMSafF6BmH2Fn45hldpaZlwneTZDLqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398392;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8mzPsMDlrR6TEzkJYGeEXcIEMDjBJdrgSBX7qt2GRJA=;
	b=Eld+jp/3FaJA78dtiyu94lGg6qvwh1m+a2DCCFIefkEQOlWlFcxpHdTxNMkD94O70HCw
	 kw8YN2L9htUXNVVg/iciHHoKHTBL6JeXqo8FdjGPUn0DN7+JegHoaIAxLRRflH7j+RmOd
	 DRKEjuYJRZ+xRevTQmwcrsY1HhZn7TOEMJHRv9JWPGYVb8SCtUF1vNZyXr9/1+iOmzw8f
	 zRMBB8pnPDj+hfQaXHVrPc3OBPOaAgob93FkZPBqSknm68WWtUYH6MOtysurVT4b3iLvL
	 DxJVDaDbeEzcpXFN/m1FY1G6Lrlg+8ZDR6Km82cNRRsOagXmTK2IMaQ3dHrnIRHdxZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=KiH+EhEH;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5828A606A321
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 05:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5828A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=KiH+EhEH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797398390; x=1797657590;
	bh=8mzPsMDlrR6TEzkJYGeEXcIEMDjBJdrgSBX7qt2GRJA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KiH+EhEHIDWcujoyXvAaXoscT6H/7Te44roacvvY+AVagCl3x/K58foblFlysnYbY
	 6hZaVB5nsSJmqDoRSS6AtwFF7sgTtg17FzOBKhYg4DOeZCUSzXB9KhEkV4w1ezmZ03
	 N+AvrejXd+Q74UyTXL7X5uhb6TQ82Wl+Otso25AoQxk9QPsJK7TBYl0ttwzWxkoXYF
	 /RgRIej1Mq6m1qFBfg457ZUo6AT15pfiTfiu0vGpaZiGGixr9dosjvu/CbOpwwM90H
	 YZUPtDWL/XJ3893j3ObnYCUo/Euo+x7aCWri/jDGtyRXS8DRqfhO8Pwp5sUhoXu4Lm
	 gAPVPSaAFwrkg==
Date: Wed, 16 Dec 2026 05:19:43 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH v2 2/2] platform/x86: asus-armoury: fix pending_reboot for grouped attributes
Message-ID: <20261216-asus-armoury-grouped-notify-v2-2-ac455582615f@ghoul.dev>
In-Reply-To: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
References: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: e5c70003faa21e2a875043215b2e2198d64c8d81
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

asus_bios_requires_reboot() matches attr->attr.name against
"gpu_mux_mode" and "panel_hd_mode", but callers hand it a current_value
attribute, and that name is always "current_value". The match never
hits, so panel_hd_mode never sets pending_reboot or emits the
KOBJ_CHANGE uevent. gpu_mux_mode gets away with it because its
hand-written store signals the event itself.

Match on the group name instead, which armoury_attr_uint_store() now
has at hand.

Fixes: f99eb098090e ("platform/x86: asus-armoury: move existing tunings to =
asus-armoury module")
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus/a=
sus-armoury.c
index a4a63bf70338..4bb19dcfe71b 100644
--- a/drivers/platform/asus/asus-armoury.c
+++ b/drivers/platform/asus/asus-armoury.c
@@ -124,10 +124,10 @@ static ssize_t pending_reboot_show(struct kobject *ko=
bj, struct kobj_attribute *
=20
 static struct kobj_attribute pending_reboot =3D __ATTR_RO(pending_reboot);
=20
-static bool asus_bios_requires_reboot(struct kobj_attribute *attr)
+static bool asus_bios_requires_reboot(const char *fsname)
 {
-=09return !strcmp(attr->attr.name, "gpu_mux_mode") ||
-=09       !strcmp(attr->attr.name, "panel_hd_mode");
+=09return !strcmp(fsname, "gpu_mux_mode") ||
+=09       !strcmp(fsname, "panel_hd_mode");
 }
=20
 /**
@@ -311,7 +311,7 @@ ssize_t armoury_attr_uint_store(struct kobject *kobj, s=
truct kobj_attribute *att
 =09=09*store_value =3D value;
 =09sysfs_notify(kobj, fsname, attr->attr.name);
=20
-=09if (asus_bios_requires_reboot(attr))
+=09if (asus_bios_requires_reboot(fsname))
 =09=09asus_set_reboot_and_signal_event();
=20
 =09return count;

--=20
2.56.1


