Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626113;
	b=gxf/dvNk6EbeU5iTdjAJntYeLTvy3uv27qvl46NljlHqGt9zEBBcJxdHB0P4F0fZND5J
	 zi2eFI0zXIV7cW6UfVEVp62oS45s7S3UvUlPa0afOU5BBCqMZnReJCdJ95Hq5JwqXgg+N
	 KBc9fRImfKm4C4+OFo9mr+pBPKR2KrwjEPCnh7DDgAXqixIH7DZxMDbttd/e4xX+S+Mx8
	 MeCTJpYKGc9JMcqPblk0byouIFcZAiScyfbJpcUY5rtsRJrFWQJHxOsdM+WDKmXdPVCG5
	 hfAtbHMcK8NGrUzs027R60gvK9Rq5bE1uHMhePonEJeXZTbgATJfqbql7YHTGC0lOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626113;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
	b=ZGZ7PKPDBPXiAeJA9nyUVw09EvmxFgVImjVMxOQuhbAbxG6rJJkWaNnPhqVO33lYXaFb
	 I5p/VcC47JzovGNSXdZX3dCEKV3A0mmkmYtBHifUg0OsJfMvqLG1eJquspXA7y3FfuDKq
	 54ENHRJOs/xrKYMc9AWM8lwtEIhE8fI9VgT/I78i/578oTbjj8xKYrtFVnyHYvXrwvTGs
	 u7gDf5D4qZUl9Pk9r25FxQTXeRurb/iLl1WhyRSZ3Mi0jyZWtzmtoDTAd5aZcGCI89qZy
	 9X2sIaN6WgErQK9vcmDuDczhTZ8+F19e/Th1dG3JKbD8vnQ691g8dCt1GNZDO98ANoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz;
	arc=none smtp.remote-ip=46.105.58.60
Received: from 3.mo575.mail-out.ovh.net (3.mo575.mail-out.ovh.net [46.105.58.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CB2606A338
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CB2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=G7vNXBGz
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.54.23])
	by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4jjXjy4VMFz5xvP
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 06:48:22 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-rw7nm (unknown [10.108.54.173])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D92478029F;
	Mon,  7 Dec 2026 06:48:21 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
	by ghost-submission-7ccd8bbbb6-rw7nm with ESMTPSA
	id 2B+HIrVWFmtJricAbOUhlQ
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:48:21 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002b4b8fc78-bff7-4e5a-bfa0-a3393994b7b2,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v5 0/3] platform/x86: dasharo-acpi: Add fan control
Date: Mon,  7 Dec 2026 07:48:16 +0100
Message-ID: <20261207064819.1981211-1-filip.golas@3mdeb.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 6248181534351224815
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGZbn3LurzDwmvStQHUNeIRutYJ268ohEg7ukx2I+W0puAXo+sIulZ9srvbky76I/74htJ7TTfxfKu7ixuOBovPx24yhTf3cxN2RgbJQH9Vn9q+rES4Wvg+KL/OzyX+74Hip75S86oQA1y0AiaG0FjnDpUWcI6njwkUuHjNFkEntAtKIMgnymZ35tCJqLqHP2CmkG2iumRW9SokJ51rQJIR5M+s/oYti1fKKPU67dT3fx5GHIbL4taYRwJEU1fYiqcoAdoKNDLAGj1FTIh88i1Jr13ZDIoa1V+wOhyr2IWF89D1qWCrEiwuxcFJhcQogQkLCPsLV650lbE1CJQzoCmkTYFdWnGqkjx/Kp9VU6XbeumHgcE0k6XiXk3vomMQz/2OxolccR+H6DKwfZYPIXIAzlVtU8ZILa2wxWlJxfiTFQXaws8qJ7ssJboBzi8HAGLsKTJape7yiSGxB2PtqRldW9v9SwXr+2TaeZVPY22fg2Kpw01J8hzMAjCZSn5XfdQgecbXI8got6EXZ4xhBKdtopJuLSAC3HN1cqrzPTcwYJ5Goey4F2ewOT7GCE8Z9jN3TeMAu+3i3ikcuXXUm1qA0ETspoUdPSzv5zFlP9JHDqI/xL5K87YMv+U37axljhXn8YGD/rij3deHSZ1UvrDVeYQmP1EUTNlpnv6AEAXCHA
DKIM-Signature: a=rsa-sha256; bh=x7A5PS/8X9sjIW743C+8HTxj5eZQqGLfbz83jV6aqOc=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626102; v=1;
 b=G7vNXBGz7b4Bno7fKR0RYxfhBQ4O7jx6pmIoNLGhL2Cx1oF45FhqiDWIo/CCA/mArkQvvY5A
 xX+wlUMDabDTLwABTT+f5/dhfvAskAvrepeC53hkhNsLCSPNiQE2X5YhvyQN7M7klAOQV0n6wKw
 s8UfS/rb236e11mEJUAtXJsJd+uxHdMKOGaYN5QNuG1iDwtty/yaGfhelyspIcgji7jqkhsw6aP
 RtUsx9NRUFxHoqB+T1K/6J80E7uJi0dA/Pmt93mS5N+rAbqheobPgoUVu7DC1dYouJSsN1m8pvX
 /VS8NPoYhQMlkgLD7BMYAZMCxdUXbdfBO4ijlFXChztLw==

Add the capability to directly control fan PWM and configure the fan
curves. The initial version of the driver only supported monitoring
the fans.

Tested on a NovaCustom V560TU laptop with a pre-release
Dasharo firmware implementing the relevant methods.

Link to v1: https://lore.kernel.org/platform-driver-x86/20261113074347.2301465-1-filip.golas@3mdeb.com/
Link to v2: https://lore.kernel.org/platform-driver-x86/20261123105821.305527-4-filip.golas@3mdeb.com/
Link to v3: https://lore.kernel.org/all/20261127074518.3244152-4-filip.golas@3mdeb.com/
Link to v4: https://lore.kernel.org/platform-driver-x86/20261127084910.3355833-1-filip.golas@3mdeb.com/

Filip Gołaś (3):
  platform/x86: dasharo-acpi: Extract dasharo_call() from
    dasharo_read_channel()
  platform/x86: dasharo-acpi: Add fan mode and PWM write support
  platform/x86: dasharo-acpi: Add EC fan curve support

 drivers/platform/x86/dasharo-acpi.c | 416 +++++++++++++++++++++++++---
 1 file changed, 378 insertions(+), 38 deletions(-)

-- 
2.56.1

