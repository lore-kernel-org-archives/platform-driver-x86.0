Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427441;
	b=fYb6el4UHZrQvuuUFxj4j7UTiFhzXdCHREEAJl7pb5/iJ2vsgjPtwE8ZtZYyoZFOf0Sa
	 lg8II4XCQ11UfWoiurTh/dy17+IWywaPdUJFK0aaTugm0wKfX4lma/aQyRmeQIuFtFhUd
	 9SscKy69hhTyl+0AZIUQgpKdMbqMd3GMGU9aDsKzE4M1hlUPdLZASosCtHkF5N9TU26cc
	 m9/efmkI+VckM+EL0vAJZ2E12r9/QvS9NQIDtQV1QWKt3SrneibglI4aXhl9AIYl5Jezo
	 WaMxl+YDG58Vvvy9adcWerEU5ouQLm3AIb4zXGxDjoIYwDzwg3kDLLzzI535Rm46HXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427441;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=fz166PkrKDBhn0LU7KGu7J/bgp1kfzXwAtR2p7tjDy4=;
	b=WxO4d0+JjEVoxTQPuuLGSN1V9jQI0FwRy0X5CeK6ldwO+vPSHJQumjN9u8PWZEmQ7f1j
	 r+c/Gc4s7i6Q5cSL5IosQBKdohq6rMAtE9i2BuPANtkHJjnnAq6XmM/oDB0OgmCSSsJHD
	 8jIhEmsjBigAGXD3Kxj4yP0HdiFuvGYpyUEIS/tT0qyOmc8SG4fbprFXood7kSXl+Zfdw
	 mE2DF2tv+V8Gcr0TrAQ4kN8Lles8VKpoOamhIyHbxO5BPm9DrwJitO0R/O6Bsa6+y374a
	 GWpSroFM+m53h3LW3sq/jNHdKZSUac7zwnI5GRNC9BMMf4VNHyz6+t80gn8ndrvkUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MzxHMHmA;
	arc=none smtp.remote-ip=91.218.175.149
Received: from out-149.mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD5B606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 03:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MzxHMHmA
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fz166PkrKDBhn0LU7KGu7J/bgp1kfzXwAtR2p7tjDy4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427438; v=1; x=1799032238;
 b=MzxHMHmANkxQEhrK8pJuIUiuP8juW6geadUlN20ZfgHgl6mDObKYKkv9z477cK9nON02pq11
 0dVBPqcf9lHCFvnknpjq1QwlIn5Ds5ho3puAeb8jzcBIfH/qmdXHLGK916osyKH2NzJ5E2VvXDZ
 UXhW0wubhfyw8oYx+PXGQhVc=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd3d272caca573dc;
	Mon, 28 Dec 2026 03:10:34 +0000
X-Mizu-Trace-ID: dd3d272caca573dc
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 04:10:27 +0100
From: Denis Benato <denis.benato@linux.dev>
To: hugo@hsal.es
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>, Ahmed Yaseen <yaseen@ghoul.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Message-ID: <73d648fe-cacd-44ce-b5e3-49abec89edd5@linux.dev>
In-Reply-To: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
References: <20261227-asus-wmi-egpu-notify-v1-0-9ff6ad3a6f91@hsal.es>
Subject: Re: [PATCH 0/4] platform/asus: Notify userspace when the XG Mobile
 connector changes
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <73d648fe-cacd-44ce-b5e3-49abec89edd5@linux.dev>

27 dic 2026 23:04:09 Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.o=
rg>:

> I have a ROG Flow X13 GV301QH with an XG Mobile, and I want userspace to
> react when it is plugged in or unplugged. The firmware sends WMI events f=
or
> this, but asus-wmi only logs them as unknown keys and doesn't tell usersp=
ace
> the egpu_connected attribute changed
>=20
> Patch 1 ignores the events in the asus-nb-wmi keymap. Patches 2 and 3 are
> preparation. Patch 4 makes asus-armoury check the connector on those even=
ts
> and call sysfs_notify() if its state changed
>=20
> I interpreted the event codes from this laptop's DSDT, but I don't know i=
f
> it varies for other models

Hi Hugo!

Thanks for taking a look at the xg mobile!

I also have one and a rog ally, I have also discovered some packets and ext=
ended support for it: you want to check the "add support for rog ally" patc=
hset, currently at v20 as it exposes properties of xg mobile to the userspa=
ce and also makes use of the correct activation value (relevant for AMD mod=
els).

I have taken a look at the initial code and looks good.... I don't know how=
 to handle cross-work effectively, but I suggest you join the OGC discord (=
find the link in asus-linux website). Simply ask for me once there.

I don't know if it's better to combine these patches or for you to wait the=
 rog ally to be merged, or for me to work on top of your work...
I ask Ilpo about this.

Best regards,
Denis


>=20
> Signed-off-by: Hugo Sales <hugo@hsal.es>
> ---
> Hugo Sales (4):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 platform/asus: asus-nb-wmi: Ignore XG Mobi=
le events
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 platform/asus: asus-wmi: Let other drivers=
 listen for WMI events
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 platform/asus: asus-armoury: Support custo=
m show for read-only groups
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 platform/asus: asus-armoury: Notify when t=
he XG Mobile connector changes
>=20
> drivers/platform/asus/asus-armoury.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 123 ++++++++++++++++++++++++++++-
> drivers/platform/asus/asus-armoury.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 11 ++-
> drivers/platform/asus/asus-nb-wmi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0=C2=A0 6 ++
> drivers/platform/asus/asus-wmi.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 46 ++++++++++-
> include/linux/platform_data/x86/asus-wmi.h |=C2=A0 12 +++
> 5 files changed, 190 insertions(+), 8 deletions(-)
> ---
> base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
> change-id: 20261227-asus-wmi-egpu-notify-7e2c2fa23aa4
>=20
> Best regards,
> --=C2=A0
> Hugo Sales <hugo@hsal.es>
