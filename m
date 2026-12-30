Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648973;
	b=KK8ipzuUMe/IySZzhL3xXV+nel8FANMuaBLJzNq3fWER2tWhS0X2VPG27u+5IujBap61
	 TCqGzQsOmdNE5gIQRRRyrefZZcu1uy7ey183EguyalIgYgD61dY1nRtfaLAMXtXD7KYSv
	 mGzjsqbMNgEQabIL9L/96liOyW4/bW1vN85SXWyeEdRyFxOyHW+aKtbFa5DhtVkzS7pUV
	 HcD/ptSgo8AtI560Bg1Xfpei7FbNpT8YUTLCSXhhqaC1tXGgU3FcEUBfDtI5RXHL2Vzmq
	 DTk9Cd8ptdDYpKNjAE3kRQQnwHJaN5KD/alMSjQE0Oiz7kCqwaLwQqjfcqh6V4CmwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648973;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=GHpCY5XpkxO8bpfzjscK5I1Tud8RVX3SwpFetTs0IG4=;
	b=hWWDAIaVcI9sBSAouP1KPsL+ufIL2IgEIGSj3mDcvz2EihdE/LZT0/jWA2H5KRFO+Ubo
	 sa5Jy1grmD45WHy5mUYD3JmbhdaFGMvyIGkSoSpIXAvMPMRqcgFpPwosKUTH9EhwUqPW1
	 DlcseKBYoPCWlh2qSUajf0lN9kAMIjLE7SJWhvSe5sY6KYXK0kGTtPPzoZ3vL5v14U/Cf
	 jRgDSR0BwAsUr0yxNfkbfP07LbFVgh9KPi/hgO9EoknW59vUr5Akk9aT0u4EiNJXZhGP2
	 BSSp9/nJzIj+mH2zrSa6kzavR3+GXc+Rp01zk4jmJ5b0wy0BidQgER3Ep/bi76d8jMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=gsm8Z75a;
	arc=none smtp.remote-ip=57.103.89.231
Received: from outbound.ci.icloud.com (ci-2005j-snip4-11.eps.apple.com [57.103.89.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED11606A31F
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 16:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=gsm8Z75a
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPS id 5AB511800443;
	Wed, 30 Dec 2026 16:42:51 +0000 (UTC)
X-ICL-RepId: 01a2c7d5-4024-7327-95b4-187ebd3a6887
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798648972; x=1830184972; bh=GHpCY5XpkxO8bpfzjscK5I1Tud8RVX3SwpFetTs0IG4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=gsm8Z75adkLnodAX0G9t8XBWq48iS+LAm/A69i7F4c5mEEcy/p8mOI5A7MQ5SXc6lzyPC+fS+jjydIEXxma9d5rzUdWkrpiOSiUCnVNl2Vt7Bz6L8OU+NvIea68+WOzJlYXVUEzlNykuQRKYsUbCJhJRXZFAYeOyxDl/pRoryyl/ps9MqJ8TXFGAjNDgRzYXUq7eDo47AI/+cqkADUEi/fPIp97FhZnA44PrycjRec1nHKVg6WH64sP+gmB2solflwhNEBjsUUJaV2+ekA4K1oEZDJMpNZINjPdwqjPBEhdQ5Ga+HUzdKJt2GWmlcEhhRL6gxsioyKEvC7AM8ZWqRQ==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-10-percent-2 (Postfix) with ESMTPSA id 8FC07180015E;
	Wed, 30 Dec 2026 16:42:48 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/5] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 22:12:31 +0530
Message-ID: <20261230164236.4832-1-me@ciderboi.xyz>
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
X-Proofpoint-GUID: ZcG_hpRl6buG9cae70DlCVfM62UQJ6Lw
X-Proofpoint-ORIG-GUID: ZcG_hpRl6buG9cae70DlCVfM62UQJ6Lw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX3M7wbg5560cn
 cljRhyWGfg5yz6mC2ohsdKQ9VGcqx20S/a8QRJcwDih1ZQRGM51fnZyQJqv/psXKl7CzCPOd6fV
 IbStW8jrkTN7OurstzTH5vZAqDcoVzU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NCBTYWx0ZWRfX2abLvIs1Tfj3
 XOzK7DFk76R8DWKSUMN2i/xTHJFM920ZeI2XBftMxSCXjoh+gfIrAm48PamCkoYREzfdfeKbCyQ
 y4xN1GrdvolXA5lZm1Pkike99kSgCOKHSU8z2L4EgLy6nRd+kLLl+F/5d89m+TOYzBJP6GAfSKB
 hoEzDa0uOqZUL1Y4g2ddamB0UWUonaJHruuLv3UDcxc3q8OFbhEfA2aF7+f7LKZZXDO+c5Y5dTF
 OgmwGgypJ3gdwTDf2pRdEw4wnKEotoMOoBoBcU85gY2/qxcoFW7M15l/pitkElh8S9mNo3UlXxp
 UGd7yFJj/ZXECMdHeqh4bAA0HzFQRbuTOBlr0NkpXD28Xvms3BJ6rmHceVBeQ0=
X-Authority-Info-Out: v=2.4 cv=U4UHnuru c=1 sm=1 tr=0 ts=6b35348b
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=oWYcVIGqaGDoh1jIfkx-:22 a=8N_obB7BCdlyIKhzMTsA:9
X-JNJ: AAAAAAABydcM9gaRpH30SmGPzyFw5dIlU5jmrXl0TgzQoGDw7/NOS4IA0NAdHCP/QfGRJN
 PedUbGpn4IxJeX0Hv+7w8dhZm4CjRl+PVWneqpMOaMR3cvL1w9bZSDY1Pw+He0kAaat1uP
 hDpbwVLuCp+rW4/AKLMYE3NyidWA9UzwKADJxnjp/sHEYJyVw+m4WBaz75T51pOSwbRD4k
 NCpB9pH3dwv1RKJdhCkbH8Rena6cQDs4D2mpvWq707D2byvXGA3y4EKqu4jNoSTbgYhlXt
 jR878WDUF31sWpttdaj0KzIe9hV4Ms5bJ1uj729/UTycPJUwShyhn2HAeHMamO9KshgWQG
 YPtWyJFSEwY/INRWmLfyW8RjDPcfraXRuRfQCyOdLja0yP4TckqAUWojKrJIDrwKvHek2E
 FMhcIYJw4r9izk4U3IbOtw9o/+r2qF5KKNLoXxNXsGWpbwQ3fa9Bktg+CZC4HFI/LDk9Mu
 b4pjdvBk7qmEdjabrBUoHcDoWdcgNEbnxqdHiHHzUqHDBNsZN2Cf7JqdSLbOpOVhbMJkuG
 Q6g6Z6FKs55iQTgaBW3ZsIk37AgzVP3sfVG0atBIMd5jbO0Ol0adUE3TwHCTJccuxokhoN
 eCW7CxEtTmcYSyKCoX8HJdQkcQu9nIqqDkuHzRWxx7JCWD2XjtfmZtAfzzUTKuK8O5HJKl
 2OzHHEKdhR/B9s0Rn2l9VYnwmZSCNcMvURnIxFW8xuOxqbFhSNgYOA2brUPfGIYKM1gPY8
 vlGyydUj+25jVy5j+mpy2Xm99M/buUs+CaJsD2B453muk9Smqu9auAUAlzKwr/hIb+BWu/
 ClXjBwMB2z+XA4y16pny9qiJknCKJ5Ctf+BfqxSmuCK4+tI0UZPVxiNCxHFEOQA7xB0VdU
 cpYINpRCfRpUKZdBGZ8l4zctSXr93HPtDsOuz/LRmzaDrsHH4nUis5ednbcGQotYSq1t7/
 uck/wm9hzs8Cy9kqn4gLyIe2EZgGXh6BkD61wy4jcVDMiAyHL8ei6ud601C5WPZ1s9US7i
 qcp0PXoe9nCGnmivNvwDTSl25hfsgJ2Jxp3XHSarmC7ABkKIlieI/xoNZ2z3MgJDZv4UBz
 E1YK6qWKHUnDfjvCuYViA3x23imCnQ5rZSyvN25RSdeBUIkTPABOFzWtgEKAeYYXb0pZFg
 HgFXv0dcTmjrgd1Sl3a1M+oSigu7YqUMlqbrUsBn5jbHdR7hBIszZh14Q1wNXQz7GpD9Jm
 kH7BZUP2d61DeDjZU/N8kxtMWaDhZIH5JBg=

v7: split patch 2 as requested by Muhammad Bilal; patch 1 is unchanged
from v6 with the Reviewed-by kept.

- 2/5 compares eloc in the integer/string/ordered-list/password string
  guards.
- 3/5 checks ACPI_TYPE_STRING in the multi-element string loops.
- 4/5 fixes the integer VALUE string leak on kstrtoint() failure.
- 5/5 adds the validated plain-ACPI-string wrapper and converts all
  package string fields; an empty ordered-list elements string goes to
  exit_list as it did before.

Nitya Naman (5):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Compare eloc in package string guards
  platform/x86: hp-bioscfg: Check element types in multi-element string
    fields
  platform/x86: hp-bioscfg: Fix integer VALUE string leak
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 125 +++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |   4 +-
 .../x86/hp/hp-bioscfg/enum-attributes.c       |  47 ++++---
 .../x86/hp/hp-bioscfg/int-attributes.c        |  16 +--
 .../x86/hp/hp-bioscfg/order-list-attributes.c |  26 ++--
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  31 +++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  15 +--
 7 files changed, 184 insertions(+), 80 deletions(-)

-- 
2.56.1

