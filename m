Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384252;
	b=n/82ts4H1f3ar6uHoxjlSjIEz+52WqO7mtC7+zSRMXBqfdcZtQOH6TAinb7TB7v4Da64
	 0EnloY9tFelXK1AiNr/0DBiHiIHmmsnrhwn7iKxdCG3DvzIpsPRSWD+GSeJsnVQR4uAmW
	 FTvh1bXXJ3WUSvOxDm8XL18E2Jam0tgAcqxlktpCmOWkA8TPOldjabwNLZYZZ5vo8tXrR
	 p0nL3RFDa6PH2HtfwPxRb1xKTV5IZJ2hMHUA1il+AvKwfnOwWgqQoeJt/L/ndAKVKn4ZU
	 qj0EbZL4nycBfIqp9QsCmr8gggwsaroK0WT9J+kvKwVThqB5XF5jhMH0o6Z8ZE6uk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384252;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=R+yNN+OnFenG/sOk3yTrXLY4wjN3o6wbRKwiu5MicIY=;
	b=jgLFhJv+LdM14xSg1auCNTE7utIYiJboV1zxtU61gs4oGx0wLfib8dQbmBxRftcL5SXG
	 mdVo4x45kC39CmWP8C8B8z3sXQEnSJF1tjlFiVNTtpKuCpEVwcQtU/4Sg/mjNSJzgT9Bk
	 AQsVja0OAYx558dkycgz2z4Q3dnz9btH5oHqR7sK/puNgMGnj2Ib8AlidSavvuBHBP4hg
	 ejqnEFF07Gr/e2DjdJ4LVDmYAdljnYIPibRhgQzlPQwlPTpp+ZW9adLdGnoovDNaZ6PMg
	 7VBAU4RXEvsl/19XcrmlEFv4MqR+HwFprjBzAQXDxMh76U180eoVZwRcyDYK5eV6kDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B4C606A31A;
	Sun, 27 Dec 2026 15:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B4C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: zesmtpgz7t1798384197t0b76fe2d
X-QQ-Originating-IP: q3AAzyxkhGE3szffzk3PVWdaQM48+Yv4o3iRvkCm/34=
Received: from localhost ( [113.246.118.164])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 27 Dec 2026 23:09:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 3895087512421342748
EX-QQ-RecipientCnt: 9
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 23:10:18 +0800
Message-Id: <DNVM00LZ5G9H.2P0IFXLXHLB1W@kylinsec.com.cn>
From: "Luo Qiu" <luoqiu@kylinsec.com.cn>
To: "Rong Zhang" <i@rong.moe>, "luoqiu" <luoqiu@kylinsec.com.cn>
Cc: "ilpo.jarvinen" <ilpo.jarvinen@linux.intel.com>, "ikepanhc"
 <ikepanhc@gmail.com>, "mpearson-lenovo" <mpearson-lenovo@squebb.ca>,
 "derekjohn.clark" <derekjohn.clark@gmail.com>, "hansg" <hansg@kernel.org>,
 "platform-driver-x86" <platform-driver-x86@vger.kernel.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Fix rfkill use-after-free
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn>
 <179831309289.25444.16107490104447298046.b4-review@b4>
In-Reply-To: <179831309289.25444.16107490104447298046.b4-review@b4>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Ncu1oMVBQDrnrY3e0drFkZwlX94p8zIKB4uNR3B+jdoY7KHXzpoFxNmf
	h5zfoaZsGFRy+N1yUQZhsKqQfewHap5AdfRGOutRKg3YYbeYZTL7DJuKc7Ayi915Hko6NEr
	kBaxwgtckmRmlUYqOZbZmWEskSYOT+mebXYSh20czhL0n6fNNK8VThotXgFGWwXV4nsZfxp
	Kb96g8lKVl82bU0RA15FKCuDbzcrBEcXlqX6OhiqUVgvLEsZgU+3R0WECTYYP1KgFnJmdAh
	yXiSQDY4PYnJeyVA9LAkAWGN/nKikj0r5rr26iY8ZWyO83RcN8V320YNyvGFlrSJlkHdYTL
	tV8IZ7VjgxMCrj7vefJY6BgHCBXYhD6kKBQsy3RcavulTJ1OuOFSc+E+rmGlu4uGLIAJhX6
	PEZ67g0fVdESMj5qU55xIaH7FGHWHGhDjPKwZlqi/GUuyozKM9dwKh051h5uudTlaUElTTR
	hhJIhKF+4+LDwoaZwZJyVHpG83uRj3l/VoYOfRonrVViXecropf1oy7jliBE82DCasBSVuy
	KYqMEEU/dGxCDFwOO2K3USrGXPU8u/P1Te5jasF4wH6TJK2H/Z2D3gwYrke2Y/yZJaBUOEX
	rkODG+x4Ezpqb0hhI1W+46VQmoqKP6g2/mx1W2wRdpSBOGs3moQumD+kJ6gTlfa5JSN7kHv
	1G8CutL7szIV/KhYwXXhlNeAwtmYWqG7M+wf5rZi7XW2a7sBobdcOS33aQv6komyceiBUe/
	6/GCZEDzTZl02jqMCrg0xNzouZsaQn0+KzaXueNYIsjp7NxPEnqlTnS7fQs1wRKCF391qPs
	vKKjl0m4l5Q5Tz1/xjW9I7jVuw1HCvil3j0PgTQAabXDd3dqQs/723IVxFwot81SBgCxHj5
	UlhaD5OMDkNMoLya4VJbsD5PP/WkGyDp8H3/CNrABTSYpTtAH15wWjZzP8psF0uvQcVV8yW
	g4VV+nnLxYj4CwOzbQEUEDMe8XOpNxQlQbPd7stlb2n/mP0xHb2hMum2tiw+Ovw3fe/otAA
	3vNXw1eWKnG6ZC3fm8qt2nraBEVVMXprlHwxmD0rP+rSea2w3cVeAvH6PNKZxFbFmT9HWGl
	r78b+obFkKfAM2cSjJq9MM=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

On Sun Dec 27, 2026 at 3:24 AM CST, Rong Zhang wrote:
> Hi Luo,
>
> Thanks for working on this.
>
> On Sat, 26 Dec 2026 22:02:52 +0800, Luo Qiu wrote:
>> ideapad_register_rfkill() destroys the rfkill object when
>> rfkill_register() fails, but leaves priv->rfk[dev] pointing to the freed
>> memory. The caller ignores the error and ideapad_sync_rfk_state() can
>> then pass the dangling pointer to rfkill_set_hw_state(). Probe cleanup
>> or driver removal can later pass the same pointer to rfkill_unregister()
>> and call rfkill_destroy() a second time.
>>=20
>> Clear priv->rfk[dev] after rfkill_destroy() in the registration failure
>> path, and also clear it in ideapad_unregister_rfkill() so the unregister
>> helper is idempotent.
>>=20
>> Fixes: 58ac7aa0c308 ("Add Lenovo ideapad driver")
>
> CC stable.
>
> With it fixed:
>
> Reviewed-by: Rong Zhang <i@rong.moe>

Hi Rong,
Thanks for the review. I've added Cc: stable@vger.kernel.org and carried
your Reviewed-by tag in v2.

v2: https://lore.kernel.org/all/9DB430A30105CB5F+20261227145520.10141-1-luo=
qiu@kylinsec.com.cn/
