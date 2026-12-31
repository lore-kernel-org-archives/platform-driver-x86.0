Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717498;
	b=MZJC8NIL44KrGGA1ABck1syrxteimq3Slq4/z4Fzcv3knIVusuygKNnGOCvvRHqXG1Dx
	 HNIW4pjZayeF+xIixYIfd3FJOaI5Sj+poQtgX7Pu3KkCNY9ZG3v+Y6qJUizz1BhkZtxz8
	 hLSSey7DC4cBB85S4lUZojTTP588nrlBpqBfs6ujiYzSjpjWMXhSz7hksMRCn8RypkWgi
	 UKJm0AahpENn/SHhwVxHjAWZzK911FV93uhtelXKFqi8YQuPG8aUJqRGMZmRobRSJX4Xh
	 Jd5KnJmhHzyof2c1XTXtrHyjD+l+RuTU/a7ePqWURvdI3WwtbkSwYWRm+noABpHhp8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
	b=yx5JWtfk7rk3ADJcb22V1Pt7krIgLCpx2n0n1ADgD8hlW9aUoqRcDfMlrnSQXLeEJvbd
	 ml2o5RkYWGtkkX4M8Rnh2ItrM60lX0xyAdErtA6ckmnfzrivjjiTgmt/MiJgxfWD570mz
	 N3i4JAPKfbFa0O9hIwuFkRYlutRkQ3v96YkJEihG76ljzacGrGWs1eIVZLRk0F03KeWqh
	 wyRl6UZYtvFN2N0Oz5eOq09+Sid8W/d4v+5100pRHTr/bX52D+mJAMfFHG5Ywduri6SD4
	 JZzSeLg/38yvWPUygKYSXzU7ZlcAlNMcaTBBf+lo/BYDASID62jUa7izXmgP3/39FpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vy/2KM+e";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8040F606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 11:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8040F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy/2KM+e
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5a82078eb6so285457766b.2
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 03:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717496; x=1799322296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
        b=vy/2KM+e/u2sCyBpp/WJoy/Na4PT2Psfg1qsrzDmSGaEqXQXpUpD9JeJmjLSjc/zOe
         SY5NL2D0hQUUIHrIa1KYOE4i1A285m9FsQab6PXJe4N2wI1kWnDL04OFZ6skWCk9oR5s
         6eNQR4xbGl5IIE1s8nzGU1Wml7oCZxMndgRnXHkq6xVvYfaJK7aKRf+Oc42Mn1NsotIw
         O1vg89b1TLH3N/oHP+SGDYXjK7//DCHpckHxTthfW1SkCPjY0OqWCVMSP+JX/MxlCrQo
         LsM2bQlJUe2L+VOfjd16TtF49cjidjCoLHu4Mz7HDg+dqruskeij0mO0IGlZO7iYvzyt
         sIkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717496; x=1799322296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/a2LocB154LVcu6pB9rUaAVL0Uf/CPUhZWY2UOwzMxQ=;
        b=K70+goaFyrzXX7ByA0F8iLsOBuSe+zckmDb4RWiut+hsyHnpn4uCu+FW8jsuG2dsiy
         AdDqHfJse+AG9yDqcajOuuPfIjWhpcZuIL5SazsaAM76weWKBIPxsn/7UzDL9/OKK9GQ
         iTyfrGr5Nut76UEUI5zT9/wuZjrqDZKaOf4OgLlMAHWqjuyzKjgIiA95W00dyF+lZmbm
         yTDzfoyqSBmezg3E3X2T1dYCsrr+P098dEfvJhB41V7wQn73c4wMqWeGIOiClWf0VSSR
         014vN6m37wfQM6felx13mAvP27O3b324R8PLBPlOzKlWQZ+dKMf4cLixBZhFns+9kItz
         y9Wg==
X-Forwarded-Encrypted: i=1; AL+hErElqB3qGZQYh7SZ/6PkHdZbHJnmfl92JunxFjnD09lXBdJuuFrTWEcLcpiuue02rkRoXWSurKH7I3GC9b2qpJEhHHVA@vger.kernel.org
X-Gm-Message-State: AB4q+uHcf9+27Syt2nMbp7Cn8xdYZj5baBdGwfJCnjgmN4fEp/ajQBN+
	JWghdW9zSSCcC9mH+Nj9H8V7KPnDWwpQesmfbfUdVfmFJ6D16qUT1fWy
X-Gm-Gg: AZFdTZde0TnBRWzmrXL9GU1wnKWNWc68H9oJB0w2iZ6KbccOu89oiRkLYLryPnjzj8J
	byFq6yGRV4TqV4yix4SxIbPbYU/APQLf29EDkPxnuziZavib58Fk7FDkbXCnrZyIlFW71ZGUJe5
	h6kY5i7b2pvjCVz9PZci3WS1zieNF0TX7sgohsVz5uE0oXKhMl8cEC9ZlUd3XJoUNgHMR52hzmm
	KxTPZlcntmofVruBMEzgpO8o+HZa9Hrv0Tf/NV4r5SwQcDuRt4LcAvROMS2Yc6zrERugXR6KoGX
	Ri0tV5+2q631Y/42/4Qb6csO5zRDbGmm7G/uMhOPU1flIRNEwhmtns88wusVSw67HT8/AHbXj+K
	bhcy48SPflWMwTgvW2txazr8TyYYpZ4IfciHarBYXy9epqF1XrY/Pkxp6yILRZWpbSWJfiCgSEM
	RfyFG8V0kp59YepxLjYidte1Fm6GLoDn21BwK5v2JFXlZWHD2jO5wlXECiMFHsIOVeClLHDVZPu
	6kLcJfPLhRZ3sT8seHw6Scc26vYa39sfeCH8a0IrhgxujXaxpyZT3k21UDv+Apg6oeKmgc+yaJC
	0/72hraoUhOUqkBOZ4N3oIGphh2pq1o5U2cf23EDhAeinfA73SxPSIZrPlfbcTetiOdkX5lLhsr
	vpuouHFdvfTerRgwMWX3c
X-Received: by 2002:a17:907:180a:b0:c59:a638:7769 with SMTP id a640c23a62f3a-c59ea8264e0mr1607144666b.34.1798717495411;
        Thu, 31 Dec 2026 03:44:55 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm1054832066b.86.2026.12.31.03.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:44:54 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Jaroslav Hejtmanek <hejtmanek.jaroslav@gmail.com>
Cc: Ahmed Yaseen <yaseen@ghoul.dev>,
	Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	=?utf-8?q?Fr=C3=A9d=C3=A9ric_Aime?= <frederic.aime@gmail.com>,
	David Dietrich <d.dietrich@vortex2d.net>,
	Armin Wolf <W_Armin@gmx.de>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v2] platform/asus: asus-wmi: Expose Full Speed as max-power
Date: Thu, 31 Dec 2026 12:44:46 +0100
Message-ID: <20261231114448.1884676-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231-asus-wmi-vivo-fullspeed-v2-1-39a808b24b99@gmail.com>
References: <20261231-asus-wmi-vivo-fullspeed-v2-1-39a808b24b99@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Jaroslav,

On Thu, 31 Dec 2026 01:08:16 +0000, Jaroslav Hejtmanek wrote:
> Łukasz, could you check EC profile and power limits on the UX5406SA
> when switching balanced -> max-power -> balanced, and note whether
> thermald is active?

v2 works on the UX5406SA, max-power is offered, and both the EC profile
and the power limits follow it and go back afterwards.

I switched the asus-wmi platform profile device and read the state 15
seconds after each step, on the 65 W charger, with thermald active:

  profile     DSTS(0x00110019)   EC profile       MMIO RAPL PL1/PL2
  balanced    0x2a070000         0 (Standard)     22/37 W
  max-power   0x2a070003         4 (Full speed)   33/37 W
  balanced    0x2a070000         0 (Standard)     22/37 W

The MSR RAPL limits stayed at 200/40 W, and the EC set no limit of its
own over PECI. As I wrote before, on this machine it is thermald that
applies the MMIO limits. I did not repeat the test without it.

You mentioned that on your machine the combined profile showed "custom",
because amd-pmf lacks max-power. That does not happen here: asus-wmi is
the only platform profile provider on the UX5406SA, so
/sys/firmware/acpi/platform_profile showed max-power too. This test
therefore says nothing about machines with a second provider.

power-profiles-daemon was running. It does not know that name and logged
one "should not be reached" message, but it did not change the profile.

One thing I noticed: while max-power is active, Fn+F does nothing,
because platform_profile_cycle() returns -EINVAL. It works again after I
write another profile to sysfs. Derek: I understand from the review [1]
of your commit 5aefbf5b6879 ("acpi: platform_profile - Add max-power
profile option") that not cycling into max-power is intentional. Is not
cycling out of it intentional too? Without that check, the key would
wrap around to quiet, the same as from performance.

The review also suggested copying what the physical button does under
Windows. On this laptop, Fn+F on Windows does include Full speed. It
cycles down: Standard, Whisper, Full speed, Performance, Standard.
I am not asking to change that here, only whether the key should be able
to leave max-power.

The kernel was mainline c912c0c963de plus a few queued patches and v2,
with the path changed to drivers/platform/x86, because the move to
drivers/platform/asus is not in that tree yet. I saw no freeze at
graphical login with this kernel.

An AI coding assistant (Claude Code, Claude Opus 5.6) wrote the test
script and helped me draft this reply, which I edited later.

Tested-by: Łukasz Sobala <lsobala1@gmail.com> # UX5406SA

Thanks,
Łukasz

[1] https://lore.kernel.org/all/e801bef5-158e-4422-9c23-93dc2210f734@gmx.de/
