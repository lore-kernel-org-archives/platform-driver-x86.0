Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652017;
	b=Y6jSJa6z7/vjLi0lb/A1uBUd05IjGY0g644itayzMHQioMg6R1CFdL/i3gbsLhIhpI/B
	 mpdlKd48ZjTwpi+nj4Et6rxd4eciMcaKMT0q3+qiwAJfsbs7lGvuBzA10+R6cFovtcp/D
	 lTiGWPioA+Q5hj68QUePoihudcfso5mh8stU5FEGcGPgkBIzMTxOAXX/gG5y5AR40pfE7
	 LpaLh+jwm8J6rMBFrlYUdtkhxUkWTdYZ2J5QDf+xZum4F9dYt4WFV1FvxhhfClCPvXTC2
	 qCcNl87GMyHyC0XtWaLf/dtnStYgev1NnL58/n6fNMk8RiKi8r6K1LGIlG0CqsRNOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652017;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=duTtIRJ0rzrKBWP401J+OmVvG0Z8cbkPR/aqtpxZDrw=;
	b=bg0/sllxXgBVeyLkaT4csjfmhVwIntz3n3WYn8TuSw/5CQ0rY6pT2g5KHWL7k16rRhF0
	 oGg3ltfbT9ouD1NevSVDdZ1uGYy2Re2fGOj9t9i/CGGpVIf6Mi52oOpYTGOGLoA0lCVfk
	 wEHBrCy0e4cSd+/+W0KwIkiyW+FAQwKveLfYNvM8S0Ud5sUz9IrtKlklTqUBdl6z92u+K
	 Y9jVCvlNihHRfVj5uTvpHLS/jPXGX/Om9q5SPJp0CaVxjaj040tFfHk7nusQBFQtOhAzm
	 4KqiTg7lWKKiaj/mZtaql/IBf4jKsH2syglg7yRvKGDGp1HNPTmzbj0zfrWI3RPC0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=LNqp1xUH;
	arc=none smtp.remote-ip=57.103.91.33
Received: from outbound.ci.icloud.com (ci-2001c-snip4-11.eps.apple.com [57.103.91.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296FA606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296FA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=LNqp1xUH
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 600BF1802EB7;
	Wed, 30 Dec 2026 17:33:34 +0000 (UTC)
X-ICL-RepId: 01a2c803-aed8-748b-8310-72887eba7712
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798652016; x=1830188016; bh=duTtIRJ0rzrKBWP401J+OmVvG0Z8cbkPR/aqtpxZDrw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=LNqp1xUHwGsgfjJ2jSYAT/KKcVq0xAiY07IBDj3kz8bahDNKlSVEHjKCLkUxRiDW5VnUTiHJv7uKqEni2ZKe8wCfz3HjI4v9gp/nIotl+noweh8YZUiF3XzRabUdZxGWZxzgiJe/y3o2q1JoI9BmaveWQdcmfJH7RindUmumIYqUgwiQy5+pwVKO4iphGXqJt+TY++oTBo2lxBDXdyfODLBxz1NpVdbWBoqIV4m1mJybZrT5ZWaCYxEf6+EPrzk64in/+AX2n0+mBg0hiA+relo4Uu5C7HHDNuU3gM1LIhlXAUXTFJu2f3ZdLi+iCTG9eUBojJ59S8+O+D/zLN6hog==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 70832180480B;
	Wed, 30 Dec 2026 17:33:31 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 6/7] platform/x86: hp-bioscfg: Tolerate string in password size element
Date: Wed, 30 Dec 2026 23:03:00 +0530
Message-ID: <20261230173301.16686-7-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230173301.16686-1-me@ciderboi.xyz>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230173301.16686-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: 6cXzEMqi7KQJy051V1vd0Ha9ukQzrfxY
X-Authority-Info-Out: v=2.4 cv=b84ncdGx c=1 sm=1 tr=0 ts=6b35406e
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=bDOeu6LTRK7_zQhwhcr3:22 a=SUtkaYZUAAAA:8 a=e2cWQCBDemvhXeZJJRQA:9
 a=h1_--Z1uHpqHRtDfDhuu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX6yfQ8uEeRLGR
 tO1pXIns3tafVrVgNph8XGS1kj8QgYV00Hs5+PbUv5FWZDmEcXaikhFNKEBy/YvDlXwU1W6THpD
 ahkZfei2vJjkOaKUqJNjAGvoJbs+nK0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX9Cg37KP6/8IC
 6TDNcZ3QGgFte4mHwSJOfDLWvmHsVEaXY6F/UBRj2ASUZ5mVJrXY8Eum3g9Lg3qJNI4BslUIKL7
 gYgyOydChyH12fP+ESoNcJaNZ3igJ7aPqDUco0UoHke52J++E+SRtr3ST9xfMjEIGWjexjF46xh
 5hx0mmUVfFqMT1Ud0SN6hVKwi8923w0GJrBBatL7M47qFPdGoJfefDAbY949hGi7VXw4/RelJJn
 sdSb3cEAydr0KCQEMBNVrwF1lGQRdt56bqbdJz5pVccKs/yRSG0TFuOd+9Se6D3Fhz5MP8GXkSR
 NLS1g1+sWXlRmMqQWjUaONif3x/5WE4Evn4IvKbnN7V4TGZvOREN1jqJUhshYY=
X-Proofpoint-ORIG-GUID: 6cXzEMqi7KQJy051V1vd0Ha9ukQzrfxY
X-JNJ: AAAAAAABapn995jnU5AGd74D/prlRcQ2B08l6eBDvg6SP1Dm7em6cxn22CQ1G7DQrHuAwr
 l3wB/Spx2Xjrk+qivzLN+F2eqt87USlcvMLd823ihGXmTthvjxavIbpqkSR8eleugxkV6L
 wQ+EF3hMwKCEZZ2xonyRf7yrLTi/fxbVYF74iqxFwSsgZ+S/DUB54iRViX363i2J3b1cGg
 0TtgZC94s5ABkUVWACmcTZaNk8R8vnmcB3bFVRd5ZPp/c/zz4ey+caR9MnncCaFYl8YMx2
 kZK7ekbHM2ci7Q3DCxSGowGa1le1we0ToaxUwLijoWJn1X1MARwonxQ641Fn4uDe9pF1Q5
 Yy/6E0VgorVi+bHJuk3uTktXFcQtzxQJYU1PkFYYO0ajoTEf7Obh6//nP5Ah222czP4UpA
 GoYBUPurdpXl2GWqOhIb1DCdmuN/YrUVOlgxI2pHv6ut+ztR0dVDYI1/c8dcPGAY+TB4lN
 3126VuiVxY/EsJJxzBAQHr06qCyDfIVlTQTC8k24pSfle7cPF30J4OguD88VZsA5vrGeQN
 EkSE89NDVGQ4Laz34X+4l5IwatEkOnnTz5okClSDPk4f6pvViDQ8oGXg02bufc6bRaaKzR
 iWdokSd9XRfhuI3AQTVeLmNhJA+MU0naPlxLOtNidfiLO4lGv2VTtwSGSZ4LOFV5KOCGTa
 EDgP5yc1PsAct3cEw3p2kACcWxNCQEl22/XrfcyrhTyOW3omqobin0Wn2j5XsNQgj512YW
 nSqYFH9KW0m/dXoh6R15gxv5FTQVma31mZVw6hZWl4ZV6M7J49K/+tPNFnmTwOR1U3+M0/
 AMaHjLcK9m2sT1+cm9lCLa654hLnZQ==

HP firmware can put an encoding name string such as "utf-16" in the
PSWD_SIZE slot where the password parser expects an integer. The F.30
OmniBook X Flip 14-fm0 WQBF package uses that layout, still provides an
empty PSWD_ENCODINGS string after it, and keeps PSWD_IS_SET at the
following element.

Treat a string in PSWD_SIZE as an empty encoding list instead of
aborting password parsing. Leave encodings_size zero and advance eloc
past PSWD_ENCODINGS only when the next package element is not a string,
so a firmware that omits encodings for the zero size still reads
PSWD_IS_SET while firmware that includes an empty encodings string
consumes it normally. This keeps the Setup Password attribute populated
and parses is_enabled from PSWD_IS_SET.

Fixes: 8646a3b5ee3a ("platform/x86: hp-bioscfg: passwdobj-attributes")
Signed-off-by: Nitya Naman <me@ciderboi.xyz>
---
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
index 9520fcb..89c7ac3 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/passwdobj-attributes.c
@@ -263,8 +263,28 @@ static int hp_populate_password_elements_from_package(union acpi_object *passwor
 			continue;
 		}
 
-		/* Check that both expected and read object type match */
+		/*
+		 * Check that both expected and read object type match. HP
+		 * firmware may put an encoding name string (for example
+		 * "utf-16") in the PSWD_SIZE slot. Treat that as an empty
+		 * encoding list and keep PSWD_IS_SET aligned: the following
+		 * PSWD_ENCODINGS element is only skipped when firmware
+		 * omitted it for the zero encoding count.
+		 */
 		if (expected_password_types[eloc] != password_obj[elem].type) {
+			if (eloc == PSWD_SIZE &&
+			    password_obj[elem].type == ACPI_TYPE_STRING) {
+				pr_warn("Unexpected string in PSWD_SIZE at elem %d, using zero encodings\n",
+					elem);
+				kfree(str_value);
+				str_value = NULL;
+				password_data->encodings_size = 0;
+				if (elem + 1 < password_obj_count &&
+				    password_obj[elem + 1].type != ACPI_TYPE_STRING)
+					eloc++;
+				continue;
+			}
+
 			pr_err("Error expected type %d for elem %d, but got type %d instead\n",
 			       expected_password_types[eloc], elem, password_obj[elem].type);
 			kfree(str_value);
-- 
2.56.1

