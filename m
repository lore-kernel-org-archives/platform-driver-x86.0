Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611624;
	b=T1HcfrTiT6BzkZLXtiadXNALytcqOayRNiCeSaaH2duqqbkYSHIRrAF1QfB1ejxKK3kJ
	 ycySmE7VmGL8qkSIsZzJOxTCsUXlzYiZdhS3PJbOvAwDKKRVjIW0V0c1nni4Rw1YpUpol
	 uUFV9tXsiGQi0sxgId22nhJ0s0hbd8brvoCY7F/koQ/7HBVniBkqFSKwHlpD4czMLI518
	 Yf5P107Eqw8bNtgblR52GZViUZwnlPgHj0uoT2css7EmMmyR6zyT/7i7WrHBtE0K2vx6A
	 y6JzJfU7UwmUpU+L9LYHON5AWYkUNxsyBscRyulzInrbQtA5H4aCZ/r/opPaevghh4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611624;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=SAEfkYFy/J47S6d9H0pQR5IMO+BaiYw5xlC5A3rAIDY=;
	b=hRbD08K9ouClLGE1EWNHi1y5cFFjZZ6uMBac2AXHKVWfEqVvhDJVtmEqbnFddQ6B67Tp
	 hT1RJ0c4uLnlAedMFkV0DL04OxbFc3JJvoj/fs4ryo8K9GGamBXpmIY2Gzisl1V5Kteod
	 AJl/vPsLfHX4zai3PXmsJAPfxwNAnDc1DMxs63ikjodad+EDxfPfUOHyhwNBJJ7P8ES56
	 lcAVdE+B+YC7Pb0x6Zf6IugTTSST3dN8GIek/wViQpWfrABCs8ofvbI3DkAS9hVTulcuR
	 8N+G08MVKLpt0EvpzJHc9ge4ULPcg132L/GO2nSjv4zBA05ybcHewchin1EcWCvMcmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ia64Jvo1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8C1606A32D;
	Fri, 18 Dec 2026 16:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ia64Jvo1
ARC-Seal: i=1; a=rsa-sha256; t=1797611610; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cIvlrRTQbbhQ38cbmjzozegIR+QIFtEkJ48vzj+x9uzARt0LX5XyA9AbN+crerZqv9A3ySXsJIuUUl883jOk/5fbxBT5KuBTk0v4UHpf+DP9oCiBtoSYN+WAL9RW61HASrne5N9g6KoMKPuIwTiWmyMmn4JtcqAM8Ze0rvCg8DM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797611610; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SAEfkYFy/J47S6d9H0pQR5IMO+BaiYw5xlC5A3rAIDY=; 
	b=WpsBs5nfrOc88peRZ+HxdxOhxaK2fqKKP4kw1U90re1bBFaYdksHIiKsb8OTa3lokuhPg2nK8rZX1G8PKDGhnMJ2SwiKryYitTuGY9BisPkkr3pUy9jseBhhqxIxkV5CSMrLG7yk4iUbcQ0Hm1MBmRZyp33ad5ktpkd7t6mag04=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Ia64Jvo1XGXon9JkUt2u9RHq0ST8Ib+Y2NmfhveThwsgWG+txDkPqdQxVHNGLWvbTiU8oEFSYkixksuNmd0ZyB0O46Q81PxsJuGGvGbnJaOvrBLn3Ynd2Doj4IbDAJ0A1L/E49HQZgbJygfNhsApQw2d0e4wqAMYbrzlBgi9WhCxSswaCeIyOZBpN/IBjeppCPLYmvbqPRc5OXO7XRkSldmClBZGVe1eWc+L+Ec1YXMeETHhLyPyqKKL83g9rjuckNj7tziPLnd2nwYrN8eg9/RVEsmA01Tp679PdB4M+Zm6h60bNtuAYE2bD9xpaY7JMgDiB6wzrSQCeggfQRFz9g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=SAEfkYFy/J47S6d9H0pQR5IMO+BaiYw5xlC5A3rAIDY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797611609049960.5589545478467;
	Fri, 18 Dec 2026 08:33:29 -0800 (PST)
Message-ID: <bc1e66a919d6e21febb82480a317e5c241873611.camel@rong.moe>
Subject: Re: [PATCH v6 0/4] platform: lenovo: architecture independent home
 for the Lenovo WMI drivers
From: Rong Zhang <i@rong.moe>
To: David Cemin <dcemin@nvidia.com>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Armin
 Wolf	 <W_Armin@gmx.de>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com,
 xy-jackie@139.com, 	marco_giunta@outlook.it, ciro.pedrini@gmail.com,
 ldemarchi@nvidia.com, 	platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261218005230.1161361-1-dcemin@nvidia.com>
References: <20261208003109.1218014-1-dcemin@nvidia.com>
			 <20261218005230.1161361-1-dcemin@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 00:27:40 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi David,

On Thu, 2026-12-17 at 16:52 -0800, David Cemin wrote:
> Hi Ilpo,
>=20
> A gentle ping on this series. v6 has the fix for the race that you
> asked me to check on v5 2/4: the report was valid, and the event
> handling is serialized with a mutex again.
>=20
> Is there anything else you would like changed before it can go in? If
> it no longer applies to review-ilpo-next, I will rebase and resend.

FWIW, the series=C2=A0can apply (w/ 3way merge) on top of review-ilpo-next
currently, but somehow fails to apply on top of my
https://msgid.link/20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe
and
https://msgid.link/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe
with the errors below:

   Applying: platform: lenovo: move the architecture independent WMI driver=
s out of x86
   Applying: platform: lenovo: add WMI Fn keys driver and use it from ideap=
ad-laptop
   error: sha1 information is lacking or useless (MAINTAINERS).
   error: could not build fake ancestor
   Patch failed at 0002 platform: lenovo: add WMI Fn keys driver and use it=
 from ideapad-laptop

It probably hits the limitation of Git's 3way merge due to recent changes
to MAINTAINERS in review-ilpo-next, plus your series has no base-commit
record.

I tested rebasing the series on top the current review-ilpo-next (no code
change, only src/dst sha1 is updated) with an appropriate base-commit
record, and the new patches successfully applied on top of mine.

Therefore, you may either:

- Rebase the series on top of mine with proper prerequisite and base-
commit records. While git-format-patch is capable to do the job by
selecting a subset since the base commit, I'd suggest you use b4 as it
makes prerequisites far more easy to declare, track and check. The
prerequisite declaration is like:

   change-id: 9fdba958-ideapad-battery-temp-0a524e75acc1:v3
   change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
   base-commit: 14d4d49ed486
   base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platfor=
m-drivers-x86.git review-ilpo-next

- Rebase the series on top the the current review-ilpo-next and send a v7
with an appropriate base-commit record (you should always do so when
submitting patches). It's also a good chance to adopt b4 into your
workflow, as it always adds one.

Note that please send the next revision in a separate thread so it won't
mess up maintainers' mailboxes. See also
Documentation/process/submitting-patches.rst. In this case you should
include links to previous revisions in the cover letter. B4 does these
for you, too.

Thanks,
Rong

>=20
> Thanks,
> David

