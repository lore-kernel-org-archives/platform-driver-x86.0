Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798386342;
	b=21noN/+h8MtyRh7BCOu5UFflFJNy7+CQRgj5RnDnx4U1LuMDyG1EQ7PMDUgaVLulJ61X
	 AAFQ5m1GyPRpfVJHsvr1JLeX2QEYTU71BI5QsNXz7jo0N32shSjDybnXsJCUtSl8as768
	 2IpGdjVP9j0aXpIw5js5/6aCHgjuI9hxLY1t2miMzATIeWxQOmukopakyHPAx7n7d8NWk
	 PFBmplCkxy+OkFpmyQnrAnAi9DekHAG+qyzOnLG37EKlYmYbvJESlExDZbmgx3RXGY0ix
	 9RLpw/C9kfp1B4x4M2uPxXN9FOf/0kdM7dxIK+P1rxegPyk2kDEOmCQg1iiEYcsU4xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386342;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=mTuNNzAt41WhQZit7qrQw7beO2TeMA5r5j9QOzV54B8=;
	b=MPxUNSItaywoTAsD1VqioGpv+sWiPvZKQOp+yalwsrMQbMOUfLWkE1OmRQKDbUKDkZBJ
	 +lYA/QtevLonv9H/oTyhAZpafAY76pYzHqEEzBtpwpO/+hCP4OZhf+b47J95J468ty3AW
	 lPUHnJ8CdQRMQz26QSyXFuvfu9ELLfMx2/UuM4CqMJYrj0UYJvW5diSjdSqfuyj+tN/A8
	 otuUdABuC3iaugs2QKgvokP/nCEUl4M2SF2xUpjBUA1YQLgp+4KJjECZHcdYNh96L/Inh
	 ojXqoMcOskE5/llsj1yoYu53EnbI0V/9rWdIHjQxRnBzN+2VOJmRrcQCc4dyNQ8BB3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ugm36BUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.10
Received: from sender6-op-o10.zoho.com (sender6-op-o10.zoho.com [165.173.180.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A1E606A31A;
	Sun, 27 Dec 2026 15:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=Ugm36BUT
ARC-Seal: i=1; a=rsa-sha256; t=1798386329; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jQHp5zx3Ole3oDG0bvWJSq5Rvf6iZtyWE8iH/zHFgShC14PMZZdtrbsJlcrxAWQnN8Ec39vd9S5PHlbf64KNxnsKn9uVfoEv3wlWImA/1+BlExe0oi2pfvc7OTgG0GUEkeUwpOXyCDBGktRpLAPobQS6bi4RSmXLRR+tlJ2rD/c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798386329; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=mTuNNzAt41WhQZit7qrQw7beO2TeMA5r5j9QOzV54B8=; 
	b=UrvcQIsB1kuwzpDfgEDHsAce3by0xUyutxxJ90LlwDzlIXnPhEdJj1+KGv705snJN3WsGV5YGmuPLIwiVGGDL85ABKYhgo+RsldFSzS8nDzAp7/iNRODS2Uha4RxOlvRW4YUK4ejcMtvoY+3SFJvo0jA3wcH//hoNMcV49ngDVY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=Ugm36BUT8rfCP6M5ZwI3h2Oc5Vq7nRXbwvgk+Fk4XKNMm5ZyE9jKfe3s4R2xLc0QdYTFt6rNSO9TGBMzb5vtXKoJUkCMsdep6m3a7HZTt3WOj3LH9JhGhf6h5mwPaj3FCMvgxWC6I1NzE00/IQj8OMHEuW17tJbUhMwTLPGDI/A0qlzgtp+KJvuuWnAzKppmpmGI0IJcQY1OXsxSfa2ywqOPxK0MmpFKP2A0zcnZylrrk/9W299dxDmk96yKoufoSIeeGNJgAYgrKgL3Autw0oOtRlBoTx5LbjVVLaBd6b5DXNwXlCS+Y68lDfbo7LJrP8wOFmwZqd0uURRQ/cz88A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=mTuNNzAt41WhQZit7qrQw7beO2TeMA5r5j9QOzV54B8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179838632447757.567549255917015;
	Sun, 27 Dec 2026 07:45:24 -0800 (PST)
Message-ID: <87d13e262bde6f7c7390c55247a076197c4b1cad.camel@rong.moe>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Fix rfkill use-after-free
From: Rong Zhang <i@rong.moe>
To: Luo Qiu <luoqiu@kylinsec.com.cn>
Cc: "ilpo.jarvinen" <ilpo.jarvinen@linux.intel.com>, ikepanhc	
 <ikepanhc@gmail.com>, mpearson-lenovo <mpearson-lenovo@squebb.ca>, 
 "derekjohn.clark" <derekjohn.clark@gmail.com>, hansg <hansg@kernel.org>,
 platform-driver-x86	 <platform-driver-x86@vger.kernel.org>, linux-kernel	
 <linux-kernel@vger.kernel.org>
In-Reply-To: <DNVM00LZ5G9H.2P0IFXLXHLB1W@kylinsec.com.cn>
References: <C715C8240FC0D76B+20261226140252.21931-1-luoqiu@kylinsec.com.cn>
	 <179831309289.25444.16107490104447298046.b4-review@b4>
	 <DNVM00LZ5G9H.2P0IFXLXHLB1W@kylinsec.com.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 27 Dec 2026 23:40:09 +0800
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

Hi Luo,

On Sun, 2026-12-27 at 23:10 +0800, Luo Qiu wrote:
> On Sun Dec 27, 2026 at 3:24 AM CST, Rong Zhang wrote:
> > Hi Luo,
> >=20
> > Thanks for working on this.
> >=20
> > On Sat, 26 Dec 2026 22:02:52 +0800, Luo Qiu wrote:
> > > ideapad_register_rfkill() destroys the rfkill object when
> > > rfkill_register() fails, but leaves priv->rfk[dev] pointing to the fr=
eed
> > > memory. The caller ignores the error and ideapad_sync_rfk_state() can
> > > then pass the dangling pointer to rfkill_set_hw_state(). Probe cleanu=
p
> > > or driver removal can later pass the same pointer to rfkill_unregiste=
r()
> > > and call rfkill_destroy() a second time.
> > >=20
> > > Clear priv->rfk[dev] after rfkill_destroy() in the registration failu=
re
> > > path, and also clear it in ideapad_unregister_rfkill() so the unregis=
ter
> > > helper is idempotent.
> > >=20
> > > Fixes: 58ac7aa0c308 ("Add Lenovo ideapad driver")
> >=20
> > CC stable.
> >=20
> > With it fixed:
> >=20
> > Reviewed-by: Rong Zhang <i@rong.moe>
>=20
> Hi Rong,
> Thanks for the review. I've added Cc: stable@vger.kernel.org and carried
> your Reviewed-by tag in v2.
>=20
> v2: https://lore.kernel.org/all/9DB430A30105CB5F+20261227145520.10141-1-l=
uoqiu@kylinsec.com.cn/

Usually you don't need to reply to the previous revision to notify about
the new one as long as the latter reaches the maintainers, unless you
have extra opinions or explanations strongly related to the previous one.

Thanks,
Rong
