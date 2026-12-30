Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642771;
	b=aN5qEkbpEbud0kzaEHSPDrH/jEMdOE9qGQqp6G8bi4lz6BsA6bvqNLZ3BSzkQopzHaQG
	 BdHvl2d7fNgDc1NnATCaISgCsdHFzKSTBXU4oP439xvluW0Y0rhyyHtyvjItBBzx8t4FE
	 3EJ1M9fm8PywB6EaUGjgZSUKgJ+DxULHtTx733wfWXhPGjIGHI+jM7z8KsGVuCu9v7Np/
	 Zj146fT8cHG6eS9bsbpWMbPrqJfS+nDAfztRASsnyJRu2YqaTude2BGVqIY1zs7Ei/MAR
	 nJsL16fPrT7aCH4UFUvGZkEkS82BsEblF+LRvYSWGuZpiCsm1m0H+jSkOIzsDLxdyrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642771;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-JNJ;
	bh=oIvH1uJLiCjcdp5e/YAKQt2P6L8HgeUjmbwLEeG6wCE=;
	b=rfzUrHfp8A2ROUy1HJC+HUL5vHGXZcZf13qUGJjVM858CjbSsQ1HDkKt9t4Q/tsKe4qx
	 JNi75NU1WW126qjAVCIf4b7r200Yam+RspWDdwa/iA3+NRKc3cSfK+iEAEg73LRvfxNta
	 Q2RON6qA5ddHZDksMmQpsKubRKBU1KJ1rTng4oTadWg1h0P05cL02/aZ67DLry2NIQVwD
	 2Y/EUtqS35CXy0Dijrxkm5myJwK9er9U4Tr3jInVpS1fR2ZS7zGocXPt/lM7s70nA//O6
	 vDlp7FKZlhWbNODqzyzohZPKJEICFvS80kKW6RReNsH1j3eNKxYfjjdR8cCqUwlI3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CY8OgcPA;
	arc=none smtp.remote-ip=57.103.91.211
Received: from outbound.ci.icloud.com (ci-2003h-snip4-11.eps.apple.com [57.103.91.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0EE606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 14:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0EE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=CY8OgcPA
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-6 (Postfix) with ESMTPS id B5C671800390;
	Wed, 30 Dec 2026 14:59:28 +0000 (UTC)
X-ICL-RepId: 01a2c776-9b03-724f-807c-01e4636364ff
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798642770; x=1830178770; bh=oIvH1uJLiCjcdp5e/YAKQt2P6L8HgeUjmbwLEeG6wCE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=CY8OgcPAOypFWCcBozYa6AmPkPKDBbUeEpt0mKc5WLsC97zlmASu9Or7Ii1l/3RGeQMaxbLXwXmpXZD3TcPB0QmvqZNrbtKYaRyuJ/xRpdVn6tfk50aPIs7ap7TgJw0YnXAN+jVusxWmqX8eLY+cxkBZDcO6uYr/ribRQKrMqzYfjRcpY6cAZbP2gUwUbAMnmdcNTNsiyI9+JX3bDNKaBAu4VotJQwh86FW+xE3j25Wy+e62Fk+3HFLfu1vgKIPsdJUJwaGOqwOV6graxL+L2M2ICU1Gb54Sl+suCRnXgcZRHZjC64jQgdI3biEhOLkzxcVOozJWWC9eaH8Ghi222g==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-6 (Postfix) with ESMTPSA id 8DFD9180019F;
	Wed, 30 Dec 2026 14:59:25 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 20:29:10 +0530
Message-ID: <20261230145912.4969-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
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
X-Authority-Info-Out: v=2.4 cv=Vf9ir1p9 c=1 sm=1 tr=0 ts=6b351c51
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=_Rz6fQ0WGzhFMRq6gyht:22 a=evtCtq-qffWXvkCcWlMA:9
X-Proofpoint-ORIG-GUID: 5okI99pSRSfkdRbdtrcnNJuMto8ZVQBL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA1NyBTYWx0ZWRfXyNEni3AR4WqF
 lrftuor5E6p//JUOlNi0CxACEH1almTQm2EXKSVzjeQxe4haYzT9uBvw3QrwAorU6GJp0S17sn1
 BJM4BMugANHBnZEm9XswVEKVWsSxSCg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA1NyBTYWx0ZWRfX+7oilprBSSA8
 QJ3SxMAarWu058S9C6U3pnGK1hMxG49w2tFEcBYp6lvbJBxFiqdmtpoeraWbuOtN8gQcFe4M83t
 CbrmG28X6TX1jq2Jf+H5xJftDv/fI3RYiQ/B2BWXnmeqxuNMZgrqVrIDXu2i+cBdt735BHAtFll
 5eikzblGGm/9nJPqRfmw8PMuLea7CaDdSZLjzxrGnEFAxf1Vfig8nhIbKuakeOIkYAPmjuIAlk1
 A7xsvP8wlvtghtG1hBPYjduEAcfXiH41pIAw0nr7A0LauC83q/SdSIf+3+yjOPxPJ+1Au6Nv1Ck
 tvc4hCC0gVSu1DeUPftgbnNUdqBI4L2ch9v7TR6afOT50HTEMuKUURMLbukMKQ=
X-Proofpoint-GUID: 5okI99pSRSfkdRbdtrcnNJuMto8ZVQBL
X-JNJ: AAAAAAABa1BFCU3m+gasXXcR3bBNbpphN3pighJ9VyL7UxD3e3S3aV1Ozcq8slLA79eZLb
 1hy+v8ZYwlZHskkUivg9Kx/feugteYtM5s5iBziAOOJ1hVqlYOJiDI1OghQjGZnnZ1bndD
 K3g/9SrY3IGUmACJkWabl/57ToXukQM2U6YfPXKVZvywyysUIey8TKtFS7ijUxr5e1P3t0
 zbPTHo2ji4z/OQwRqJg47iLbNux8dcOCB6cW9bLMxpcQtG28RX5eW/DWf3ciHx/zJvKwPF
 NcKbLPoxKniNy8waDMRn4yMQJKYYOgCCBNb3Z0WVJZ81VnSI1Xfm8wJPmwlHG2EsaXaKGr
 Tfyj4vIWHJav6D9M1Xqt/crw1bYqTE5GC4Vaikh5g8H0rxr44K2MVcAA4ysWIR+VVxyotV
 nlsYl/i5UDoY6+3xPqM0syKEp3wdStjgUfys4O+rol8BbOS7Il3C1xDFXBj7Zm/siAE56o
 Sf1yzZk1ipfbgYv4nd2HeWF2YlQXNXJQKdcqw8IU4jL8rDP/vdTngpoT7zVBdd7e+lLmJd
 2ca7w91G5wmY5N1AeXKf1iC01mbNt3TshF5TzBe0rrpIe/Wq0+ritg/OcoTjqXC8+yfdVK
 +VGXxboLnluWPDJwGAHSjItAwJjtIrK2y8rkED6Xb98fAVYNfgiaBMMMeRdaOBqZTIFuel
 gH8qg5Ds9xly4MxEBPa4Hp0ofKNzwyw/Ha/QNJHqm6BaX1/I4M/vclhHsDN3ltH2hXe07+
 90zORzjVBBUa3yyo4t4sESWsnPgaZhB45/2ut43hbEliQHy7fcQivKuIkVeLI1CpHcLha6
 2mdxXOqpQTx0Kllfj3LNU2pLH28dTPhkj9ikEhmkWTVgM15P+WAQ5NalnUqNDjFTMYXQPW
 un3TTFIFXu51eQLNqsAh6XIk/TQPV+YJB+3PV5lEzy0sM0NFg3o/myHY+vkOWlbxVMtndg
 8NTiVN7Gr5xsOUqVpbgkCuWP4qYNkcdnmyCFGF/mDOfd7F/MLfjWssq8+vW1L2du5grwuM
 rrbJuC6DYpgUGVKVzkx9gB2VD6cf0enoD88IMw8krjN4oCwtNQ0XnybTIYu7VnrKNA8IAJ
 tu9MeR5om4vBi02NVmu48s47vA8yC18DTWJbEx4lfBESl4IC4iXpFjJ7LMW91YXz+umvjL
 cOiAvUdo3wDly7jWsn3QXt2yMCqtUKFPw4NSokq1e25JlGJOoxtdEoPi/d+/2V6J7duJMI
 6cH3CLbgAiPSMrDVP20OIsZesSz9Iag=

Sashiko v4 findings addressed.

Password parser: dropped the mismatched-type skip because it could
desync eloc; the original pr_err()-and-return -EIO behavior is restored
and patch 1 is enumeration-only.

hp_is_hexstr() now requires one consistent separator (spaces or commas)
and no trailing separator. hp_convert_acpi_string() escapes plain
strings for backslash/control characters with string_escape_mem(), same
as the buffer and hex-token paths. The common parser's @str_value
kernel-doc is fixed and the parameter is now const char *.

The multi-element string loops check ACPI_TYPE_STRING before reading
string fields, and the int/string string guards compare eloc like the
other three parsers. Patch 2 has the applicable Fixes trailers.

Runtime tested on HP OmniBook X Flip 14-fm0 (8D9F, BIOS F.30): same 55
attribute directories and values as before; enumeration possible_values
no longer show trailing empty slots.

Nitya Naman (2):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 125 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  47 ++++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  16 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  24 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  31 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  15 +--
 7 files changed, 182 insertions(+), 80 deletions(-)

-- 
2.56.1

