Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651998;
	b=3sK/bWcFVbzcsqARAASIH/4ob8+GHVVyfslAJt28FHuubXe0gXA777LsXtml+1CJ+yUy
	 QeYQ/+2BtSBDjo0uEkXghkE3g2ylJQ9+pM6/SHZTp5EExL57omQy21fJfu6TIV71xe7OY
	 35azLSdQWVQ53N+vgVIzOSaxRmlJqOZ+quva2HDy5kcWoAcwzWjdpAZUU3H/QFT2QxIDo
	 RlRYyn1TnAuG6Sh9c0JI55Ooa2oQ5aLviyk7rysIXCOUc2f4pH3QoHPTYEQKryXZCiCgw
	 4M3e0seKPRCt1QmG4tcjujHryoL73ql1DSO5BjHceBpJinhyOGFt1yvUdkbyrg3xn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651998;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=e/VyijD8Hk3DqWlFeTkYfUvjc9iyftqEAzsgGONiq3Y=;
	b=uLjrgQRpYmROMHzxxl596KkCPJ2ZmmmVR74zfuzOvx2iRU6+U1LKQ85AcvZk2SLqsDwT
	 l1u9dLOmWTw5DCV+CSSCwdUq7uwC3Rybjw9/IY0EacL51/KZ4GPeK51ROOa7OZxalCHbR
	 3TAwtqEZDyFyaCrRfxnAairUbrN2kAJftExwCIChDGSUE5iPzKPPNNeZcT/DC56I8QOBu
	 D10tVczMZRhvx2wf28SmdYOX42YvpZg/bzCkNdTRndOE1sKcTUfKZMZ9jgdCK5LpDz610
	 HQXVVUhwP7LvigBiZ5eeZdiQ8iX8/kV3hP2ISqBxHM3GGFVAqD/qkUurojUlGiWwsaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=W01301eq;
	arc=none smtp.remote-ip=57.103.91.103
Received: from outbound.ci.icloud.com (ci-2001j-snip4-11.eps.apple.com [57.103.91.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DE9606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 17:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DE9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=W01301eq
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPS id 30BF81801302;
	Wed, 30 Dec 2026 17:33:16 +0000 (UTC)
X-ICL-RepId: 01a2c803-6802-7ecf-8dcf-e0650dfd9c15
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798651997; x=1830187997; bh=e/VyijD8Hk3DqWlFeTkYfUvjc9iyftqEAzsgGONiq3Y=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=W01301eqNK7ZEWLQv30Ok1OUbc/ODWgXyoJOky+o1f2fEmy6fgE+lerIBV+rIRBgGi4kYoWAhfGHlIYbp2H6g6IIHc54GNnInvOHh2qfjssUOauYEH6ssqQY2Mr88o2KuinqvwF1jdVOw8MySdeaplk2g8WJoN5R7D1RpQk2uBgKG78ewMY25qNSe6ql4IIEmoHGE7tn0evRqLZ7xtkvM5LJEJDDk0icU+XBzCg8Wc9ZATyIFwxZQbwEVbw825EkEOdNBcL7ModB/7a5lOj6nDHtqSsy5xrYLFqe+G6bXXwKXivH+bAqSO5NdgjWwY/un3fWNNZaXotd/1l1K2kp3Q==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-1 (Postfix) with ESMTPSA id 6105D1800CBF;
	Wed, 30 Dec 2026 17:33:13 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 0/7] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 23:02:54 +0530
Message-ID: <20261230173301.16686-1-me@ciderboi.xyz>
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
X-Proofpoint-ORIG-GUID: GmsmHmKr9S68yjUpe3CSpMbX-hHWiL6s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfXzPRU+rj+ldzf
 26TRfIUMgJqK9Igmn7hNeA0pKAHbBDOpPWWy6TXjAazxZq4MQah+Xx82hdT01Ckmk/eEPzQFaQj
 M4tmZusbMlwSee4uI60BP5d1aCz3xZk=
X-Authority-Info-Out: v=2.4 cv=D4zSufRj c=1 sm=1 tr=0 ts=6b35405c
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=y_sQRuLYfanAyLy2Fkar:22 a=qtakD0AE609U3LOjR8sA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NyBTYWx0ZWRfX/uuG5rJcy26x
 AsV/VAFyx8p0M7x/F6bcey8Bf0ksiddYIBLnSCDFjk7NMiBlD9yeAbNporwukWhvx7dwPqSvmKA
 szUDU5QNCMHDOiyAA6MyfTyGPJu9m9FKF5Wkp0cfImOrkM5IDAOoGhSYqL3DpLcgpLoqUjWNqBT
 CQPIvWvrCMQrNkb94O/733ii6Zuzezx0QQt5rCWxx23BTmgZAMfI5t3PjlbqukGdOUrNI9KZifb
 +R+B5eB5wH0Duu1/JnhAq4b5TrEGutOiVzVseeL1nG5xrafw56F7DbH9sja5oajObKLDVhN6mY7
 HkPdF01bQ477GPiVtLPuv1XvKLycgRp5r1mZh7k2lkJMmOa0zzb+iAFxNo9QJs=
X-Proofpoint-GUID: GmsmHmKr9S68yjUpe3CSpMbX-hHWiL6s
X-JNJ: AAAAAAAB6ozWWLlELNnks2/UpWMN5yOEOsWd4+FNSHmuM+OPUcsh2tWf44WMiw01QLEKBb
 o5X+NwFVSieuH9s65zSYv0cnUCqjXfUmwxl5BMDzpBtoK2IP5GLFHAnty8RE2AfyiD61th
 6fPbdNu6erqoxiJnPpLE3Eo+8TmeOSvrdstJ7QYBdP19GUPLQRrKoWLs5KF99r4erFicAF
 7ZGesZiYZna15yN39ixFf8L+3YNS1Rgvip/dT0ld5iCYYisiQUYmLRzxDuiKnfpP7vdUJ8
 CxoZ6NlM+bmS363oeGoHEniM1U33W7MmD3WykPLGPRbYpgCHYDK6nCPn2FU6vWLYH0UR/X
 BATBHgDwwJAUuvmwp2QGPV3kAX7//W/Q5FVlwmiG1UTASU8uvCtETTaFKH7faSKtzaVyKY
 hA9Hw6elhJQXQPBCaI119M4F+nN0Y5eakTm2OHoU2Mwbd78xYg1LEmx2Rlst0nhJRlHT7i
 Yv6xPqWt5rnLwYQv09Kk5uNn/g1c6k1pPPfAU4TbMTH6k5hrGtqd054kkLIs37M+/1M6Fh
 lDC0J/1MLgqw6jo1zsubvY9FaJcVOht+Q8epidQxNRWbS0x9oVH9PobhpNMsILQ3uziaIa
 evtKyg4XnLNw7MOzckUlPUd8gB8IeUTkmv0sW3p9vbdKtDWWvY8QFw33w7QLgUfecbrjQE
 DH2Blb0l0bKGJmGrcQ8q5kIFBf2CY9KYKlg7tMEr2Lj91Byq6Z4P+dwXZsBH251f3Era6L
 SXzNQjCl9mlZ9kXZJZzFTrjb0bG6oFUDt1tfjnX2mKWHAnvY0KB81suH4yaBKNZPdfsf01
 F/nwEEEY6Lv/r7nGZJBU6sn7ebuP/7NxbAjytCOJ6jdRCWosBduvhCtIe2+zlfQ9M893NY
 lNXeVk9CgheHncR9c7ViOD/pvOTd9Urqo8bRmQDw/QUBiFUhhpp4pLT3sMUpbhjayGSwZO
 3+eL0U6yUpzD1Fjc6uhFEQGKho+EnFtFQyVNqYJrjA8+OrYNlKSD1i9gBVToMuZnwLreiV
 8lxmT+M3BIVfv07EkiHIDCtmCqkE6di3mil9YgP+bkQ7agg8hgdcHBGJKQa0UkRU+ckcwR
 IYxuhscGzyJix+JfH5QExepkM5/5KPOKc32Kq0NbAcXisxTGJKXuj+2Ag7ySNdTetsDhqh
 x54Xbsc/Lbbk6V8OvQlnzTLOQydiSNqZkpF9JZx9ah0gr0J2ZgKhgaDD9saD5luFXqdbrv
 8fAxXi4R2j3aQcLJZFkHRaFggUEfRm9R3fPuWya0CtTIpRcZjkL/OvqGTJpy

v9: Sashiko v8 findings fixed plus a deep error-path/F.30 audit.

- 1/7..4/7: unchanged from v8; 3/7 Fixes tags now cite the five
  original attribute drivers instead of the 0e0619a13da7 refactor.
- 5/7: skip empty PSWD_ENCODINGS strings so sysfs has no empty
  semicolon-separated tokens.
- 6/7: tolerate HP firmware putting an encoding name string ("utf-16")
  in the PSWD_SIZE slot without eloc desync; keeps Setup Password
  populated and parses PSWD_IS_SET.
- 7/7: propagate package parser errors from all five package data
  helpers, clean up failed attribute kobjects/instance data (buffer path
  too), and propagate -ENOMEM from the remaining string callers.

Nitya Naman (7):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Compare eloc in package string guards
  platform/x86: hp-bioscfg: Check element types in multi-element string
    fields
  platform/x86: hp-bioscfg: Fix integer VALUE string leak
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
  platform/x86: hp-bioscfg: Tolerate string in password size element
  platform/x86: hp-bioscfg: Propagate package attribute parsing errors

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 188 ++++++++++++++++--
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  66 +++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  29 ++-
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  48 +++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  84 ++++++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  28 +--
 7 files changed, 341 insertions(+), 106 deletions(-)

-- 
2.56.1

