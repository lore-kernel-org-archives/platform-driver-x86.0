Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416882;
	b=nEGBtjFWaNfDlyhk2W63PoSL691GBzC3JFW5gE9n4jo5duJ3JbpY2tJ7oNnloQBJlJt/
	 tr7wuEO7OVC8L00eJoJrA72CYD22FS4UXefYkHv3L45AVbBp/uNwfpzBEoall0pkRKpfj
	 wjJ5YOjYHbrf5lle1PzwemTFcbw4ppfbd4J5EPKQUBKljRu6GTLM3AGzldSXUZUeqJwK5
	 y1zvzgnMD+wwhpjnysKo2Nc0QNC2rgJg5QVChgErNvHEANLcyJL/lYZcuZYlczRfyAwCd
	 6xkkNSRtahM5yLkyKhHYfMUtGqh8cazTq/WHRcI8d/3JMFAzDWZbjpZXq+MjeOv2CFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416882;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=/sqxVZs3LSPnJuIoIhlZnjlABmTmKTlaUJV7PwDbCRc=;
	b=ONsTCG3Y75vwmVxLRSDtzUAxf/bPPwifcp7vfrIHGixTFsdAylKRr8YzoV7r4U/DDgNJ
	 0vB3+EircgyFrPKZ/fUK2SF9bIQoFEVYF8Ap7QhpU7UkFZ6ZTYxu7K6uNeipnCCFwhBn/
	 ObONPOlfELo1/aRp5cGyxRli2qCkuTpPxbmk5+5AxTRW8D4TJyVNqdSU1vvzmx1hGKgP9
	 ZteyMNxvCs1WS4fbSyawCOwko+x8NNISB9YhVjLgF/o4Hf+oSDsNpEvBCbg/SZ6juXO5A
	 ldtUZvoKrwlRCcBRBqK/xNyUF8hJ8fkMVyTVFFla55QLN363+VB3kqafVBMh9P5ke7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DIelgsQ8;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB47606A680
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 20:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB47606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=DIelgsQ8
DKIM2-Signature:  i=1; m=1; t=1796416880;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:SlCoBHkwit/g/E2rZhlnVLjSwfR7
   7wEVrjuNt6iVTBniRYuADvd8qkGnFZEYg+WGJXguj/mFFD2ghc5tmpjGj0dz5bazzI3B49TD/DS
   XWObGBluBqTaWOb2UvAA5xm9ADrflgszMOvaV+8MepSWq9CoVsgSN+lcn1M5TIEyQALTsnOEfnP
   +iSzm/D//5LUdO85QkmTLVQdY3M64jcXIPp4VZlxUmy92iBE+9XbRZykWgoIkk8JOdf4bZssjgF
   7TOAsC7+LJT+O9Xk8MyMokPe0Au/tcY+Nxf3uxsPQRGFOMfxvaF/reX7THREVudpHFb83oBJQtL
   rYBssDPVmjoVOg==;
Message-Instance:  m=1;
 h=sha256:
   SFRvzf+q96LvgiiVr0CAv8pODo4poY/rx6CN+1A/o4w=:
   cKfZq0a0G73ukHzxysSitoLgmj4lE1NJyGqAh90q730=,
  sha512:
   6iJodLsQhz2DYuEpsTC+8SZGQmvjIniLx7XQVoVAuQJbfnRhs2wLopAqAOmSuekv5mZQIcfB6NG8Ds4jbtZH7w==:
   7o6HPB8eTYxR12jPvGfBumxpkXfAkmoGbKi7Pghb3m6Juhj+tvcImwe3bGMP7i0DlMNBwUct1iluKaRk15g0Ow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796416864; x=1797021664; i=w_armin@gmx.de;
	bh=/sqxVZs3LSPnJuIoIhlZnjlABmTmKTlaUJV7PwDbCRc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=DIelgsQ8mMVdT7ngSs7ETR0lRweKrHfpIS894fieUPCAAXZf3ntugGBkr0TFR92n
	 ddbopHMVqarPKR0aU2Q8RIp3qwjCW/UaXTpqdhNFC4moRXYkrXgnSqrnrR33Fu61n
	 M/29yMt3pygVGdPaz2DmPZalkHC7R50yrONJcsorjxZAPYqhdLtEi9GCD9ggLlGOp
	 smPBsMyld1+xybRL5ReU/29rqFC0p4/PmgFxOk1deyx019B3N/u9rCaZOihk0ZNW3
	 OSaURlChR6O9FwF9iWjb747ZUMSW/5daU7eRek2OIc5RQ40p93DlpEiXFXjX64EY8
	 0OBYDn/9jMMXfEQbSg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MIMbU-1xf3jn3Vqu-009ueR; Fri, 04
 Dec 2026 21:41:03 +0100
Message-ID: <89f8811d-e7ed-4c62-9e36-c31c00c7c1c9@gmx.de>
Date: Fri, 4 Dec 2026 21:41:01 +0100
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
Subject: Re: [PATCH v2 3/4] rust: wmi: add Driver trait, Adapter and implement
 RegistrationOps
To: Nick Dowsett <nick42d@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 platform-driver-x86@vger.kernel.org
References: <20261127-rust-wmi-v2-0-5bfafabd6a6e@gmail.com>
 <20261127-rust-wmi-v2-3-5bfafabd6a6e@gmail.com>
 <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>
 <DN7B2PKZDT3G.1I3G9XA75R5O0@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <DN7B2PKZDT3G.1I3G9XA75R5O0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gpj4GryxEKGosQZQyh9R80q+CoAZPlTs7blUaS6g3f9HNYCnotG
 v+ZJfN3uV0L/N2US5E6FJiS6tL3n2fD43nmbqs6VY84DlFsZF74v23NLWH1iRVxr9rqsqQK
 l3YhnkvpvPmPTI1e0Rlcl2c55hhWtbGr/LIaCPtvoKkiKnfRqYMRbCUL62xsDOuxKvVEfS6
 OTo9t2AozmwDj74VhUyzQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7hCMkZAMC/w=;Rc9sRtjHPI4WsOZo3VBZu6l9HDv
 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
 zFsieVkNA5BHsnnOeIHclnCW

Am 29.11.26 um 02:32 schrieb Nick Dowsett:
> Hi Armin,
>=20
> Thanks for taking a look.
>=20
>>> +// SAFETY: It's always valid to unregister a registered `wmi_driver`.
>>> +unsafe impl<T: Driver> driver::RegistrationOps for Adapter<T> {
>>> +    unsafe fn register(
>>> +        reg: &Opaque<Self::DriverType>,
>>> +        name: &'static CStr,
>>> +        module: &'static ThisModule,
>>> +    ) -> Result {
>>> +        // SAFETY:
>>> +        // - It's safe to set the fields of `wmi_driver` on initializ=
ation.
>>> +        // - All set fields meet the invariants of `wmi_driver`.
>>> +        unsafe {
>>> +            // SAFETY: `name` is valid for the static lifetime.
>>> +            (*reg.get()).driver.name =3D name.as_char_ptr();
>>
>> Hi,
>>
>> can drivers set driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS? If no =
then please
>> set it here is possible.
>>
>> Thanks,
>> Armin Wolf
>=20
> At the moment I didn't wrap `probe_type` from `driver.h` so drivers are
> not able to set this themselves. If I can confirm it's OK to use
> `PROBE_PREFER_ASYNCHRONOUS` for the reference Clevo driver are you OK if
> this is hardcoded here for now? If a future consumer of the binding has
> this requirement they could add a new associated const to `wmi::Driver`
> defaulting to 'prefer asynchronous' in line with the recommendation from
> the wmi subsystem docs.
>=20
> Cheers Nick
>=20

Hardcoding this is fine.

Thanks,
Armin Wolf

