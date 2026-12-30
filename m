Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659524;
	b=czFT2zj8Yua/XD5/+VLdP/BKd7efeCgUUNnG3muTyNOUpQU/LJE8dQ+Nap0edos7WJml
	 nthTCdHxuT2n3Z/zca6J7PHXAO08k3KvP/0nU7/j1/t9cPfncYlmGIeWyfblO1ZvYtj0t
	 ThQw5hKuqES8aAybnQ6bn6w20OrsFQ2sJySm8gN3XB31yPt9ExgZYpi7yBLXoLzTqGWsc
	 Uxq05tBlyYsOEklPawzaB8YbHZtX1Wi2fDAsiZI3AKB9hMvlfe98dX5oEsF13b2A8OlVX
	 9GjMqcl7W0SwMmXahn0OQo7lc3Nvqfog25n8Q3LpwS8HsOdI3dSwd5/46unwlLFvDqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659524;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=maSzNQ0cDyEhbzUywkfzNdnCrcw8I0wA7QZVQQqfcJE=;
	b=OmAC9jMV2zP+/ua8Hi9n3YtYIVB/xp0OWk7cNp0HC0dTTawQcxjhyyRgJfsVJhCE6WEV
	 DR/MU2NbMQy/0U5OO4q4Sy9CjbeYVW4WUfAPLYCQxTYkEH5f8ZUrkqPLuuKygJ9Z+xCBd
	 8l2Dv7blHg5Sw2GymPQYSvqdHt9VlKttXm8S3jfrb60y8Nh1Q+uC5kfNAC7bd/44lYWBr
	 7ifo194O3u+/7pkHwbXjutMfPSyoi6zsgWZDbMoxmAvnOeQkjf1BBhAvNbN1kp+DGMSRq
	 UsoIKuxsip2ErLYRtNtBysKzaNtISrOcVbIcpGQM3CbUHl00Tumz9M8bt3lZCGiHJdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ciderboi.xyz;
	spf=pass smtp.mailfrom=ciderboi.xyz;
	dkim=pass header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=QgfvrwSF;
	arc=none smtp.remote-ip=57.103.79.92
Received: from outbound.st.icloud.com (st-2005e-snip4-10.eps.apple.com [57.103.79.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78136606A68A
	for <platform-driver-x86@vger.kernel.org>; Wed, 30 Dec 2026 19:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78136606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ciderboi.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ciderboi.xyz header.i=@ciderboi.xyz header.a=rsa-sha256 header.s=sig1 header.b=QgfvrwSF
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPS id 0CC6318000BF;
	Wed, 30 Dec 2026 19:38:43 +0000 (UTC)
X-ICL-RepId: 01a2c876-41d7-70a3-bfe5-4580b8b1db3f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ciderboi.xyz; s=sig1; t=1798659523; x=1830195523; bh=maSzNQ0cDyEhbzUywkfzNdnCrcw8I0wA7QZVQQqfcJE=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=QgfvrwSFS2RJNDaShljIphO6vWy7Ihcnr2B329sVHE7/wDdpH728BlcYRgUY3WgkNcWrn50fzPFf3d5hWPitgJIa88IHEjhZbYOaxPW/fx/wcH0mNC2OJ4NdotI+znbHAfvcoEcoDIlM9f+gfVWgWu1zppXDOkFwr2opkgZ3wYgIC0KSnfhYWUbX83QFlfHZjIjt5NOOkdO5RzfbHNDUlyTU52uagBrm8eaYsVjgRXs7GiQ8+DQM1qmk5Q+eZnMQvFqTRi86Gqp2QH4AjJk+FjimMUIzQp+sV/FX7wN2j+zDJD/PjKbKohh6sNJ4pSvHQrfOo/+kqmgrN+1xGUmVyg==
mail-alias-created-date: 1729973774170
Received: from [192.168.29.197] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPSA id B254A18003A5;
	Wed, 30 Dec 2026 19:38:40 +0000 (UTC)
From: Nitya Naman <me@ciderboi.xyz>
To: Muhammad Bilal <meatuni001@gmail.com>
Cc: Jorge Lopez <jorge.lopez2@hp.com>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/7] platform/x86: hp-bioscfg: Handle plain ACPI
 strings in BIOS packages
Date: Thu, 31 Dec 2026 01:08:40 +0530
Message-ID: <179865952027.67580.13242215369788669352@ciderboi.xyz>
In-Reply-To:
 <CADqcGBkwy4taSQ7gvCucnWtDHoY2CTz+-XeJudNCHFD7JvRRJA@mail.gmail.com>
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz>
 <CADqcGBkwy4taSQ7gvCucnWtDHoY2CTz+-XeJudNCHFD7JvRRJA@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Info-Out: v=2.4 cv=ZoB4uN7G c=1 sm=1 tr=0 ts=6b355dc3
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=n4j2meYs4cM6Nswp5Wgl:22 a=kP4751j9pBZnYVB4uJIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: USyCas_PPTyF7S9Z6OAKwXkSNnSYMZeu
X-Proofpoint-ORIG-GUID: USyCas_PPTyF7S9Z6OAKwXkSNnSYMZeu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX6r4CFjo4P0YE
 vCzyezqXJUCw1H1l4nyLZJNZsmdcBw0QgVrUkGudm+A16dYrca1FBoQ3L4HIB21Mdb4kpoo3mRW
 xgJJQuljQeykZ30DA5wYWGOz2EYSqTU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NiBTYWx0ZWRfX44g3o1ZZIL0s
 zgwSw6bdHH9iKCYKMfSfZ6N3/QQsSsN1loY8Og+G4K9IbqBWq6NKurR2OSy46ydo6uB+dMZbSbR
 EdnhfwsVMSQaN3t7ox7SxJRThDwuN+TSrXz5jVt5S/pParC1yaw5HjijitTxDDDfzf3SHJLfrwa
 OXufKkZLB2WJMNniyPB6w8yyn4ySqCXXV/5dDYMUvgMR7Okg0qRVJDEN1KE3AI/mgWf6CZ6MkD+
 ec1nUqeuNalnNyAtluF29TNDFyB0vaGCNiR72MdY2rHHxrF8HEWneKfLooQv7b8phM8YGkY7kr7
 CsSzmDqoXtGxeRfZodfaNfyKknnXEW//Wmv1+gP48aEdlE/UXK2p90JkDFXc3I=
X-JNJ: AAAAAAABLDK4t/nvG1pCb4fLvU3jN99N97Y7rMAEClvc1J6rH0zOY1eR25xygAuGDV7fCX
 xznqi2p8BZcHYCASrVbwj1BCVIq2MP9FA1Q7dPXK4mPkQ4kmS+vQeWTy7PykXcpHq2Ko7D
 j1/S5vswTgzlzSq2tzqvZbzfU0sNWHcI/jvipVtgDpeRXwqJcRlIo67cOtVKBYD7YvWw9x
 h4+k3wEm8ha03z9zDuzeb4pEmZGG4FAeijXrAL+YpmCTOD5XT1tjhYHtzUu0+skVD1gfKO
 M8hDdyaErL3Syaz1v37GVDzdDKKkfpXCCFJdnCgzvO4YbCU4PQDywwd1fPSZ087EdecDUe
 AyqQU8bMFYCrslNCNbAopCSukh+UKpQboRjYpTL9ZE5KTnwr2y0j1d+2iyaF96MsgGUQcg
 yetKrxWFbq4e+KVzAR6vIaIaB3EzCPYjAiz7L7pjGpN7G3W8E5Linm+ii9Q84UBdaiFa4Y
 Xm7fY4n6MgUU1TkPKFfn2vfgMsJLTK8/ZOwQEL/i6+JI/viJ9LohN9Ti9zXmSNc/U3793x
 LoQkicn1sPRmy3IlvSr+rE5AHBQujvEXzHCe/9MCVsNWr1iBQ79FBoL/qBMo+3NKe4nFaU
 sM0O8kr4RabnE9x/4+etaYpXp6jZ9F1MynQXEybjzYlkph7zPX5OB4HbxtG2AUEQScNQTP
 HrmVYf3MXP96H9myOI9ngX/NvGjoR1qpD0wWXv+XAmFcbgvxZxDWVVpJOe/xXdPaS77v2y
 vmbouhuJPAHrpTgcEkaFgJK2fUMoeudqe/ROAWZZ7exfa+nAMY1IzwArF5oqPbW5th2w==

On Wed, Dec 30, 2026 at 11:54:41PM +0500, Muhammad Bilal wrote:
> Is the zero-length CreateField workaround from v1 still needed for the
> F.30 results? If so, say it in the changelog.
>
> Please wait for review comments before sending the next version.

Yes, it is still needed for F.30: the WMID SSDT (unchanged between
F.20 and F.30) issues zero-length CreateField operations in WQBC/WQBE,
so the F.30 results rely on the separate ACPICA zero-length CreateField
fix (the local test override only clamps the zero-length CreateField).
I will document that dependency in the cover changelog.

I will wait for the remaining review comments before sending the next
version.

Thanks,
Nitya
