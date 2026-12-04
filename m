Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414969;
	b=ZNj68h0MYRXB764DPWQG+F9zutJTKwlRzWLB0vrRM3U36d3w7v/8tf3A5bbGl7p3QfhE
	 OaYcviPfFiTXjMaZyPlXG2Enn4QnqX5v6gF1HOvDv6OH2FyDvOuagCJ8pD4h6N/0iCNSd
	 kE+rDXhPrE1rMqD/qAqox9Vx9a1RQbAyNCnxGXJn8gaTO7BdPiFvhDZqPH7dYKEL/qzF6
	 TTK1miUi6by/JKvovwSlMqjcDX9Ko1s1SfmIfT9n1FJsfLsjCavfkzXIo++icz5teH79L
	 p2XYNVatZknQz1zBy88wnjDpkzlXIBZ4s3B2rAzJqR8diftu5o3ODwFtBUMSEzoclMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414969;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=aJ2UixFU+HQkBPcvr+Gc9/vyuTDNCpelIJf3h46eSA8=;
	b=UyRurOEMEzJKrG+i7EdFPD8M4CbbqC+rIBCjzrdyeGyJCCpvwmFrEXhMLWN+CplXq+d3
	 OpyJ+V1DhsPyWWPAZXlc/RLTz3rRNquN9Qb4FSp4axV7G/kipZjknnevHkJg9ysp0cyIk
	 26SIXKCjxL5/ioU5e+M93h3vlN3o9yfS6DNPnofYJJzXbZhPQYguJTL0vyuuqy4yuePeM
	 oB3nlYCJLmiVNhJVmUprFjyL33sFp/0PQ+SFKt8bPWA0jo93fxe0yVCkGC8rqVSPF4208
	 O0P+2mtDldECyEjOx+kn/pHM8B4cNkzXrGZvmLlE2kcauctNHmyl23rFKkcIqXEBJcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=O0TjvwZY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9C7606A322;
	Fri,  4 Dec 2026 20:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=O0TjvwZY
ARC-Seal: i=1; a=rsa-sha256; t=1796414961; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CwKZDW4AcuXV5IB9cTOucxv3MrCn/0B/W3iCXsB89iQCVhlCd0XDoQp2/D1S+Hd61WuEWYzaMR3DutsmRe9qzws4aO0rVSDx460yoehMF/+cNKxGyDqoOawwxE035iHsYvZMS0YE9eZKqB96RA+AK5nM2LvCzAlYV9OmvBczB2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796414961; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aJ2UixFU+HQkBPcvr+Gc9/vyuTDNCpelIJf3h46eSA8=; 
	b=Mqj3uyc13GaVAIqdGoOP796Ad+cThYRJ1qCrovGw6OYtSueAkh+ggotiXFtJqe9puY0S77ezXYSpYsNaHBzFjckAgsex2BeeV+WXpytzLlmumpnIDn1DJJ+XcIVrpdOyWmwN5FbLESV8SHlPSDoYPtFyE0qfu+QZwWCGx1IB7bQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=O0TjvwZYg0f9KkF0jREHDBb30a3IysufZbb/pEd7TLhzIOkJO5M2w55OudEcE2aKnayuW2U6vsT1VvMtpLl+5IAYlqJ28qPn+nj1aNDP7Sq2BTq4tkseyttDsh1pgHigJGoqhnDsYmnls3tkst31euIIv99Mm17tmIIJiTIgKNiFRWjxM8YUmV/qWRJEvrksDvdeJbPgoBPkW8z/yXzia+y2E3uBUFQEUvK7qUxxqRzU44hc3UvfUaivqIXM5tV8z3jiIBkJtMv2KaP/pPPtkievx6qfDezTuOUyf6zpHTEQowl4RHMpUPCR+fEjw2MZURwPdyaddQuL7vz56lNUxg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=aJ2UixFU+HQkBPcvr+Gc9/vyuTDNCpelIJf3h46eSA8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796414959568368.86682075446777;
	Fri, 4 Dec 2026 12:09:19 -0800 (PST)
Message-ID: <6e48579afce3cb07516f6e0679fdc9478259137a.camel@rong.moe>
Subject: Re: [PATCH 00/13] New Lenovo common WMI driver - tlmi
From: Rong Zhang <i@rong.moe>
To: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: "Derek J . Clark" <derekjohn.clark@gmail.com>, Hans de Goede
	 <hansg@kernel.org>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=
	 <ilpo.jarvinen@linux.intel.com>, "platform-driver-x86@vger.kernel.org"
	 <platform-driver-x86@vger.kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <8b92076a-7ed8-426e-9f8b-df8fe0881ae6@app.fastmail.com>
References: <mpearson-lenovo@squebb.ca>
		 <20261204022032.3074618-1-mpearson-lenovo@squebb.ca>
		 <43de629a47286b8681658ed4bf0e3cf09a74e3b1.camel@rong.moe>
		 <1ffaaa56-46b2-48a6-88b4-60a02e6d7dd8@app.fastmail.com>
		 <3e300b22948cc5a9c010180e036d432eb8531db1.camel@rong.moe>
		 <8b92076a-7ed8-426e-9f8b-df8fe0881ae6@app.fastmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:04:14 +0800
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

On Fri, 2026-12-04 at 13:22 -0500, Mark Pearson wrote:
> On Fri, Dec 4, 2026, at 12:49 PM, Rong Zhang wrote:
> > Hi Mark,
> >=20
> > On Fri, 2026-12-04 at 09:42 -0500, Mark Pearson wrote:
> > > On Fri, Dec 4, 2026, at 8:19 AM, Rong Zhang wrote:
> > > > Hi Mark,
> > > >=20
> > > > Thanks for working on this.
> > > >=20
> > > > On Thu, 2026-12-03 at 21:20 -0500, Mark Pearson wrote:
> > > > > This series introduces support for a new Lenovo 'common WMI'
> > > > > implementation.
> > > > >=20
> > > > > The Thinkpad, Thinkstation and ThinkCenter FW teams have implemen=
ted new
> > > > > WMI methods for interfacing with the BIOS settings. This implemen=
tation
> > > > > will be available for 2027 platforms and is intended to be common=
 across
> > > > > the business units.
> > > > >=20
> > > > > The new driver is called tlmi and can run alongside the existing
> > > > > think-lmi driver. Initially the BIOS's will support both interfac=
es.
> > > > >=20
> > > > > The first 5 patches in the series update the existing think-lmi d=
river
> > > > > with changes that means it can share structures with the new tlmi
> > > > > driver. They also introduce fixes for issues I found when impleme=
nting
> > > > > tlmi.
> > > > > The remaining patches introduce the new tlmi functionality. I've =
tried
> > > > > to break them up into reviewable chunks.
> > > > >=20
> > > > > The tlmi driver for now offers the same functionality as think-lm=
i -
> > > > > with support for modifying BIOS settings and authentication optio=
ns.
> > > > > It also introduces 'platform' settings and 'function' settings.
> > > > >=20
> > > > > During implementation I needed some functionality to be common be=
tween
> > > > > modules. Using the wmi-helpers module seemed a good place for thi=
s, but
> > > > > please let me know if it's not suitable.
> > > > >=20
> > > > > Testing has been done on the X1 Carbon G14, ThinkCenter X Tower a=
nd
> > > > > Thinkstation P5 G2.
> > > > >=20
> > > > > Much of this implementation builds on the recommendations from Ar=
min,
> > > > > Derek and Ilpo from the original RFC. Many thanks for the guidanc=
e.
> > > > >=20
> > > > > Mark Pearson (13):
> > > > >   platform/x86: lenovo: think-lmi: Convert name arrays to pointer=
s
> > > > >   platform/x86: lenovo: think-lmi: Clean up attributes if not add=
ed to
> > > > >     list
> > > > >   platform/x86: lenovo: think-lmi: cache current value at init
> > > > >   platform/x86: lenovo: think-lmi: store attributes as linked lis=
t
> > > > >   platform/x86: lenovo: tlmi: New tlmi driver for common WMI
> > > > >     implementation
> > > > >   platform/x86: lenovo: tlmi: Add BIOS attributes sysfs entries
> > > > >   platform/x86: lenovo: tlmi: Retrieve auth information
> > > > >   platform/x86: lenovo: Move TLMI helper functions into wmi-helpe=
rs
> > > > >   platform/x86: lenovo: tlmi: Add authentication sysfs entries
> > > > >   platform/x86: lenovo: tlmi: Add platform attribute support
> > > > >   platform/x86: lenovo: tlmi: Add function attributes support
> > > > >   platform/x86: lenovo: tlmi: Add method identifier
> > > > >   docs: ABI: sysfs-class-firmware-attributes: Update Lenovo secti=
ons
> > > >=20
> > > > Sashiko found quite a lot of issues in the series, so I am not goin=
g to
> > > > seriously review this series yet, in case you'd need to change the =
design
> > > > a lot in the next revision.
> > > >=20
> > >=20
> > > Yeah....that's going to keep me busy. They didn't show up in my inbox=
 so I had to go looking for them.
> > >=20
> > > I'd been running sashiko with a few tokens I managed to get through w=
ork and thought I had it at the stage where it was pretty clean (and I'd ru=
n out of tokens). Looks like some new things which is interesting.
> >=20
> > I've been doing so, too. I always make stupid mistakes so my Sashiko
> > instance helps me get rid most of them before submitting.
> >=20
> > My suggestion is to keep Sashiko up to date and choose an appropriate
> > model. What model did you use?
> >=20
> > If you are using DeepSeek V4.1 Flash 1017, do not set effort to max.
> > Sashiko's prompts make it prone to overthink, and such overthink has a
> > potential to cause it to focus on minor issues rather than critical one=
s,
> > as well as making it very expensive :-/
> >=20
> > If you are using a /chat/completions endpoint, please set
> > send_reasoning_content =3D true, or else the model will lose its mind
> > (literally, i.e., losing its chain of thought).
> >=20
> > Note that some providers' /chat/completions endpoints return CoT in
> > another field called "reasoning", which is unsupported by
> > send_reasoning_content. In this case consider switching to api =3D
> > "responses".
> >=20
> I haven't spent a lot time playing with it - I have been using it via cop=
ilot-cli (how Lenovo gives us a few tokens a month) and there I've been usi=
ng claude-sonnet-4.5.

AFAIK the model is quite outdated.

Also, Sashiko's CLI providers generally perform poorly, as models can't
use their special tokens for tool calls (i.e., how they were trained to
call tools), but have to read/generate JSONs for tool call from/to the
input/output (i.e., how they were trained to chat with humans). I believe
that's why you Sashiko instance didn't work well.

I'd suggest using an API provider of Sashiko for much better quality.

>=20
> Overall it's been quite helpful for ironing out a lot of things I've miss=
ed or done wrong. My main issue is that I don't get a lot of tokens a month=
 so I don't iterate much. I can burn thru all my allocation reviewing this =
13 patch series (someone else can do the maths...but yeah, it's not a lot).=
 Maybe I should pay for some myself but I've not gotten to that stage yet.
>=20
> I haven't really gone and tried any other models. On my todo list is to s=
ee what I can do locally (I'm fortunate enough to have access to some reall=
y quite nice HW....perks of the job) - but just haven't got to it. Maybe ov=
er the holidays, but realistically more likely next year.

I used to run Qwen3.8-Flash-Next locally to service my Sashiko instance=20
and it exceeded my expectations except for the speed (my HW isn't that
powerful after all). There should be better open-weight models available
since then.

>=20
> I'm totally OK if any reviewers ignore my patch series until I've dealt w=
ith Sashiko too, FWIW.
>=20
> Thanks for the tips. I did read the Sashiko guide (and a few blogs) but i=
t's quite tricky to figure out what is effective whilst not expensive etc.=
=C2=A0
>=20

Based on my experience, Sashiko doesn't need a super powerful model. A
less powerful but more efficient model is enough to find out outstanding
issues.=C2=A0After all, Sashiko is not a coding agent and does not require
superior coding skills.

After fixing the outstanding issues (it turns out I always make such
mistakes, lol) found by my local instance I will happily submit my
patches and leave undiscovered subtle issues to sashiko.dev.

> I'm not the biggest AI enthusiast (I lean slightly the other way) - but I=
 do recognise how it helps me write better code

Me neither. Most patches of mine were written by myself, as hacking the
kernel is very joyful to me, while sharing the joy with a coding agent
makes me less happy.

I tried agentic coding several times but coding agents usually couldn't
figure out a better design than mine. My workflow is to (re)design while
programming until I find a satisfying design (at which point the coding
work is also almost done), but LLMs prefer to design things first (with a
bad taste) and trap themselves into their faulty design!

I had a happy chat time :-),
Rong

>=20
> Mark
