Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417057;
	b=Dma4fYNB1+2oAE/mgzuvOm6mU9dUUHZTuI4l+L/0Nv8qi1wBuj8sRfS+boOP1qVirgM2
	 3ZqdK0qZToGDOtkOojKJDlPrDe7TP/A4PFG2DhcscxxCH4LCQnxOJU1F0pWpiTVyutgCI
	 Hz1pSaxqcii3LdFifQKDgkPJIBHJHk2XuBq9JCR+7uhyYijmn9z8ixHbvT9ibRmrptxJU
	 lfD+oxyPa4uBmmzcTdeSs5oNEfc3Vz1cIz0anenPNzBdmlC6xaPJotkMHv4EH5qhjx0NT
	 yDokoLGE8rSPL/EsiAxn2Zwe0BnBOjD0TKU+3L02jIxyI1vSxI6gutgc2uQpl1vEa4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417057;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gTZr1E+DoKPb3IUBK5j65NUJYB9U0DdfOem/FeP1eBU=;
	b=Lh0LMI22f2JqYHstE+skcvrlDtBbDFEdW8a4n7X5ViuJfhZNSVE+ckqhSdA/3uUX98X1
	 4fBonCW7WyzBpJ9CojetzGF1Jg6i/sWtIkooSKoQoh8m8pjkVBu/zNjLohrA0x7WR3BnN
	 JmzxoAFOJcWWKmHAcHjcCh/mJqM5VIRpPOfkxgKcMWm3kZKRJhMotDd9GD+32vgS461o+
	 V26++kIp3NyiTaZ/AtSPC2xBx6vCpqVr+GcSzF08J5INTEYE9HSWlkKu03spDO+TXzH0L
	 HgdLTC/h/jhZsEQCz4XNlFKsRRjXts834RSBTFgagTjQzqN4fxUM0kE6niMDfuHDUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nbqPg8Cl;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DC260A2628
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 20:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DC260A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nbqPg8Cl
DKIM2-Signature:  i=1; m=1; t=1796417054;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:rUQRTBIzpXOup/nCuqzf7Y+28q4o
   jWlDXCLC6UsfRApDVFFpicVS+RhgA2Q4Tb8i5Z+Q0IFzr+slbsZKRW086/YWmQJsAitjuSopr6C
   qZMpU/Arau85HZK/+J5Y1AGjMkIYeEkXC8yGfS406T69TOjrt66QC2Ag6ZyZkx7wbIcDf3KpTbR
   fwqw3Y0KxVEkrpeo9H72OZRMtC4koaGSy8PBmrq0ROYmZHr0qT9e3+kNMFbyIcZd2+2tTsM/gyn
   6YYYEECLhMP/GC48TDk2P0GycUDLnbmAYnI/GUSRqvl1Xdi+s5H1o25fBozrQGsAqUe2nzuCYv4
   xE5xEd9cr2j7vQ==;
Message-Instance:  m=1;
 h=sha256:
   16zz6ExbJ5Q1ZlS6y+ZkXOwfp/80yZZlhRPjRX97iy0=:
   zMN53cuWsFOsplks2dlQN/KXYcTKABli5gLDi8ghJEk=,
  sha512:
   t3Uqb7zjmF8PDI/sC8UQylfOveVTrrflPn1EgOvpyU9VLkwHhEge03BwmpYmDddrlE+Po49WE7iIUepXJ8bIuw==:
   VcXkUkZ+GSItf1nb3+YJ6R7qK4CAk/P0WkrNslvLnWNd2W1ndAUyWQULD9XIvLdCRTJ8La6I5iB/ULmV5QPhxQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796417043; x=1797021843; i=w_armin@gmx.de;
	bh=gTZr1E+DoKPb3IUBK5j65NUJYB9U0DdfOem/FeP1eBU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=nbqPg8Cl01UGDum+innrbrk6D26mKVGeocF2ksBJO2eHu8nuX/PLWKU3lnh02xHj
	 jODlpn22uP+y6aWwjKEW/LMdNrLhJHCNh7KiarIfU+so4pPCDw6KnijiQAoWpW64R
	 SaMbpF+NYxoMflmWcQBFIermIgKvZ95olt1NvANliQJcl8SS5ARX6ivnXOqdxMmm7
	 SI8w61URXYZNA32JVgdXI4PFdTU0HO9QJhwpZ5NlFB2ToGF9G+yMlnAarQiG7mAb+
	 6sBWSdkj+3vV0DOGF65RJzRNuYTV1Fb/TJowLXG7kDuhxjZCi8RYZRkYCs9Wf/VoN
	 dnrcSZopQvUiBqIqNg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MirjY-1y5dA70TPI-00aTwC; Fri, 04
 Dec 2026 21:44:03 +0100
Message-ID: <0ea7f228-9668-46e4-93b3-30b895cf08e9@gmx.de>
Date: Fri, 4 Dec 2026 21:44:01 +0100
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
Subject: Re: [PATCH v2 4/4] rust: wmi: add Buffer and Device::invoke_method()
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
 <20261127-rust-wmi-v2-4-5bfafabd6a6e@gmail.com>
 <f84eb81a-7072-4280-8731-7d1639f09cb8@gmx.de>
 <DN7D44I6DC6B.2NFTVC7KACBSD@gmail.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <DN7D44I6DC6B.2NFTVC7KACBSD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wQfxIlwdSVKVPGpCglQXxMC4pCKXKcV/YRfA6Iar1+RZhfoBuIB
 96Hp/c35CPJaApVCohLt9SxfPo5qEa0bV61NiMu/M0dUDIg6yVAzL1XxwtDCEsrEuNkq6Wz
 2iTf+PjE5laS1IfD8a4iY0Z5UxbzwDiRljIc/faysROsoODoN7njot4GXpeN3L41Hl4jVBB
 EODzsKgrm/9a90blU7e1g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BtExe82Abx4=;knFuhJwjoyK2XGQuq7cAU/BS0gB
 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
 FIANKt1dZT4Ou/KDTj6vJ03I

Am 29.11.26 um 04:08 schrieb Nick Dowsett:
> Hi Armin,
>=20
>>> +impl Deref for Buffer {
>>> +    type Target =3D [u8];
>>> +    #[inline]
>>> +    fn deref(&self) -> &[u8] {
>>> +        if self.0.length =3D=3D 0 {
>>> +            return &[];
>>> +        }
>>
>> Hi,
>>
>> this might not be necessary, because an empty WMI buffer from the subsy=
stem will
>> never contain NULL for .data, instead said field will be set to ZERO_SI=
ZE_PTR.
>=20
> Good to know - thanks! Would you be open to me adding a doc comment in C
> as part of this series to reflect this - or is it kind of implied alread=
y?
> I'm not super experienced in C.

Hi,

of course you can add a doc comment to document this, i didnt do it at=20
the start because i initial did not consider this a important detail.

>>> +impl Drop for Buffer {
>>> +    #[inline]
>>> +    fn drop(&mut self) {
>>> +        // SAFETY: By the type invariant, `self.0.data` is exclusivel=
y owned and
>>> +        // freeable with `kfree()`.
>>> +        unsafe { bindings::kfree(self.0.data) };
>>> +    }
>>
>> This is wrong for WMI buffers used as input for wmidev_invoke_method(),=
 because the data
>> might be statically allocated. I suggest that you keep struct wmi_buffe=
r internal and
>> instead return a KBox<[u8]> from invoke_method().
>>
>> IMHO struct wmi_buffer only exists because C does not define a standard=
 slice type,
>> so there is no reason for exposing struct wmi_buffer as a separate publ=
ic rust type.
>>
>> Thanks,
>> Armin Wolf
>=20
> Note that the Rust implementation of `invoke_method()` actually takes a =
Rust
> byte slice as input and converts it to a `struct wmi_buffer` internally,
> so the `wmi::Buffer` type here was just to be used for the allocated ret=
urn
> type case.
>=20
> It was my initial thinking to use KBox here, but some warnings from an L=
LM
> steered me away from this. From my own research, for regular Rust Box ty=
pes
> it can be a bit of a safety minefield to convert from C types (see
> https://doc.rust-lang.org/std/boxed/index.html#memory-layout) and I am
> unsure if KBox is in the same boat. I also couldn't see anywhere else in=
 the
> kernel where we construct a KBox from a C type either. So my preference
> for now is to keep this unless someone from R4L is able to advise otherw=
ise.
> If the naming is confusing because wmi_buffer is also used as input on C
> side - would you prefer this to be named BufferOwned?
>=20
> I agree that looked to be your intent so it would be very nice to return
> KBox in future if possible! I was a bit surpised there isn't a generic C
> slice type in the kernel btw and wmi has needed to define it itself.
>=20
> Cheers Nick
>=20

You are right, calling the type "Buffer" is fine. I agree that the R4L=20
guys should decide whether or not KBox is suitable here.

Thanks,
Armin Wolf

