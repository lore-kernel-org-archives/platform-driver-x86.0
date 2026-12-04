Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406919;
	b=TB5jhkxq+Fvrpor82KVrsq5yRcM1GZjvj8+XHirM/PTYockMSb62vju+CvIxYss+JvY6
	 qDwbUI/QZDrHoQJsC+Gt3KLs/RmyobvshmImzdK1q9zA/Z02gWnGgvKfG5nntK4k8pV8D
	 GcUHZ912jIObOrRHm1Q4mgXGnnw/1UW/mP/FiKgQUVXfTn08LAvOOktik63vmdqHgJfOk
	 FQUPxwuRvYfDUhi+D9rwU384+PPRmb0mEz5JiQLazu6G9E+rhVspD5qCboCZdH/r8HGep
	 TaLmHIOiFN72pMv/yQkFu0oK8WHu68t9yq2m28xtkY5i8LnQzcZ7tGbS1lz5vnmAEmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406919;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=nAbJC1mdzy1jGT8OB+nvpv081UxU9a8ogu5elhCHZwU=;
	b=IOIl28GV6an3ccCBkp2rhUrzrBJliFrmp+wBb2E0+rzJtrD9ysXY6IXKz+VQzrrxv0om
	 ShjXU3Htc7nC3rFErI2192ZLcI23FFJzUeMbN+QLGPesdaRQv44FpmfvCIiva/Ytitk7e
	 GGWaquXlH2Trpzco5j+1i+F+3kCVzINV5iONY/sVYDRviqcLr/Ojjgi8uGnW0T+/LlQxz
	 J64sWCqtzi/+3JMIgsardXanygZETP7M3GlW7yk0TIbyMsaEQui+Nuo9Ds4NuZvRjyWYl
	 jP4PaOet7m/zGcQ3w43LLALR4fJENC+J31bzgCLLv7q6ZhNFR1U4rJe2mlVg7K2eyAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=QSNrIqqC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.112
Received: from sender5-pp-f112.zoho.com (sender5-pp-f112.zoho.com [165.173.182.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7CE606A32C;
	Fri,  4 Dec 2026 17:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=QSNrIqqC
ARC-Seal: i=1; a=rsa-sha256; t=1796406902; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=eVVwiN0AmrgnT4e9HjzFS9ZD0aUe/GO0UCLvnt/TnXdZey7hjPlJY+BRe9LyCRGrzC2o4iB19iIEgEzHqYYHU6ZwEUvnXqpR9CtNdSWcgNZo1JxN1O8pVQmKVe7fzelmXJBcCvlQYw+lNfAxij3i31H+RTPYTqdBruUByAvwPvs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796406902; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nAbJC1mdzy1jGT8OB+nvpv081UxU9a8ogu5elhCHZwU=; 
	b=BW6KKmyYYC6RIrjJSBgN6qSY23VSHOdnXNy+IUApRDaVeiwYCFtECMRAkPfxXtNmOauvGn8cJ1Jg/hzElh474i5RCbPBIcXKiiLy7FEcQWspxR0+zszELxuQVCgtv8JcjWO6QsCHiPuNIT7MT0xu30QWlynLRLi8GoKweBXhSFk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=QSNrIqqCcG/Mgp3GAlB190hByi4EbSJGFUTiUWDEfGkr0+FSJBGvpD0SiUG0fe+ykynRqBmXl0dWwGYBTAW4FL7UjyfwMU29o5xYzjCsrMB/Q/Nc3Ji/y45b560mKqzZTuhUX6DUE4a8LSQ0p20wPIWwvC31BzFH9aMYW8Pj420Ju4HSsXP0JzgVshDoWizW6Ee4LuPeP62Hgtm1rrm0rhc3QKYwP9cDETIfJFbkejZ+TyCqMSYoC6As0aGAJbwM1vfjJpNGykSdnyudPA4xLzYM5VfDJLB5mol0OJev3x/SZTNIMUNEC6L/fSMAq2C7+reI49b45fdJIMpDGUo/Vg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=nAbJC1mdzy1jGT8OB+nvpv081UxU9a8ogu5elhCHZwU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796406899415702.6472050598944;
	Fri, 4 Dec 2026 09:54:59 -0800 (PST)
Message-ID: <3e300b22948cc5a9c010180e036d432eb8531db1.camel@rong.moe>
Subject: Re: [PATCH 00/13] New Lenovo common WMI driver - tlmi
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Hans de Goede
	 <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>, "platform-driver-x86@vger.kernel.org"
	 <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <1ffaaa56-46b2-48a6-88b4-60a02e6d7dd8@app.fastmail.com>
References: <mpearson-lenovo@squebb.ca>
	 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
	 <43de629a47286b8681658ed4bf0e3cf09a74e3b1.camel@rong.moe>
	 <1ffaaa56-46b2-48a6-88b4-60a02e6d7dd8@app.fastmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:49:54 +0800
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

Hi Mark,

On Fri, 2026-12-04 at 09:42 -0500, Mark Pearson wrote:
> On Fri, Dec 4, 2026, at 8:19 AM, Rong Zhang wrote:
> > Hi Mark,
> >=20
> > Thanks for working on this.
> >=20
> > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> > > This series introduces support for a new Lenovo 'common WMI'
> > > implementation.
> > >=20
> > > The Thinkpad, Thinkstation and ThinkCenter FW teams have implemented =
new
> > > WMI methods for interfacing with the BIOS settings. This implementati=
on
> > > will be available for 2027 platforms and is intended to be common acr=
oss
> > > the business units.
> > >=20
> > > The new driver is called tlmi and can run alongside the existing
> > > think-lmi driver. Initially the BIOS's will support both interfaces.
> > >=20
> > > The first 5 patches in the series update the existing think-lmi drive=
r
> > > with changes that means it can share structures with the new tlmi
> > > driver. They also introduce fixes for issues I found when implementin=
g
> > > tlmi.
> > > The remaining patches introduce the new tlmi functionality. I've trie=
d
> > > to break them up into reviewable chunks.
> > >=20
> > > The tlmi driver for now offers the same functionality as think-lmi -
> > > with support for modifying BIOS settings and authentication options.
> > > It also introduces 'platform' settings and 'function' settings.
> > >=20
> > > During implementation I needed some functionality to be common betwee=
n
> > > modules. Using the wmi-helpers module seemed a good place for this, b=
ut
> > > please let me know if it's not suitable.
> > >=20
> > > Testing has been done on the X1 Carbon G14, ThinkCenter X Tower and
> > > Thinkstation P5 G2.
> > >=20
> > > Much of this implementation builds on the recommendations from Armin,
> > > Derek and Ilpo from the original RFC. Many thanks for the guidance.
> > >=20
> > > Mark Pearson (13):
> > >   platform/x86: lenovo: think-lmi: Convert name arrays to pointers
> > >   platform/x86: lenovo: think-lmi: Clean up attributes if not added t=
o
> > >     list
> > >   platform/x86: lenovo: think-lmi: cache current value at init
> > >   platform/x86: lenovo: think-lmi: store attributes as linked list
> > >   platform/x86: lenovo: tlmi: New tlmi driver for common WMI
> > >     implementation
> > >   platform/x86: lenovo: tlmi: Add BIOS attributes sysfs entries
> > >   platform/x86: lenovo: tlmi: Retrieve auth information
> > >   platform/x86: lenovo: Move TLMI helper functions into wmi-helpers
> > >   platform/x86: lenovo: tlmi: Add authentication sysfs entries
> > >   platform/x86: lenovo: tlmi: Add platform attribute support
> > >   platform/x86: lenovo: tlmi: Add function attributes support
> > >   platform/x86: lenovo: tlmi: Add method identifier
> > >   docs: ABI: sysfs-class-firmware-attributes: Update Lenovo sections
> >=20
> > Sashiko found quite a lot of issues in the series, so I am not going to
> > seriously review this series yet, in case you'd need to change the desi=
gn
> > a lot in the next revision.
> >=20
>=20
> Yeah....that's going to keep me busy. They didn't show up in my inbox so =
I had to go looking for them.
>=20
> I'd been running sashiko with a few tokens I managed to get through work =
and thought I had it at the stage where it was pretty clean (and I'd run ou=
t of tokens). Looks like some new things which is interesting.

I've been doing so, too. I always make stupid mistakes so my Sashiko
instance helps me get rid most of them before submitting.

My suggestion is to keep Sashiko up to date and choose an appropriate
model. What model did you use?

If you are using DeepSeek V4.1 Flash 1017, do not set effort to max.
Sashiko's prompts make it prone to overthink, and such overthink has a
potential to cause it to focus on minor issues rather than critical ones,
as well as making it very expensive :-/

If you are using a /chat/completions endpoint, please set
send_reasoning_content =3D true, or else the model will lose its mind
(literally, i.e., losing its chain of thought).

Note that some providers' /chat/completions endpoints return CoT in
another field called "reasoning", which is unsupported by
send_reasoning_content. In this case consider switching to api =3D
"responses".

Thanks,
Rong

>=20
> > That being said, I will glance at each patch and see if I have some
> > additional suggestions on the design.
> >=20
>=20
> Thanks - appreciate it - especially if I'm doing things incorrectly from =
a design perspective.
> This whole feature turned out to be more of a beast than I expected.
>=20
> Mark
