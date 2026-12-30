Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634845;
	b=ii2asdSqxl9Qwa4NeZ2W2jOVyIMyhMcpfiAgMELlM9ia/COwUgnVpKUtvXciXBEoQ56O
	 9ljzScjRi4KNMWqdr4QRjidVQP3/ql/OA9cA+XRxKhwfcBpqXMjpC/mMMJ41Srz5UI4Yi
	 AhoPLkq3mnqzhKTGdV0kNfK3wXSKDaZiHlPywR+6HXBX7SkPUVXLze95K99QAl+F564fg
	 22WYKckiNzYVvGUfPK1kU24ti34VPLaHCYxNjckPf1Z54VIu+ni2QsTP6eYGczHrQ58rF
	 61KQuHXzV1nV+RmNPJDFuej1iqRFDClM/U2JLThW8i0gHfrjgOZkVsMTR3z9gcLzfWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634845;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=88yIsopa64oMZpKpAS9No1EVE3ZEk0dQy6fozzwQaG0=;
	b=Leu9guVJdfY+qrxYx9a6w74hAvSOXa7V6qTjDjcuhGtJqu1DGqlAFVMVUVKhsmLdao0I
	 TkM+O8OwQeF58WMxTHKAzWq+14ImLOzZpR/rbYOyLyUZf7pVavN+PwQXoIe7PjJezgyLG
	 rqwDMwSGIfc8tkTPSJg8zUHrJZrUY5VhIfA9AZWkCj2Gd3JvQNriuT7Oqt3+cbsuKZUXS
	 eY38vyw4q/ZnALZUvbxbHrhCdBeBoTIvRoH1QYS+AOtA/vGiMfqN/3rDQmCCe7buRsTCe
	 pmQwrLwxAOEHjrcjGtAOsVyv3d1xe7+tGAp6nuV6aUNky/MQXBIwgyArBJVP1z8PeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b="gvXVSE/b";
	arc=none smtp.remote-ip=57.103.68.83
Received: from outbound.mr.icloud.com (mr-2001d-snip4-11.eps.apple.com [57.103.68.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ACD606A683
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 12:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ACD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=gvXVSE/b
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPS id E30491800279;
	Wed, 30 Dec 2026 12:47:23 +0000 (UTC)
X-ICL-RepId: 01a2c6fd-aef4-70f2-b005-4b9dc37c7a5e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798634844; x=1830170844; bh=88yIsopa64oMZpKpAS9No1EVE3ZEk0dQy6fozzwQaG0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=gvXVSE/boVHGIhjRl/CIEfVapEfQcXU6fS1Ak3YtXRYXQw11UkMX+u+B6ZbptTM/l9HWyS5PXHNI6jAncf2xUvtvoyBQT6SmBeyt6UQ0KL42eRplYsqS++IN8+fypbP652oJCealsm2I9CR9sjo+AkSzYs29Ogm3aJT6o7I8+zVXITrCYP7NZOlapvQt+QCA4o2NPk3vRUme89fmn4vMfSG1AUqXpAyOIPXqkC3Fe0PhXRhuAvhCtkh5Z7GHh4GcG8AcKufropGTyYw4uTZgmjjGaHyQL5x2d5DlhHucM65nvaed60ZnICT8jEo8YaiGirhlzeksTM66AK2AMwlcrw==
mail-alias-created-date: 1729973774170
Received: from omnibook.tail82b8b.ts.net (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-10-percent-1 (Postfix) with ESMTPSA id 5FE1818001A7;
	Wed, 30 Dec 2026 12:47:21 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Jorge Lopez <jorge.lopez2@hp.com>
Cc: Muhammad Bilal <meatuni001@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages
Date: Wed, 30 Dec 2026 18:17:07 +0530
Message-ID: <20261230124709.4511-1-me@ciderboi.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com>
References: <b32ccb65-28a4-d497-f07a-a8bbfc00cd75@linux.intel.com>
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
X-Proofpoint-ORIG-GUID: zld7Kad2pB8WOQkJr5IDZqCeGKoi7cBv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfX8tDBxJwxTPk0
 qUFgYLj66JpxliaEQUldWzCEgYh+jFlbHUiAHmK+OjUEGAqn7aTnVrol3KE3QqXU8ZpkTaKcj14
 CLQYGf/Io6r7naab2t7gTE45Da7ZaM9VPxNjvrCfGwP+i7QXm9Zvs1V52eOelcO8MY1GiMCsh5N
 qbCr9C034gV0UsJI085QRK0fFq0cvpsFHdLLPO0Rd7nWa+w9CBpLzFHVONwzBJulZ1PjdElTixM
 2/irfyr63mmIscGN7BgxbLvnW5VomRpnH5h/qHN/VnsuoysjApNGjYlXHtncx15YSRajs25LWpj
 wu+sqdOByccPTg/1WNcVNlIUDIZVW0tZQvh5Gan+DN50Ih7H6e+AV7uQ9R5jC0=
X-Proofpoint-GUID: zld7Kad2pB8WOQkJr5IDZqCeGKoi7cBv
X-Authority-Info-Out: v=2.4 cv=M/PYuCws c=1 sm=1 tr=0 ts=6b34fd5c
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22
 a=S9oidJ0X30WSrBQ5NySO:22 a=UMvjDeCqGjNGxRiSybYA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA0OCBTYWx0ZWRfX2QbTqu5aGmps
 /73loOGu+A6z9D56gWXjrX53Vbhow9yziWRbPc9PGL1Ly/neVn7Vnojoxhf/wRz47jhNIBVFUR+
 cgftXY1fpzxOPtpx6htcKhqFhNrGycI=
X-JNJ: AAAAAAABNGyQGO8MZbwAKBEYg0//kI66SpglrPLshd9ngONO/Qz4jQOXLbr+cFagcrHhL8
 gZU/IDu22XThLrw6kPi9AEwmYh2OLk9Ymls+IDiAT+x4MNUe4ET8yQ++NzEAtjfUQLMHes
 5XQ/AFrvRxIHjoYrgiZZSBIoB1jKGoJHVv8Spl9yP7ALHiszrXpUaqnVBNbSislS7cp43w
 RJMDmJilCcOSc7Gl0kOYL6bFKWMQEbyJ/FH/mZW1YDHEFfZIq5LF/7nAOOmrI6aqcvvbyx
 YVtf6maPh8v1uXdlk/u3ByCTE/v7roQZynLGY4GAP8T5uWp/OClvSxt2kx9Ww6ajRkK5/q
 k7RI3iI5uGaDoyWwAm0LUMjrcAZQ3f7gZirBkV3uKXoOo9Uf++O692v5gRsNq9RLWsvlEW
 kqcs9R9gFve4OxWxOZut2lZCXQsp6AMGj+J3StBbKyvltaH5EJnU31vh7JDubbetvdj0mm
 DMKKejh6y/ULxph5TvQW7tuieMeAR2fso9MAJkTH3SbaEFqstUt7NQOveqChcx09k8tm0o
 7FiAuv2c6OZEEBK9H21UQBsx9TEZckCctkGEk5UlxL7juCDm3kO6l2FxSkdkOfqFqTwnYh
 fEn4jEl6Eo2LczCNV3HjC0A2rSaG+3sxT7TMdpYD4vk8hw2RwFCCKiqq1I8N+uY0y15jjb
 4Kprju0+0X51rLGNimHUUeZ8OQinTD35oLsS/VAJBmgIzLIHNPgAj2WNDxDTozWroY7cQd
 tQll5FBvDRO9M8OfK7BpSTwo4FkYOlq0pru/qmLHbSKSYi20HmvsHbUF98rZKgjSERDp0R
 42hXojPLShfnydGHhPFyKwd/MVV1Gz0rrLNFCuZ/FRfn6rpnc4VhJwmXQiLUxO/OcGkc7u
 W9RwMDxtYJtmjcEg0V7Wlgknbdi7nuxu7CmmUpFNto+i3WBxNHp3QmGBfMjSKDT3xDHNDI
 FKOiztL5MUKRNloMvrx5g1mEFnd21tEd3WJbqJ3MORuQWHBOrchzEDIntJQGAB1YhSPiow
 KLUqZHxxjgE1g+MBdJlgX9nPQmYsrp/YqPap/yIhVAORmHqMBu8e+l+RI8VRIpmUr8oXQ/
 Avpx6eoYVJ30iceDGqGFe7srRHxzVZ44cneHMsvaasIqRYyBPB2XgoA2c/5QNCue1CrTJW
 u1xQBHdobK2uf75xwoh7oV0CSPnfvJ2Bon+sXzc8BuuYJLuRdVtIeXOv3W69A6Tm0J6vqz
 QLarusden/WnlYYI/TEQPK3atw1JCplOFGfrBVXV17t6/V9/u7s=

The format guessing is gone. hp_convert_hexstr_to_str() is left
unchanged for hex-token fields; plain ACPI strings are copied by
hp_copy_acpi_string() and the helper is picked by package element
context.

The enum return -> continue changes are separate; split into patch 1/2
with plain string handling in 2/2.

Nitya Naman (2):
  platform/x86: hp-bioscfg: Skip unparseable enumeration elements
  platform/x86: hp-bioscfg: Handle plain ACPI strings in BIOS packages

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  | 48 ++++++++++++++++---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  1 +
 .../x86/hp/hp-bioscfg/enum-attributes.c       | 25 ++++++++--
 .../x86/hp/hp-bioscfg/string-attributes.c     |  6 +--
 4 files changed, 66 insertions(+), 14 deletions(-)

-- 
2.56.1

