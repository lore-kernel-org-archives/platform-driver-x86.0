Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517608;
	b=ivFt7c85BvdEIgFw1NDh63P/lNzm+IBnvpZgXeuJACC69TlrRndR1vXIXXbtiD/qapBW
	 gPbBc6xCpRGqH8vY3GNo3xJZTMbh/eIhXA50P3NvmoPncrQRYRMXAWZvC7OdzITw74Cyy
	 EKgXWH7qgIaDEW+nhoboLYj+JLqet7BPHT1/0dTN6HD/aiE4OWfiDmq3rrAoTUEU0GqPV
	 M023pmjX8x+iQyXilTLUBV7YdL4n3qh+Y6egQQ1ONQ0/z31agIw/D+lNQHDXWtgF+rq7e
	 WIUsBldsRSkeEv/tLunkyWGejKvtqJsAw6YGvOhOqs7fiGSZoRZt72T6SiEJRhnRRlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517608;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=c9ehdcx3eyojZ9cJcKfVGyvmF6GNJdfm2ovO5rFrRjo=;
	b=VcOtHMiEwZPP8wmfMfDgq7C68xl5Jl8pjcFrX2TUUlsct6d6szeAbeul6EazVkP7Mf7z
	 uDtgAVicz+Lt2UpPHAEQDKwpwZeUpPZX0BKs0SEA2zLvAxz6CWFbbOz59BJ9F0yYP+AC5
	 p+zCLvOAU3BsOJDB7r68KypktsMWhYJKiyn2jEWyVJHa6nigi+oKidjriNq6B3AN8/VQn
	 M/W/1hyiykegeE+CU8Eb7AVV13oxBbY2HrXhmxSzxj7VRP0Kgxd5u6scwihiMPaY5tZu/
	 1NuOrOCTcPczkF/GYdVQ0r+NuQOP/lM/EZYXfWMgpRP2/qBJm9Kyn0mkZBI6QVDcs0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RYtupI5k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7647A606A323
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 14:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7647A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RYtupI5k
ARC-Seal: i=1; a=rsa-sha256; t=1797517601; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=futyG6yg4OvzsidD1ahG4NxTWfGJTbMsRG2RCoG2ZxKBk+b90mtNt3jU2nqVfCyZaZBBpZWdySOLSlQwVUIbuCyatY6fxQcutrejauwIAdyMC9yvzsxZEJQ3CtnL72in5iUIJR3rI0fjsCatgPQF81tdv47tSeR5WUv6pP48wz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797517601; h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=c9ehdcx3eyojZ9cJcKfVGyvmF6GNJdfm2ovO5rFrRjo=; 
	b=ElvGERDYT0eLLSYBD7H1gFq2uQ4N8+Y/4Ang9pEpG3SAk1absQN7tZuvpkQh1Xfa8VjqwuFOU1d6vi13Ck8X8mBGSkyimQjmC3uFgbG8NUQVuedGaqcAKtSTBDdUz6YQMDzx7EJqfZ9kOV5yISfZqhUiVGA+5akaZZNOqesGQh0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=RYtupI5kS4pfhBuioTYcyeZfbDE5qerBRnrF0Z0/79WEFUerJ6voY65Pk6RfXbWHMJvlORy8RLPcY3EzIhLLHYtffpUfweE85sZ04c2+Qb9r+yrveQTJYghuwkdgHwzZOFN+VBM2x2+Me/co56V1a5b+p2J1Kw131zKrRRfhA4yEV6J4zlxlZsE5rMvtJTQbaEU6wL9dqW9pzu170O2/w/e47AKYGnkaYgJgAm5yjyaHdUiS7itoOGT1/csoqoP0yp79mqV/VzjNIV95IkpQu/bU23IkEKozjs2TodkXffOMC3k52m6qzYIbxEhbMgooGBV7/zskw9YlciUT+Kzozw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=c9ehdcx3eyojZ9cJcKfVGyvmF6GNJdfm2ovO5rFrRjo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797517598685708.4959111601542;
	Thu, 17 Dec 2026 06:26:38 -0800 (PST)
Message-ID: <67225ba70efdefaffab74fea54a2380a465a371e.camel@rong.moe>
Subject: Re: [BUG] platform/x86: ideapad-laptop: MMIO PL1 stays at 15 W
 after balanced -> performance  on ThinkBook 14 G7+ IAH
From: Rong Zhang <i@rong.moe>
To: huxeon <3362883150@qq.com>, ikepanhc@gmail.com, 
	platform-driver-x86@vger.kernel.org
In-Reply-To: <tencent_9A2E89933F5F7556AE54F1CFE1843D954505@qq.com>
References: <tencent_9A2E89933F5F7556AE54F1CFE1843D954505@qq.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 22:21:30 +0800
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

Hi Hexeon,

On Mon, 2026-12-14 at 20:51 +0800, huxeon wrote:
> Hi,
>=20
> On my Lenovo ThinkBook, switching the ACPI platform profile from
> performance to balanced and back leaves the MMIO package power limits
> at their last balanced values. Is this expected on battery, or should
> switching back to performance cause firmware to reapply its policy?
>=20
> Hardware and software:
> - Lenovo ThinkBook 14 G7+ IAH (21TK), BIOS R6CN27WW
> - Intel Core Ultra 5 225H, Fedora, kernel 7.3.8-300.fc45.x86_64
> - Platform profile provider: ideapad-laptop
> - AC disconnected throughout the test; CPU EPP: balance_power
> - TuneD running with its ACPI plugin disabled. No direct RAPL writes
>   during this test. thermald 2.5.13 was inactive after reporting
>   "Adaptive policy couldn't create any zones" at boot.
>=20
> To reproduce, start on battery in the performance platform profile.
> Monitor /sys/firmware/acpi/platform_profile and constraint_{0,1}_power_li=
mit_uw
> under /sys/class/powercap/intel-rapl-mmio:0/. As root:
>=20
>   p=3D/sys/firmware/acpi/platform_profile
>   for mode in baseline balanced performance; do
>       if [ "$mode" !=3D baseline ]; then echo "$mode" > "$p"; fi
>       sleep 15
>       stress-ng --cpu 0 --cpu-method sqrt --timeout 40s
>   done
>=20
> Observed in a 1 Hz trace (package power from MSR RAPL energy deltas):
>=20
>   Platform profile   MMIO PL1          MMIO PL2   Avg package power*
>   performance        85 W              80 W       13.6 W
>   balanced           8 W idle, 9-17 W  70 W       13.9 W
>   performance        15 W              70 W       13.8 W
>   * Last 10 seconds of each 40-second CPU load.
>=20
> MMIO PL1 was 8 W at the first one-second sample after selecting balanced.
> It was 15 W just before returning to performance and remained there for
> at least three minutes after the test. The profile read back as performan=
ce.
> MSR package PL1 stayed at 85 W. The workload did not show a material
> change in sustained package power in this battery test; I am reporting
> the persistent limit change, not a proven throughput regression.
>=20
> The driver uses DYTC_CMD_RESET for balanced and a different command for
> performance. Could you advise how to tell whether the performance command
> was accepted by firmware and whether a separate DPTF policy is expected
> to restore the limits? I can provide the full trace and test script.

Could you try emitting DYTC_FUNCTION_MMC(DYTC_MODE_BALANCE) after
DYTC_CMD_RESET()? IOW, make the else branch unconditional.

Thanks,
Rong

>=20
> Thanks!
>=20
>=20
