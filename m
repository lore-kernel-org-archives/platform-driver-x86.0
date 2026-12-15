Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356640;
	b=FQtOW69Dsg11b/2RcJCfXmk2hn5L5gRrX23JzNUTQdwA4mbsbDe9cEWwsb1hlxJA06lQ
	 /jNcP8V9j7kkjkXZbpBbICpm3nvdPSDTzJdAcfb1zcMBK5rATSojK0eYAm6tsQIcszLaD
	 rq8kL/6GEm4LJJd3OcsYl+iSwGw6pvJGdbB1afq3juyrZIc7wU1eV1tUe6JMVle//xjKM
	 B4JFdBYa2BLQXLEAdoXR7besZ4doiZS4T9+u4w+d56TXturlg9bQBkr4eMYwfmIMXdGZK
	 VWYMrvxGpw0NH05IvHqE+2JFj5n1/o2ryZ97BdNFLcQ32wNsvS4tx9fGayXGfMpHCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356640;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=H8sOieW4HbHyYOXFbHOaqv8J6qai5l5n3SE0MGdjuko=;
	b=I0DpnN1sme454J2/mQUY7ERLSr/2wBvherjjv7NUZu1fnTv3HShPJpX+93QnyiDYfU8k
	 UOkxHDX7yNl9A3EBeLELx02LRXDHA7I0Xubk+PtjctgI7CY+i7wjTceeh55mkkrZeaJYa
	 MLoCuhqOpEZCvJBWlLJSbRysc/pNEuUg9kHuOaK6YvJUDWuwYwY9S+fOtvZMXwsGEx/J5
	 KSJnaJhcAlDM1YLWojL0lQTjyV8YHlPkC4qUk6dsJgDtSerDfz3im7mPEmy8rh1lQcLJm
	 XlK/9M6DUoNNHwEA6aP6teUG5NbBihLNxVsiPNdzw04sUWnbp5bc4SSJVB07I58v/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ut3gzfTF;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40D6606A33A
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40D6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ut3gzfTF
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id dIlnxpKm74vCDdWZCxBGbi; Tue, 15 Dec 2026 17:43:59 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWZBxXQQ3XduOdWZCx6N8v; Tue, 15 Dec 2026 17:43:58 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b217c5e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=xNf9USuDAAAA:8
 a=nGYPxU5S1NsEpa-GCqcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=H8sOieW4HbHyYOXFbHOaqv8J6qai5l5n3SE0MGdjuko=; b=ut3gzfTF3FSwFY4kNuxysEgx59
	1UXHgqNGFrs1qnvMOxF+2L1LTkD2nylA/K/tU/KO8zTXATSgqNTlPx6F7gemMMtBSCg2GmX5lfxdY
	02FyMROK0ApJ0o4RSsv6RwEIyn/Ktp98Uhv69ETbU5NxPnYwLVwisO0enY0qfGlr2aCzjq9o/m58+
	pt4/jxKDOL8VReYP/mwaJ5MNHC54R7/BE2A8C2RzPw/kY9WJ1KSn6F405mzvHEgqahmDWCM0BSz5N
	Qexf+62YWVxkWb3xFA4ikyQLUDxHQk9pBhM+59YOW4ivCAf8yZXzj4qoWpP/dj6dMx8tXSLbZppH+
	INIRVryA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34662 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWZA-00000001Rtb-0QVp;
	Tue, 15 Dec 2026 23:13:56 +0530
Date: Tue, 15 Dec 2026 09:43:54 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v4] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
Message-ID: <50d2d7e7-a752-4940-87e3-b762b69aeae0@roeck-us.net>
References: <20261214050526.924043-1-emfox@debian.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214050526.924043-1-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWZA-00000001Rtb-0QVp
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34662
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 69
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOAaiQzEm5OsiyT+hHfz1h4X2zqaszOGncj3z91XdViT4R54eNCg5fm5Wh/ROQffe8dEuSwJnaDqiTP/wESt44zbZbziYZPOwo8Wrt1q1831o1Cmk1rC
 zc0C0H+c7iEVtmhyeSPqCYGklKxHbZXs8U1cEHJtsVd+Y1vk4BZJlUoeCNkw/iG5iuXaN6H6GlioT36zRML773jUBGe1Aj94/RDScunhp1XYOfi5n4stFbtx

On Mon, Dec 14, 2026 at 01:05:26PM +0800, Emfox Zhou wrote:
> The EC FAN 0x0b command sets a minimum fan speed; 0 restores the
> default.  Expose it as fan1_min, gated by the has_fan_min property
> added by the platform/surface patch (Message-ID:
> <20261213055006.1963587-1-emfox@debian.org>).
> 
> The EC keeps its own curve; reads return the last value written.
> FAN 0x17 has no response on the tested Surface Pro 8.  Values are
> clamped to 0..U16_MAX.
> 
> The EC cannot read the floor back; fan1_min returns the last value
> successfully written through the attribute, and is 0 until then.  The
> floor is cleared when the driver is unbound and re-applied after resume
> or hibernation restore.
> 
> Tested on a Surface Pro 8: writing 3000 reads back 3000; writing 0
> clears the request.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Applied.

Thanks,
Guenter
