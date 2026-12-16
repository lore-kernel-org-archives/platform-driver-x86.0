Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437963;
	b=L0ZHUzk0Ea+7P68ntjZ+xKbOpeLixwuzVgRzKRcjGC2G3D5ODCQyVYJU+ZL0l2+j+D4s
	 iE4iHviFMJBeyF8BaSST0wqih1tFc5zYm/cZgzPRE7QxdYpN2sotgOPG3omBm2KXo439x
	 HESVJC+Axm4OM2iX6E4SmDZ6vjRwek38KgdTD8Bxb9+MylD97T1mPYTM1hiNeEKC6F4IC
	 1vtRoax9A0kbon7Qm7o0H5Uxkrf3LqMP2ZOY9By/65efvDbUry2wOLh/PmP9zrH93EGBP
	 4NPBvHvuxGL/5zsyULFo/RkTXq/lnQ6NBJnt9EYxgRbAkBCDWGLyA3F0gW1r07I5Y2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437963;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=rVM97LB0enGCk2/Npdch1z/CYU1IpfKi//CxOgWxpDg=;
	b=n45owlxlUF4J1hQL3IxQwp9wBibg80us0hBuL69V1NS+5vadXX/+umrQX/8yDiFpekOe
	 Vba2XsJw9wxf/z8mLelbMW2ZE6cmJXVsi4aEEpvsQirvmJU1TfJbxzmiAAGk9MAc7gFNT
	 nF3dVTuYyd+zyENB+Ym/If6sT17A4Dp1cX6pLXdsJ1/t1GVBRzvM3rBKsS7u+Updfewa2
	 DljT7BHvpAIomJNLqBR0SjQwj6eowaHh+LOk+HBkrTkinIR1HPnnIY5yzEnR/nE8pDJm6
	 LtY39tmn4fLdeM3qKgQ9NE+VyQEtDGbqJ1sWqdZcZ5AVDOuTFtwJiC/QhlwaK1dTWEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=JzXsLsZw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5E8606A320;
	Wed, 16 Dec 2026 16:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5E8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=JzXsLsZw
ARC-Seal: i=1; a=rsa-sha256; t=1797437946; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KZWcp5tsVGB2WZcxjuvGBnhJdDeNivrMz3synte2yRxF6nv9K259K5EJB62DvtGKGww7P+fq9i9ID9DUBmnp56403T5CNgzTmm6qkDlyBtpfsiSl+KETQCAmT6j9x3b2UpRfSO9GEcugj9qdfjkTYxJpe/L+WcluSUv506pnNNY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797437946; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rVM97LB0enGCk2/Npdch1z/CYU1IpfKi//CxOgWxpDg=; 
	b=R/wV+IbOOGpVBFIIu7I9yIGpqO7O/XYjHs6G/6YKpX1lpf5SxMZlDWYr8bem2lv3S/qc+dc+9tLe+xU7QAU+nowNIOXARKkGTilVwZ7YW50XDBZCoe2UPQzNs7S7vB8456hYUFC175WjIs29JC6Rap0Lzavn2qzXhbTJrzVcIM0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=JzXsLsZwpkCGfotHqwJ2DzbD5HLKzLPq0iMBPEG1GTxJkAhLuBMUU13574NKDDAgO7csj7wCJp/cFsY+KjwtBt/T+GUg293S3IdWYIRsy036gOUJPde+OJy/2YTi3yh4rW6Tu+QjmVTnq9riSf/dYYOGIEIk3SwD2XwmiPdmrvlNeu9hURfOVt3b/cA3uNLKJUROhIkw5ZOXQ6+ZCizk3+zUPh+t420rhriQr6FVAQ+n7mpMJsF41ZtYK2Wpn9GEm2NEUTIOYue8nbtkJss32q+fL56Q0IZgHRqsyz5X7UDMQOdTXRr6MGK6GGcCaLb5Xvu4N09YfprjKk7tU8LRIQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=rVM97LB0enGCk2/Npdch1z/CYU1IpfKi//CxOgWxpDg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797437942289892.860873129678;
	Wed, 16 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <015f16651ebf6615f2d13b8a5a61dc068d4ed8d8.camel@rong.moe>
Subject: Re: [PATCH 0/2] platform/x86: ideapad-laptop: Add battery
 temperature and manufacture date
From: Rong Zhang <i@rong.moe>
To: wizard28 <wiz28@protonmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark"
	 <derekjohn.clark@gmail.com>, Ike Panhc <ikepanhc@gmail.com>, Hans de Goede
	 <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org
In-Reply-To: <AmnXPg8yQjryfaHz1PbiaRbbeSM_d0OEomOMnutYNgD8vuGw3-K43Buf1VQCynNNGFW78-Qp8NtvlRJip9ec2Hm8bSl-x4JvBkoAyTJH7co=@protonmail.com>
References: <20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com>
	 <7a9f8312efeded305a32dbd480a3ad81e475e3a6.camel@rong.moe>
	 <AmnXPg8yQjryfaHz1PbiaRbbeSM_d0OEomOMnutYNgD8vuGw3-K43Buf1VQCynNNGFW78-Qp8NtvlRJip9ec2Hm8bSl-x4JvBkoAyTJH7co=@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 00:13:55 +0800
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

Hi Sourajyoti,

On Wed, 2026-12-16 at 16:05 +0000, wizard28 wrote:
> On Wednesday, December 16th, 2026 at 6:57 PM, Rong Zhang <i@rong.moe> wro=
te:
>=20
> > FWIW I've started to test this series since yesterday. It overfit BAT0
> > and hence didn't work on my device whose battery is BAT1. I am not in
> > favor of adding an additional battery extension either. As a byproduct
> > of making this series work on my device, I will take over the series
> > and resolve all concerns from Sshiko (they crashed my kernel!) as well
> > as refactoring the existing battery extension to make it scalable.
>=20
> Hi Rong,
>=20
> Thank you for testing this. Patch 1/2 says it only extends BAT0 because
> that is the only battery name I could test, so it should not
> attach to a battery named BAT1.
>=20
> I'm fine with dropping the second extension and folding this into the
> existing one as I mentioned in the cover letter.
>=20
> Could you share the oops or dmesg from the crash? If your machine has
> no battery named BAT0, my series should not have registered anything,
> so I would like to understand what triggered it.
>=20
> I'm happy for you to take it from here, as you have the BAT1 machine and
> a plan for the refactor. This is my first series, so I'd also welcome
> any pointers on what I should have done differently. I can test your
> version on my 82KU which has a single battery named BAT0 and review it
> if that helps. The GSBI details from my series (temperature offset, date
> decoding, buffer length) should carry over.
>=20
> If you reuse my code, could you credit me with a Co-developed-by tag
> (or keep me as the author of the patches you build on)?

I will retain your authorship of the two patches with my Co-developed-by.
Refactor patches will be under my authorship.

Thanks,
Rong
