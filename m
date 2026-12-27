Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408037;
	b=wlcUqnq+hfRuQZYfRyvgchx3sAaKe6MWYhGk7tVfsdxFNEbjXK5/8NFXtmEgyt8Ztg+2
	 iVvxeKa9Hlcwf6lvNTGYAbWeb4lThibu/ewMN4QpLI32SR2+yLckQlpf5HlY6GuR86ghs
	 wFrkPSdmSTJfxQOZe7nf6NTHMatyEdXCZAS1RFb6b8CEUiaQLcSau2L7kbMyp38n2YYwz
	 NGtkGXO58ZLCOgG8i6Bmw2HProtZwfjFfT4dUjspgcF3/tgWL39i1mf45fbi/DLxAFzYo
	 W8FU4k9VEwwepBYXGeHlyYkWWBh8u9yog7pCktRDew1QSRcCFuCQWgyOuptTfytXo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408037;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=vKbf+pxCyACkidPwRRAORYjwsAlGZPTpqO+97ci8RqI=;
	b=2ouJFI0p7i7GUbW3WzqM+4Q4rmSszCIxsY8Qncmt3m3XxoMrjZZZ0lU3EtLM9BNjVCrm
	 TX2vHwWh27pI5xgO0aZynaqhXDTbeDk/w7/2vwf3Ha+bmg+oDe7d7nIcXtj634QitS81X
	 E/EPr2cXXk6ShIqdRhgz/ZlQy8oHqk/pnQkXAIhsc3DITuiNg6OzQ+aQrfrWEyXmkfyUl
	 8l0i64vaUIb6691egtFQ/CTJsheOjee5hoit4zwKMAjaC80Eq5fFzuj0mdtTYT4rocTzc
	 DUH/D7Sn46/79YAe805uRpUIc8X5h5OyQE/XXh51zQr6zEMHf16j8VHvEj43hG5gZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ljones.dev;
	spf=pass smtp.mailfrom=ljones.dev;
	dkim=pass header.d=ljones.dev header.i=@ljones.dev header.a=rsa-sha256 header.s=sig1 header.b=zPRcpz84;
	arc=none smtp.remote-ip=57.103.89.191
Received: from outbound.ci.icloud.com (ci-2005f-snip4-11.eps.apple.com [57.103.89.191])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88744606A32A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 21:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88744606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ljones.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ljones.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ljones.dev header.i=@ljones.dev header.a=rsa-sha256 header.s=sig1 header.b=zPRcpz84
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-3 (Postfix) with ESMTPS id 909051800166;
	Sun, 27 Dec 2026 21:47:13 +0000 (UTC)
X-ICL-RepId: 01a2b978-d4cd-79a2-bafd-b2d0f58995e7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ljones.dev; s=sig1; t=1798408035; x=1829944035; bh=vKbf+pxCyACkidPwRRAORYjwsAlGZPTpqO+97ci8RqI=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=zPRcpz84KB1IC+Usgr2SbUIVqnKGjS3K8KEMmFbuAwZV0eWnV8GaxKDb87Vsi+eXzyKD+teWQBR50Qlfw95cC4PcmQFUPgSXfTC4GOdWPB9Si85LWHWMpFxtCQLJ+XI3KdN4/7ShP3qRBRDwhi4eM2aFwneLuhtIBe938Ik+CBqzfgPJCST752h/AeOOh01eTw4mOcYMN7TpsDL91oRUSCm8rp59ohXgnzFyTGnZLon3hSUGhpIUelrPpo2uOqgWDcJAzpbcu5g/ohjmb5vtw+SdglpXT+dDhtRF97r8q4FzqogaJImqMdJUhRgVajF52+3S62DEzvwfbTp13P3pnQ==
mail-alias-created-date: 1566896761000
Received: from localhost.localdomain (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-3 (Postfix) with ESMTPSA id A07DC18000E0;
	Sun, 27 Dec 2026 21:47:10 +0000 (UTC)
From: luke@ljones.dev
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: corentin.chary@gmail.com,
	denis.benato@linux.dev,
	yaseen@ghoul.dev,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Luke D. Jones" <luke@ljones.dev>
Subject: [PATCH] MAINTAINERS: Remove myself from ASUS notebook drivers
Date: Mon, 28 Dec 2026 10:46:56 +1300
Message-ID: <20261227214655.72641-2-luke@ljones.dev>
X-Mailer: git-send-email 2.54.0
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
X-Proofpoint-ORIG-GUID: 6KQxD_LHkyQeh_oZFDYZIYcWDoRCPJDb
X-Proofpoint-GUID: 6KQxD_LHkyQeh_oZFDYZIYcWDoRCPJDb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NiBTYWx0ZWRfX1LaxMLeXlEjA
 KEGFrm9BaiygNxcIIe1y/kFhnpw/E2vJ2L/3IwS/yJM9G4wd/zD43p5OgYbXD6vfu29L3jrn0xa
 uAPjQ0XrVzYZKF+SjAlEkC4Kc1GWc3A=
X-Authority-Info-Out: v=2.4 cv=WdqZ+EhX c=1 sm=1 tr=0 ts=6b318762
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=EmTZQha9bAnfYDchpHGQ:22 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=GR4XkFwWI2QjcPidWfcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NiBTYWx0ZWRfX62HPAZD2wE8A
 o9VKBdXge8VOhpnU7XGicd3bKocpiGJxkGVVmHlqhldla2fBHRwF6N51WIPEdjaxnYVN1G2/mr6
 QlA/G2lMNrwZfTdHDuVtaMisol2PCTP3YxPBqqnM6LW+P03lBuQu3DFqPcaqRItgbWYE1BGVcEH
 a0Z0XmFKlftXxRDzwomf+xom5Ye4J69DX1qnjMJb4Zjj+1JE78guVUJwbNRAMA8eV+7zkU0pmIg
 sP/UOLz9DFiSxSv7VQ+r7SmvyS4NiUALkjXamL9GPeQ7vdL6Cph6jCvzhdiB/n+vWbVFa28IaFV
 vp7ieM1DyPk3/olrCD6l5TjnJxQ71OsT1sKj2YGlscUqkjAEV2OdPibkIrxbVA=
X-JNJ: AAAAAAAByOFaBGDGahp6kvhRjWQwbfOWbQNMQR9Jvg2xDEqOOoG7VFNax/gkUQ1AOGfok1
 mJdR9i7uJkEClX2v3qM2l0EL/dz4mbuaema4Eca6PVL0LTeMF0fxeNrwDOfED6RqWWc5oO
 /dosZ+xHy6gERDmBrytAX0A0aoGDuF4fhn27x/pAAHoR1WhcT2w8MLLBfnI+sRvSGfg+Gp
 9Fzpeq20X1nukt1NmSvd0wRitUXVeguHWI5mccvLgDbICD6fQG4CQaWa9FaGPyDEtHUTmW
 1Vbf1CbVvEIwJFDY6HAdD7rrW3QGqcS7bwROK/Tuk0fhRyx91HtRTPxpXC5LM0pk7fLtaf
 SGwuZ/oH25K74Nc6hOlSem1bQBIK7F4u2wf/ncM4ueOA840de8WNYEtFrXaXJoHUpOc5lE
 Lfzo5ySd0REHAZYwOoiRI8ZAQlApkhmtPBMOdcCi1U+qb+KzsKGq4m2oKQvRQO8YT3BTSH
 Qblh6qjzg7rT5FEMGgkrwmWQR2XlD+4HCNm3k0DxI8IFAGFeYAAmp2cacYR0D/D8TIzlVw
 H1N74DlrvlQ31e7y47IRCgNiQijAnx8/2gipCrs278Tq8ZrofYFa60hE3p5wIkZv//muvy
 YBRmWqy0XNF2vAmjTIpoY8OH3FEUtsK+Ubq/CaRx2xazvExFCS31YHDFW7AH6N1F/BK9Tf
 G6KkzOzGczzzPwbTz1geIaQNIFqRKQJXTCfnAh/VUrPxUPLxyc2r+vSCYEC5pe26JGXzMR
 HSyZCKSsHxfnYpn/OWiK+AAtSId9QBpMpjdKtf0FD4YwouWIZGTVK5rSLApwllphVCOh3x
 SCUxgb7iHOADHQsj3aXi2IIqoSr+9w1A2sNC3L8vXpDatpio+2mZpz+FS5cU55XyLEtjBf
 zQ3s6+lYr5ktfd6sVOttVR+BFF0IeVB1ZAgpkAA70ZvSVIosFm+7f5v6dS/XBKwTQ+LrP0
 JSgM4KZ6oXzkf7QqDdFmb5i3Dm+aPk9GvgHkjSsBPJq6lsihfdzcbSUXg6UxMQ40Kkat/B
 MT5OVTBmWrJRZ/tU1szVY0ttcsfeBcBOFVQC3iM6y0QKJbMBotYMJhTv+krKG+GMCrd90F
 ckaCIo2nCiL+4YGVGmJIn3TmM7M4C2fLKA5BldfzPG/BdXa7DOsY9b6owB8STrVRt7nQmA
 aoPr+sYkwh2Zom/Ak4glKPwYFXb/Ug8OWEQTjmUaWmUP+LgmPyX5qatV3MyG+W2UMpxyX7
 vHV1KAQH+S29gGTu4PtRrn5N6WGAqWg=

From: "Luke D. Jones" <luke@ljones.dev>

I have not worked on these drivers for a long time and have handed
the role over. Remove my entry.

Signed-off-by: Luke D. Jones <luke@ljones.dev>
---
 MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..0153f367af3f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4261,7 +4261,6 @@ F:	drivers/hwmon/asus-ec-sensors.c
 
 ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
 M:	Corentin Chary <corentin.chary@gmail.com>
-M:	Luke D. Jones <luke@ljones.dev>
 M:	Denis Benato <denis.benato@linux.dev>
 M:	Ahmed Yaseen <yaseen@ghoul.dev>
 L:	platform-driver-x86@vger.kernel.org
-- 
2.54.0 (Apple Git-157)

