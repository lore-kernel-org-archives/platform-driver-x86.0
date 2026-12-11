Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.86.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012737;
	b=kB+gGXcPR5hAFiPtP7XaA97mtGkbnGoEo/pBjblbQ+FLQ48CrX0goEk4WHJnbzKUN30L
	 y6qfRLC3tm/GSptywON2HQbiWV06+bv+Br3wnKCKEgWm0ciP5ZOEIApfbjLTPN68IgZwS
	 y+udy0SPfETdI0uxlkHblUiRp8faq/mpwe3L2o45yC/GH70sJDpXs9HPoRttILrB2kR3t
	 y/Z8QZcHJq8YnD5TnmrW9uWr4ctrllog2d0Ex1zgG+BkciH3MZeCYPZf8m45gIAwyu1KP
	 iNVYhzkDTuk/uSgaAMPhQqlFdxiBlo9ur665yzey1mpEm8WgQlNpeQ0dtsdi/yCynQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012737;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Message-ID:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=IXWjKWvlSqDd98n39Mvr9MvHWPK/+EagZvmcs1hxXY8=;
	b=HaTB0xqB4TPSq6pxLCEF6+A43CljbOu2TaN6MdQ5quxlMChmv63ChMiZ0LxDmBmjNtwW
	 W/Zq0OprhRF1XaHzdqoGLefLoCVDEhZ49UQm4icFzvWaMw/lXa8c3N9INlLPrklbxRsJC
	 naXWg8cUE38MJ6+q3qIsxBgE+24FYfBlX/aWzu6ZzLEdsmoICWQjM39/T2yKvIbF0cu90
	 akjbnhcQ+xNOi0C58knP8KHPQWrgxB2rGo0ns5Y0vILgo7CDJ8/O2Nsxmi5T92NiIj3A9
	 Bz1fjZLlxYZtRrshWbnu18986IiU0eXaIenzafchq2xbyV9TGKZq7tCW40mGSDfZZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Oloow+5P;
	arc=none smtp.remote-ip=34.2.86.21
Received: from sonic.asd.mail.yahoo.com (sonic-euwe4-0022.asd.mail.yahoo.com [34.2.86.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109FA606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Oloow+5P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797012735; bh=IXWjKWvlSqDd98n39Mvr9MvHWPK/+EagZvmcs1hxXY8=;
 h=Date:From:To:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Oloow+5P9Ix+D/N9tIY9EkjoilFDALZzW3qTLRbFpD6dDxPnhIvoGXAYVbQkyavXZy8Ih4+Sj0A
 YIeSRZOlviGcrzp3iEZ9CRYyNguABcBOxtKKZmKOtWC2z39BLdhPKr42P9brTylmFIl3h6y3MJK+8
 gvd+QirjDXDjhrPWF/NyLZNQh3RLjmAaq8alj1kLNrCfN1n0UQ6rjMI+tuTdhHvw7jL0J/Jr37vQC
 ss4eB/UwSV4I8etSkZnLHUf/im1kLfHAYMES62ow15UuzZQzRlTT9S1VaeOwnHEUbC20yYMYdc9b8
 1X9CYSFM3XqS+S/oPzDkhZ8P+Y0J6OJmmfFQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797012735; bh=SJS8Fh3NK9eI8hZ3Cq1GT1yA+TmNmKKWJbOWONKEa9e=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=VvGx4D0u1y+iWaRIo6FLUpnRPmO
 CdFGWL6+qNvEvhZsffdUyK+swHOpfnjDizSIf4LT9B/AVAO9f0gauom+9JMSoJoEv/d5WZ0fZBCOt
 F9eHhO4EgLVPRQwr/TA85F/UdVRKLVBJcMwEgt7DLjP2NgljDkUUexrjqe9tGrmYL6O4OWvHBnWFi
 DpSlf8n5j6buaFNyBvJIbJHnZ7ABo80yiCJeEN9ZQ0rouU+grF6nbnWWmru5nzrcKQ9Fqrwd2QkPP
 +wpsxmicTFysrDpIyHPXyv22dzyYnwBdoC23jdZ5ThvyzCUZSoqyW0M0o48p/yKYVQA+kdb00QWkF
 7qRAnTg==
X-YMail-OSG: vFb_LV8VM1k5QxrKR7L6LMDC1E68jeetI0cIYCGlSWuA3zHwgIwAgmLA1.fm5Lk
 G0WK14ajP77tHh2F2juoZboBJyNbWaAc0TBYYB3gUsADJHVjb9FYTH5OOQZhOUP1lLIJCK6Hxmk1
 M2mAmJT1Vki9bKhIeYzApi8EtI_jPju1N1SzYGHe3Z75wrZNRz5iwaHZKkaiAPnaWej5uLuqtU_X
 ZpA50i86PXAKy1ggnSUZVfH84cAqVOJ4wnwjxhXuMA2xe.qtfqE6_xJknxInc0l9NvfZR6GCmhOU
 nAVUTUKTRtT.J6D4uuVu.ub.ER_l0.OaH7300fj1TXYpDvpMB_A6lWEWUAPfx6yVOwzel_qU7gDp
 sra9oMhqUaIsHhqJUOYsumMxTlS8Xsv5IbgPt7aYWdDBmmalfIlUEVngokLIFw5tpqyN9_LfpgAC
 88H8Q.gzO5iy.mUjc8cTTp1SGN.KG1XGvtU4FtoPAZbk5evcsEXW_atwjLdUAtWJK71Q3l7T7v_X
 2FCZT0STXdXKn3QzqZFdcE4l5Tap6FjVr5lzZinEcIrcwa2eflSPtOt3oi9TpBAXtdcZy6vu0se1
 qSlG4gGEE2x.dCz.LFG8RIZKIgU0kgcJafEz.JpSvQU_GlyCGR8P_pXRoJSjtZgQHxFbq7Ve2fp8
 aZB1DmAGR9IfDRt4ITqTNjDl_VzsDO_F3XOsO7Zc7vXSf6vqHYchVZkAomV2.7E2upLthtD1r928
 0tmEdhEZ4ru9odtkY1cvbIKEOIBKZssfhJagb7j2Oxkr3m0Ym7SeLbc5F91Zw9NwCGT9G7wiZY5d
 457dpXzOPmIy24Ar3MgGkRTKRCvpe0ThgsOGfAuEYfo30xTZI8CGuQXGgazHgZCJOSzE0AjyQpFT
 HMyTv_d7j3lSPE7ZPh.CI9.n4ZCXMnGy6mb.Az7spovZCg2mWJeL16NK.BhSthZqBEZ7tAVhPsjK
 xQSfFUQPpvPKjdhpal2HZzwxhZKQ473aOACW1Z9IEI1qc5KLkhUOx_s8Pvt3X01qeI90iud9nckH
 OrWff2846AYGSrbCJ46z3pdHGASBUeeueGMMzvJAklabNa2Zf8hVBRwi.z3x73jwsH9J7sZ50gFO
 JsAcwvJbAlFjho1Roty46ZrDqDx1N3enAtP1cd4iPvY6vt_bqfvuRTgv3_TipvRYM6zC6GK_nVFZ
 lZrNrzLs7DrLQtqGdv.BsOnSxj0Yjz3wLSPURzaDW2fVPwLJdJrGYLVxaNKGp0u7tHN0nP9kZf0i
 79fxIwuQM7okhCFxM8ydxRLbx9aDiKh1BpFznW_pFEhZ8eCGHOgI6hN6cs0blubshtjojrWF4RXV
 xSLFindYh75FyNBAlcFQF5dOY_ztQ11HNB_4MKqfMfKNt05iauIDdTb2ki41T80RrnSHlp1cuIVI
 9ENAsB83ZKGrJN9FBIpoTpYwM.a.ydNeyk47VFhaD4ljASPp8hGPrU3bkRkcLyhgVnayGVZtGxzf
 zifzUmOpoQIC4IeveTHToTGKFcnwKuy0TpeCbCmE0pvuIAEBGrbN.wy7Y4lmRdzzNVJhs9mw32Jd
 _1AFQD7XFl87ejJC1uMb1_h0_ejBFcek.fzKbsAVqS3O0F686a.5WySFC.ybC0q0zvY.tQycozci
 6PGJtUKC3o8w7Yq8eEZQ9NKQSKKE9zKKJDBTESvf4bYn2NsNZDK4jWH1zOzHGk0xM6jUgcvlmNQE
 fy5BSzXosxsjGGQRB4q2_Mgk8Hh7_HuPAu2k1oQbX.pI_RHtGtr.op0PDM4PWkI7xwx4rwLgvjMm
 3xdEA8zHjP0kyMQ0q9IRRNjoRFCaoaEh5afEiFrUyefWy8wy2RenWayBy1sUH8P2Hq8wZOJtxtrn
 TEXViOYT7KsBpkRtLA88LjhJwyUsi4uDiB_5fcH12H1W4AN6H6ttTuLLrQ8cg7c7ngJ9iYHNq80A
 H_aqP0FlAAfIPJGuJju6bBlEFBwWU8SHJmKaJnKQW3GnOrPQ9sS1qlt_MOAU6RDtiZjLhrfrAZ3Y
 2Bu2JGYM5KmSGFdcuGCptdp.rZLwuau4-
X-Sonic-MF: <erfan659-github@yahoo.com>
X-Sonic-ID: f04e5a89-0de1-44ad-b5ab-e7604034c04c
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe4-prod-sonicconsumer-svc-103 with HTTP; Fri, 11 Dec 2026 18:12:15 +0000
Date: Fri, 11 Dec 2026 18:12:10 +0000 (UTC)
From: erfan659-github@yahoo.com
To: platform-driver-x86@vger.kernel.org
Message-ID: <915727986.416542.1797012730568@mail.yahoo.com>
References: <915727986.416542.1797012730568.ref@mail.yahoo.com>
Subject: Audio on/off toggled by rfkill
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
Content-Transfer-Encoding: quoted-printable
X-Mailer: WebService/1.1.27227 YMailCLDMini

Hello!

I have a Lenovo laptop, using linux. From the beginning I had a problem wit=
h sound and I haven't found the source. After a year and a half of nerves a=
nd last more than two months intensively searching the promlem's source wit=
h the help of PorteuX team, I have found it. 'ideapad_laptop' kernel module=
's rfkill, amazinly, toggles the speakers sound on/off. Running 'rfkill unb=
lock wifi' or 'rfkill block wifi', one after the other the same command (bl=
ock or unblock), the speakers turn on and off. Booting without the module t=
he sound has no problems.
The link of the comment which describes the discovery is this: https://gith=
ub.com/porteux/porteux/issues/133#issuecomment-7513502418, and further ther=
e are some workaround solutions/ideas.

My laptop's details. More details regarding it's Conexant SN6140 audio are =
at the beginning of the PorteuX issue.

Manufacturer: LENOVO
Product Name: 83J3
System Version: IdeaPad Slim 5 15ARP10
Processors: 16 =C3=97 AMD Ryzen 7 7735HS with Radeon Graphics
Memory: 16 GiB of RAM (12.7 GiB usable)
Graphics Processor: AMD Radeon 680M

Thank you!
erfan659
