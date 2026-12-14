Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278490;
	b=lVfSVuOx4L5HRisgVUVHsmXk5eHGwY0NO8/bpdE/Eivz+E42BxL6vIEWyrA6ZvnJEz2k
	 fif4hvAskjD145qTr+ZgmSumo0PNSyjhUW4Vaum7xeGwAq1w6MNwRjHZeTpHDWMt64UYM
	 vw4N1DpwzkBVf+MNw24lGNUH2S3hems+70wwISfoU7qkhE9dEqPG085zDMfVWLArVSgfw
	 2omwemonal/jWmAshVGrFLP1fmiArAsuoh7v6zckxkR6HtmqSU10ToQgJGIw1TG8qqnvt
	 gpMnkN2lBHbKrYNDp5aYmkWdaqDNCSxSX5lOU4Q+boEzX3CJCMn1cBLSBGZBgLiCQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278490;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wc114Gnlmn5/P4Lh2lXT6lx1Gec3IOgCI+6AtSd6jdE=;
	b=x0jDDORHgow9h9SRO/uftKYaPXEYKJzDBqMYNB+Ck1t6bXeBur5ZFJF4bP8+JCWhUxia
	 Oj/ja+WDRTC2jDwKySbLR292FrfdJIe4uceMisCVqwL9EGU1BvDXbIBQSQN5/kq3f/ITT
	 wWU61IXe8fDZ7u7kHfWCqyuAecKGU7CDhgbXonviR2HqlpR1XW3l7TN1aJaAAbT8gIL19
	 mXnSf0/bEyJdgt4RgfwxyKfuM2wuUm8FL9Oqn0+dkgvaWSktqF7lWFnECLAOzpy05KjQ0
	 mn0JHrGibycybHBIQL2LglvC+QZhrLHveMrocbx1KxAXF/MxwmdnB6E0nGRKxnKW4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=pass smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=bvgDXh5M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2JkjBOKF;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845D5606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 20:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vdwaa.nl header.i=@vdwaa.nl header.a=rsa-sha256 header.s=fm2 header.b=bvgDXh5M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2JkjBOKF
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7789E7A04E2
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:01:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 14 Dec 2026 15:01:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vdwaa.nl; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797278487;
	 x=1797364887; bh=Wc114Gnlmn5/P4Lh2lXT6lx1Gec3IOgCI+6AtSd6jdE=; b=
	bvgDXh5MhRhdKrjhAkplHLBTo/J8wI+FPEoUkz7cYazMFG4aG4WNFLa9gq2fgXjk
	kdC3VKyBJIEyQpMXTkdk6rU1RpXsYSdVMrJYgvAyB7YWl9Z95Df2quMjmhHvZm9I
	o33cOIq0JgbyOMSMRINvBPlSANrBXRB02ffsYn5WJP2t/RLCJ/Qzk0koAUD0xpu7
	41zBnMLhkH71ytGfgp2KkNQbEQILV20Lm87CQ0pk69T8s5x1fyckrBkkqaMJbswr
	JnUudblXrKEpUB/Ph2eJMXf24y+VPc67jrpXPbW/rDzLR+fJVknWC76HRChskbpZ
	EV8bK0Ug53/kptKoLTkJuA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797278487; x=1797364887; bh=W
	c114Gnlmn5/P4Lh2lXT6lx1Gec3IOgCI+6AtSd6jdE=; b=2JkjBOKFCYeA30Gy2
	/yIAqcCcz+ej6RN1b3rb0He0Rw3Hix49HlxoAYN0XdgJAR2Itgx+NAvgZ2m70GU5
	ZZew53Q/g7U4eYzjBgonySFTou9y5KgxDYsXND4/zVer5OzK8BKy46U4SBPZP296
	eRnQmBEGl71jwh+Px1IjGK6gU/e2fKHu3pdhF+OP7bda9J0VRueQI4kk94sfY6XD
	u3OS6hdWZtS0MEAodqXiJL/g8ATwzTJDCeNX764m3KarSMZBVC0HsmksGjNA7d/R
	mw9Rdy1+GvvLnNHbW3htvtL8tZI8rnMgDshcreifHGDCPe3D+zizpk8SRfP6eliO
	dfnow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=vdwaa.nl a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797278487; d=vdwaa.nl;
	mf=PGplbGxlQHZkd2FhLm5sPg==;
	rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:Kfr+tbRBuzfU35wpEu1ig81+64Eb40dlVgU7tj0FCd0CgpS
	He0UINwnSELSVDsvAZPfWk4wdUD4ujnlWYCF0H4wDFP/nWU2jwxLtnBdMfEO5d6x
	p1ebVs3ZMIpOMPtKqvx4gkuAw4L7qX9TSqP4Evu8cwCZDnA62deudiQt7Vfz+bzh
	7xIxcvssCw8PaWWbHymfJ6mUyExrZqDSTRU9tJTD/icy+3QL4CG42hac/p78eCey
	DGzooJzAuudRLR0D0H0RiNCpby5j/OG7FoIdLAkEtOYwlC+fnpxkyOOQnpwwxbwr
	eSh1eVaDE5r/PsGTKED0CsFfAGxx/ECou8Zz/VQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Brytn+pcFzKeLYti2OO+Ms4LCRCqhMzJtx0/TNkeoXU=:RXLPI2T1bjClosP310Kjiw0T6Ns/F++c8/ZQq2g2Olc=;
X-ME-Sender: <xms:F0sgaxyd4FQYxpb0Igib-KO9iY35T84_h6a5kSa_85GtapuHKkr6Xg>
    <xme:F0sga4MhOrXH7ljSj7aaaLgdFx3emA7ca6cpWI82OfsB_sL7syuNykd6lgDaxEgXS
    WIOZDMfWMveoXX0BGf9x6-bV32wEWsfPqbMOxbDGfU0JvAfG5FjM2nE>
X-ME-Received: <xmr:F0sgaw9iwl7BdSbIRCSqXgiMIVV25jTN5I3RuNSlTj9a7tyASB_Px_xiu4Rb566SBK2fpS89sC-6zRdfTy5CzYd6eJv-GQ>
X-ME-Proxy-Cause: dmFkZTFyRKqkk1AJCU23tVg/qJoXz8qJl07HP9FxH+CEua164FNZlFRcLrLtGqwH24483u
    Tn6n5sWVC7ymTZswQuKoQ50VInwB1H0ZqNg6bI17j+C+qzQ75fyE0KRRjpDkrUFE2/vggS
    Hva5l8ZNPF3dXqMjYQb6WVF3p3Tm0QvdM9yfOl+ggbrM774S8xW5sYrzBjsx2DBSVftOpQ
    q8m/u/u9RheMs+zEH1nURbkR8ybEIwxQgQii5bxQuXCcHx3r7WbjqpcJQ416G8xif2Swin
    flQQjBWIxzEExXp/gkZl4PzNJU4SS2PKI1V5DLhgaCQ9UoKhOQWIH+li4Vk8WdHBm664JD
    R+uYamHAq6Lh/ldpxLU22YBLM2MZSraNXmwtFCuEP/BymoGB8WDkMW0qv8gEVy89pzG/D+
    W001P89tIKoA6ZksiX/DbakM+6hrlPi7GGPHT/VpzY9b2MHnZbgS4BlGvWVrIQ0Y8WHFkf
    vWRcF4vYweFXwT1pYOh3p0Y/avuckwyIBp/h9EtlB+CcRc/dyg21gcSQ98FeRy72gbhoui
    7oOFxWECTa2rechdN8+IgzUZrmGhC0jefMFH7U5xns/9AcdtTyFhuk/JvmWDP3/j+vjMZl
    k63KmkmMSYng6BLhE5XQAuznH09MJhGnq4EH30jpYah9XgFdbEgAMhNASSmQ
X-ME-Proxy: <xmx:F0sga4q7Js3sN_ddz9ETJvJa_vH5IoiYjRoWVQu3QNXfE7vp_QlgEg>
    <xmx:F0sgay7LWFYi7pDY4HtSptOBh-H2rjbzanlEPmoTasL0Kkfxk2QhzQ>
    <xmx:F0sga4PDbH6aqVKI7YRF4GadzQ3zXSK4CzQ2Pl4XaGMkf2uugJ7meQ>
    <xmx:F0sga0P6uXE4nvcH02ti_S_y-YZZ95ZRBw3MJVFOgdXiJK54E784eA>
    <xmx:F0sga3wByYB8tqiHMswVdKId6UyjUwWFCqRd9ulA67e7NZSG7wCLdmZn>
Feedback-ID: i2d0446dd:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <platform-driver-x86@vger.kernel.org>; Mon,
 14 Dec 2026 15:01:26 -0500 (EST)
Message-ID: <2cd80751-81b2-40f8-9548-a38f7e653359@vdwaa.nl>
Date: Mon, 14 Dec 2026 21:01:25 +0100
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] power: supply: surface_battery: report the UEFI
 battery limit
To: platform-driver-x86@vger.kernel.org
References: <20261214023745.1772069-1-emfox@debian.org>
Content-Language: en-US
From: Jelle van der Waa <jelle@vdwaa.nl>
Autocrypt: addr=jelle@vdwaa.nl; keydata=
 xsBNBE6QLAIBCAC3O6LmF+GKvOh7IV00TG+EKAQHAwjESnHGJOW58lKK7eAYn62ZM1uy0+6h
 yCMu5PD7+ND6U1gcgTTHYwNK8AaJt7yY4FRssgdcJk59uJBwROZtllotClJ893CuB6Wgr68b
 07gIRbENYrB8rEoGfpUG//8/ep7sY8PS03jnFb4ll6mPlUE2oQVdYOlXgF4f9qkkIi4SQeE2
 MTuERaOrDuUNDlroJ7Yfx3J/rL5Qjn578/TKCAxg0pns6VIA/P9spRGmLhT4zP+OxZXeSZme
 IxcwFdJJXHr4oGaZvqe1yHlMmKR98rrIfPWhkw2Ls/XIZIxf6prT0XyczbzBnC2y1JyNABEB
 AAHNIkplbGxlIHZhbiBkZXIgV2FhIDxqZWxsZUB2ZHdhYS5ubD7CwHsEEwECACUCGwMGCwkI
 BwMCBhUIAgkKCwQWAgMBAh4BAheABQJUX8WhAhkBAAoJEMBghjN8UHc+mFwH/jjN+Qob4O36
 YiieajRwVLGuYdUDt9Z655oQYU8V4qbWf2tjUtqTYXrxLnaY6xQoYouRz9yFbh9dIKZb67ir
 7AeVgCOtWVesGxAlGH6EY5JBZcsN0v0ScsivqQAv/Mv+4HK+XM57YlyRagD8tkprYskioWHg
 OwQfXAO6nlm4BJHWO9bHJUMgiGs7I190IKQG7iLBnJuGjsOFuy5KTLpnv+w7twmz0H+pkUPe
 jVHfJlJWdN4v1PigpgpjOR6ZepSIggMk7dHsa6GNLUOzi61yYVFe60+EGXhwyJIqSt56a4oR
 jMUcXaOugGr+JwC8Eq7Pg2+aFk+8fbe0oUzZJucHGnDOwE0ETpAsAgEIAK4Usb7B00WRxCZG
 HtM973F7V4OhOKv4kZKduxtu71bVUZsTuzn4h+m8guJ51uY/I2icUrN9gJG5aEzRqPuQi2L7
 KmZUjs3pscZWgUgiT8UZFDR6RuQ4k3CcWobsRCjYZdSblSZ8ccrLJE7xSbwKMXjAh2PEiaQT
 lS6wQbn6mHv4y3H9QVHs7+jXbmfHCxnVcwLqRmpuegSmezDaL5TlSc102voiXinhrWEZUvAB
 KDh6VuJ/60Y6zelCXVsEjRaApz90iXY1nifLhkHM8B2wG7Pum3V3X0Y0QTVD+z3EL1iq5mFu
 epKp//IOeeJN5iwHcRSJGy2s1oOzjRDyPv6v1AUAEQEAAcLAXwQYAQIACQUCTpAsAgIbDAAK
 CRDAYIYzfFB3PvDuB/0dI13hSYHW27c2Rq8BaGbIhXYYETtPD5B25/P1JJ5OQZkPmVq+vSHw
 uzUaDZHy3ZcwE+xFXzlkwXGdWos07JUGo74zV3HfeZxVEPv0HB9ACqQVU/JKjLZNj2SfhgzL
 4F+O4Zgdsf0YaZG09F5PbMvbhoCZLfAaKWz/4fLEfhrDJLhrphUyPDXosn0UxPkDv0iiixn4
 V+bEZ5/wd8dRWi58R/iND+gRGsBREm5SpzdhnsarwoX6YdsQ449379enDNUN7jV4C3Gkon2s
 VwI2ZZbS10cY8rFSAV/CJA2E9daRoz40DI0tgXgLBAVhy7y5HWZJsDZexU0HFKJfkDi7RUPj
In-Reply-To: <20261214023745.1772069-1-emfox@debian.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 03:37, Emfox Zhou wrote:
> The Surface UEFI battery limit is a firmware setting: when it is enabled
> the EC stops charging at 50%, when it is disabled it charges to 100%.  The
> setting can only be changed in UEFI setup; the OS cannot change it.

This is similar as on my Surface Go 2 that does not seem to have a SSAM 
but a ACPI PNP0C0A battery.
However it does have the same UEFI variable, so I am wondering if it is 
different from the single byte I have:

[jelle@surfacego ~]$ hexdump -C 
/sys/firmware/efi/efivars/BatteryLimitEnable-41d9f172-a9e9-4f9f-81a9-133e2d5902d4
00000000  07 00 00 00 01                                    |.....|
00000005

This would be interesting for comparison, if I ever get around to submit 
a driver for it.

> Read the enable flag once at probe and report the state as a read-only
> charge type: Long Life when enabled and Standard when disabled.  Do not
> advertise charge_types, which UPower would interpret as a writable charge
> threshold.  If the UEFI variable is absent or cannot be read, return
> -ENODATA from the property so the battery uevent is not failed.

It would still be useful for UPower to know that charge limits are set 
so it can be shown in the GNOME UI as charge status. So maybe we can 
teach UPower to ignore charge_types without write permission?

Greetings,

Jelle van der Waa
