Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292354;
	b=zhCNeI50XC8wmkIsLHH6CAigQuPv998g92QitTUp73m51OHHpJQeQsKsGR1Nuv3wMRC7
	 zV5l2KoubZ9FB3HFqy5Z1bkRE2u0UU8BEipApN3g/3kcy5uT4AdHC3J/I143LacpdkZ4v
	 3iOEzGVUXiNt6jVRyNgSnizUcznGhKs6XAF61xidAM50S053gjtRqizq+R1Sb6J+zheqn
	 FycsLCyPNU0BDYMLtjtDzrOz7BnGg5/k5HWR2RVCqC1bnzQgxEQhsGOo1J8S3+lNphs6s
	 x9cKr5ciZ0crAoKVr+rRKQ0Q1X3zIXNYxa+8pXsqBF/Tq6n1NABbhuZggSDkQa7hLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292354;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=KSssYylY2LbJuUT4dO8e7PnorG6K8xUhfIY7RGHTadA=;
	b=J1AfevXbXPpOtDQI9sgsdzynz4P3MNpqZknh50V4Z7QaaqvA1EZ0/RrlsBi1tQ6EQNbR
	 9ot80CtcIY+RsS9BDf9Xrd3OdrmMOfWcm6oRSLj0pWBh7zkhsIVAxCiS61oT0guq1ibrL
	 RMJSbWtF8mC/PK7WH72YjWu5KhjrJHWVRtW9NC54XLWFTzAI00V/UXsL6+ZFbACUFUCrJ
	 LrnWeLcg3KwCk3fq8gP71dO+r0htT3PrazpzopZ8JxAnjTZgEa1M1pTFnjAQpnC5OOydu
	 c1QFn+6wOECwn/AWtgz3AQ8ImuSEZp7M43mI1BwAlHx2qN4n36FSpufWC02eT0PsXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HAySS2Yu;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B0A606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 23:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=HAySS2Yu
DKIM2-Signature:  i=1; m=1; t=1797292351;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PHBsYXRmb3JtLWRyaXZlci14ODZAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:P6XKpT+F5rRJ3JxPRTBd4RSew6jZ
   9eAfcmdz0eVXJU7PAv3Gp2vuuXGPJCx2ZMIVnHw5NvAU8nxSnqPPIPuBVMrt5mrITS/fKY/Gvr4
   J8Jw2YjqDlulp6fM3ns/rfcC6ejHbtsCTHiOBQgwUUukf5lq5W6pbliSiwDWgd9FUs362vJakEK
   tk5XLvNCNAVRUSQl7rqd7DZhAByg8mgJK3ai/HLfDXDkIhSHJ2p6PumV7bgyGB/3yvNm91/xGgy
   X9cc6ok+VB6WVhcjWKyNU9+GSzUzN+Q58YeuSFz3D9BBcgjkv19XqBCIHQPMUyQsnaYEVrmTnCV
   6guoJ3Sumhn9fw==;
Message-Instance:  m=1;
 h=sha256:
   YOYe4H76H3QYMpHxmlxo8Apo+qE/mulM9Hk6t+vzKOA=:
   aE8RsL3ilMvD3ZuYgq0acdqhqie/X8d/dd56T34lq7I=,
  sha512:
   IJnCwX4bgZOBH6iLIH6kv43UZ4HdHkoBTbgJQ9C5iUprM38zx01O0VJuOuIhKggPp71EjX4LfGlwNgfFX1qNdg==:
   G53F4s7zrSu7H0lQIr75AEMO46dfJS6EgZ3RVNasjCRLLBl6AMTbauE5+xtVeqjDObiXhxD0KPSPlo7JBV9fwg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797292344; x=1797897144; i=w_armin@gmx.de;
	bh=KSssYylY2LbJuUT4dO8e7PnorG6K8xUhfIY7RGHTadA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=HAySS2Yu8DBMB8ofYP6hOlPmgeiEA1e8dHfV3rYfe2ZOPZFivN/WVnMrKYYYYTBX
	 9LDLtx2SAz6wq1Q5jlsoagB6wkjnUP+6SYAR6BLhgILJgRIkC69/AducmRv74grpm
	 IOzFvpxIOn55FiA0rSn6C61K5fKCpb9wxxb05GvTXaQdAZ7tMcPjsFIaNtsG4fMaH
	 WX+UAoAYB405unav6Pg18pkbFWSyQF1zrpDX0I5v38Amw4uKvzSZtYzMq9j+Z0Zy+
	 71YUpTxDy7k5yZYVa+k1sfVrEr8UiHzSZboIoNBByX5RLncchAOIP0NG5h546ewXo
	 40K5CqHfSphh/qE1Ug==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N5mGB-1ySfYi33Kl-017BdV; Tue, 15
 Dec 2026 00:52:24 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3] platform/x86: dell-privacy: Fix Kconfig dependencies
Date: Tue, 15 Dec 2026 00:51:35 +0100
Message-ID: <20261214235218.4842-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6ED2Vg3148ZQ5ISSE1zLT7bASJWoeGX2ygJq9hj+lEbRHfkLs6Z
 IDOi4n2LS0dPAfUP8wAGKbNXi7btsAGQKM92XbJ1sl1Vmaol3IqVhdKJ/jMlccQZG3BQ/mZ
 wJUdd634OTK7GYehVbfzYE6yJ6jldg7rnQYCadRMr+QnSKcUrwqw1askH6sXmSzFEtnim6I
 BvdCM9H/1SIK3d016L2gw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:etY6qAmfn1Q=;m3cZYMU/mYm2lriz1GE8Eyx4MCP
 pqk8wEFltjPOZclWQlycWF262TjHCTPu7440mAzSzwUHsTeWmF1IBU8sjfIemvkK14h3prs9J
 kL9wGDGiBRszlVYKpfIeSq2zmFA8y3JkDsr53Wk4N626H3bpGBpqzCRj1dWr+IlQPtBsXT77S
 a4BzqOZrsfr5Aw8KoPxe0lituqaac/u1C5ThBXr136YtBaTCLRXumTyfndK1z0SwyJkySP744
 qteAZhY1hcbp7SrT/EZ8U/p3taa1X5ffMXSSw7pyR91PqQhAnF3zCBEJSDG/6xACZWd0oTlkc
 CrYbOwS+Q+E3wbuWc6l2+sjNx36hg0tHFSbogpQfj5Mel9Bhq/LSjMaSj9RBTbXXRyAUUyc0m
 PLlZkeZHL41cAH3nXHQTAWd6CEhdOCQUmEMs5bCljCz+5XBq6uq61Ef+Cc0YY5UaOa/dfFRNy
 ppqIMgruY3OHRvuxwZew7Hx4iDzi4Dy0x6OQWGD4m5hZpWvCA0w3nqoJTsukft2vzzd4Mo7Xp
 RGtl9ydLpJ2tDGsD0RY+bxrDCZcZNnQzhM3ZsupTZt+LI4GZPVl6rG5R0gkAYqH6pcJQiue6f
 jIe+ah+rgZhYleYalyD4ZDCR7zx6puhwR/QnmaA7fbwrobBJTkvmz3dDpHlrjJ4wXapFWTDHe
 9qfAITS45izoicJGk96tkldk1lh2pdBV5hPyO9cWUxVtPflW0u6bqJxpD3lIfmAFtpQKFo5Ui
 vzwMPwp7o3sC/uILg8UN/HCM3yp9fctgc4lTvSzLKOur3lPZgBx02ow/7apg6gumMb89X4G70
 xb8vMxbAagmgUZ+MK5plfDrX4GmAfJ8GzdWslCcVurFnfuJxBlbgKuJHCEt1lCG1YaAYz5I1T
 oUXifO7GKY+olAVxEGWcbD/dHKmCFpqjKihCPfnytMIgmo45xM3U37WsWszp9OG/W3iahDMI5
 WE2euvFG6qz40em+T6x9hBkNEh9NuQUC6DNdF3+MtvvnH83EtQJ8y0zT8c2Uo2B/JqyllwZfC
 cRyqPrvXZQjlmhmhPHwj52fvW/ClDtCVuq4YMarwUOv4Dxgw42u+nk9TrOvD0sviXbPwZ+WAx
 B28rPsSS/vn+kXb5fX4YpdOolqtlxxfn4IerTBg+dzXHWvSwItxnZObt2EBF0bWEdzuFZ+JUv
 MUMpiAW2Fvslzo/k8xJRFcaztghX0roOOsaz0Vjarj0ev4Bpn1vb/pbVInltqWeTC7dA/EYRn
 tWb3hSASBKFXmJNqE+5Dscb1+aWsalpdM4Myzt56qUXwSmiQ6joRP0XomCcMeBNZMpuI8JNxK
 oiyIHm6ff6LemVw8GtJH3RSu8hEACLWt+R9MVzsIJqCkVhG9VTCc0nupUdGxuNAWuc4M7ovOp
 xEZIhvC9nUmNIt9vtsJmBD+fezrYe2NalozePRjB/Fflo19Z0pPliM6b81zhqrnlkyS2vd5pL
 ZOH75B+jOnjtg1xeUfITptp+A37udzcJT1AosV55BIT8FFNBpOrG6JUOWGuh1vVyAKihq3acp
 D4wNCBOmRy47XBl/4e8DgVMr7hZWSh26jrkmv6LPCsYVTA3Zk9yDI86QzpAyb57Emy24j9NkE
 hkGD8uvHH+63UtwPwJYPwVujnolMpqpD2yKDtCxO2h1URSYcNZ/TAxwNSBbSiLe9hAnlaq/ZW
 vuSDf987RWzW6S642LwreYXp2WMFibEp0O92TVfIY541V3N4nF7WLJMROBmeT5djUO/ndtwy9
 j6z8kC88h+z8l50oIZc6dMKOQ4HgzZ/FQxVtImS3zanTDwhkmFcwClZN2hZmYW/xbDjU1FK6w
 xH8er6Zyyl6YGUOmyW8q/5PJX8sEp7Z6gH8s1XFDvhXOKkrvQHBFvrcIpxHP6ULgxipq2n9l4
 FCkZY1c4iJUkMqYGWJFjJ4QUqn8cgdVj19kuZ8LjSo1P/I5/uIoAnnr0OWtx51hE8x5oS0MoF
 98/AEz4ybCNdfmGkxeQBrynp9lhNquyaMfW31JrOw0BaZcH+2/4pOiAOZkPDmTHOf/W1c90Fp
 EJ3LmZw5n96MXdMFnbAEPYHLBALof9K4ipNk5OysBhGrlgSa8gMx9yOB4ieyN9kC9ZHSDs0tx
 r+ldojlj4RWNx/Wo/QiKkuNUEdrks62Z+vkO+Sz8lk5d7y7QDoexJMNQOzQR2OPYsX1vVoqcT
 AoXFkorATAPOGc+w4VHpn4xlNMBqt+vN1fZGTwpDS7CV6hS7vh8P90zk5pPHLy1Ab1WpCYD++
 IOP7aVNM5jWx/q/Ar/BqNcKYhLf1U7FEVS6jJd4qd1eAS5TiGYaT6NmaESM8ctpxWiffSBdGX
 4cU25WDU/d895gEAlYpxGASrDaxK0n8ABk84DWSSDbxz3wez1mDJTTHRobSz7Jp/2ANM2pfpB
 U/JfVN6L5ljVnbpN7I52eW+KFIKWFvZv5Otp7Gj5LruN6XHbvhGuTQAKz9g1LTRvLYK7P5hlo
 G1ZOhDWX64OBshpcobktnWplxGV09gydgH1RjzBjOeFLp2RRXUfNKFA59zdJLi+7y75oo6Ml8
 DBDw/OSOxyIc3nI4SGGHT01Bqst+7pDLPzF2zmmSEzM5HcVx1k1SHNeVb0wjyWtinUmBbSrb9
 kwyaajddHjUtY38aoeYRY/lnA1d3zuI9tIVTWLVDQ3NlIBZiQUccqh+7a6rx7YRkNJf5lr8FN
 OjQ7R49IGaOd3oiBcVJNgHixcMZarZFoRRrv5y9z29L2l1dbeXgH1IV0nP4mjmwTu7041VCFn
 hCmqU0D4KHtFZ42DQT5lrnPNM3kNqQi42bI2HVS8MvNQQ2T2j9MlweDdF3CZ4OfgRq4bwZa4z
 VtRc6CuqUYvSyXwovAPhkRvPNvcvSmxg2CQKn0G72momEEV5Cj9zWMy8OxE6N+RUlfq9eN80s
 lLmV8wdKFrwIam+GQIm4xOKW3CBcFOGAqz1kHHBIQAFq+TkkU8Ab36v87vc8PCqixImtVRpiL
 aEVaHRt9ytjdn13polfH+pKQbm6X/r+WfN2XS0D2dMjDhJGIsaxa4D1Fi3pIqabSv8Xp9e76X
 N4FYeYIEBuGO4BFyP5QWeK2TCcDBvimZ3tcyopgDkUa2YCJShVsebiw251xSWQzgwwTjkdGe0
 lzjY0bNx6+9pUuAnHrzP8ylbepdOeg8b2lLarhMPMrTfHWpITPQ2YXuGnd6zi6x0qIzmhoUZl
 +hJh5BAgvvAmPCtIX8xL/fOQvLvlpAXhn6pHUNHE9lGx3RN474E76XL5q4xuC/Z31D4BO4W0j
 oVkZpqx+VmvpjifPPy/aMzUEmIef9WLrmuvySnl2ac4cSjPVDPtx2jYMnLDmeEn/N6jUCHqOG
 GVIFozRTgqoczsIIRhI+u4eueSyPcT2RNqkBHYZxJ+wNha/S1nKv1dlNLUHWQO1CeheIBBwLB
 7uELrSlDyneVdRC8F95UqXgqmxNwEHSuYOzNNFaOGm9ydzRzlHYruHsciusDcDezz1w6AoN8c
 xeUnT2q1guEXlQFCHK6h1Ju6Kk8FUPWlujv69R0+Xie5M/DQaRcG51aOOeAygNhsPDTAsi/Ro
 DUy2b9ouhbm6HvMOSgefTpd4Pl9KCx1DMwj2sLFh/HsUbtpXLMwyGRZMenRQbzitMGsGoTq1M
 iVeb2mEqqHs6BgRq6TtRhYK5oMJXq1HuPRTNYUxMbtdytTKM4mYYbQoS88jzI3kM0qcUCblmA
 aJA2/QGyQ9j/Lp+il/jAFsi/OS1B5ty7yAFf2GIYq48AQ6lP4YY71xCEYHahcyhuhCLJUxCOI
 TuzIhW/kIuXxErfA4z6ovMju7AznQjNH4C6Xr/CMRzDriIFv5iNBiYZ5xaSnvWx/FQYSj0M9r
 gDmyco0rFnxGi6Nm4IHhsY/X0+o9lLp6hZGMaghqU3oYz6tTG5Ar/7vggY/Mc7yxUhmGjDCys
 YWsrH/UmS52JMveoO7qcWVLJ1Fo6+QLEryVSiL7G9bW/K08MvYLVwF84yYWv6QbcATFu4eQVc
 T0b2s09enI+JzhQ+LLAxpeHRB1dDbaeQdiPlhq3PQi+3fQpwEPOXk40ZUiU/Qn+zbUdQ049rX
 Vl83Zp76QHjn7NgbAmeqWf2uLR6hU7HIuLpKaUvalZbUjviIdvJ5yRKrkRbyWpajNO8PCtLeR
 I75ZG15bcywEOnvnt/0SeCjJHDQPvGctEeYlvMSh8D0hRn8bL5o5zRYTHcqY8Ev/yLP+E4Eax
 Rdzn7T9Fgb6bemCRmEPQ1Sd5TnAOoUxX2fZLsXcgIaLazVYjSgOFwZZFN4UkhfQ3Q4GEecI7g
 DiJ8ZgaF7TYlL5dN1HK75jgL0eHdR7bhVgmLAyYRnHNouep5HJ9Yvb1qnmO9ymvT6UqVF4VNz
 zxHmWD2gKBBZu59WqyU6Mc6OlHAWNzCl9Dp3pFsFFg8ZA4iyDP+e7WvNt9LB+8/O5tsgpnlAk
 porsTWH9hC9fOKk4862cx5olkLh7hZjqBnGXYOgcY2VEr/lzkJYwUyrDeDkNcINou68HiI29J
 BrIg+MRtvYcZjwCojMrpdSiZ5ekn8BdbksM+O3u14QCuxyEN+4NWplrxhFVJ8VW0vwHRgDouK
 IrPN2tRYL3E9SXd6s5DJmookXGOP6Wtg+NxnDBHuiOGsuCu/PBOrA5Q2EwQmGTp1+mSxRV6YU
 Z4bPbvsLhIHK0ZzuSBpiPLW76X0PzTm2TUhO5gct9TE0MQDK1KRgz+Pr06BotaYvWGN6s+xlp
 DyKmmVx6rgE/jBmy9OfTPwA0tW9MaZDyR1Ir7fPAn+GyRzkLt5WhKpmATTnuL1W8k7XMdxm+4
 JfyO1UM9C/oLN6cQMXgIj2/cO6Y+MDASyDMtcLX1/4yRvIsj3ajgf0U0rMu0ybc0bQpivdDYs
 /ZGqTThy5DKiX5iT25jC6oEh4x5W5/Hx/kgoqgBmHayCCZUv0mBYfdbQQ9PdDk4dMYSysmWpY
 1ljuFWsJ0QI6WTTCd5Xj3yWVPGSswLTc10DDwqIr3oDz1JRRhWFuzz9cRaYhZs3kThEwIKklD
 4504Ao4zhsdc/DxDqdc7xGvcuC5YzWWSGoMFQG/szimZltiWDFnTOZfD0yJMlrMuonqjnqWPu
 cpAtSqjoswPvbtoO2MUKveD15n+X6rT8J7JsRb3ct1uhl/5C4FXtUWaNQ9aJOMYMEeJ/hXh8X
 U2omCy4Twdnvis8Jxjzf1tSHuxXON9a83r80Js5AQ87mQWBpJkhVlH9+eRuO347sGFWbLX87c
 fNFa5ZS1HVorUxjGDDovG3UV+AKLtzlOTFZfzBlHa4b32kn8nQMnBiP7JKR52ZsMLptsot6lH
 hvqLT0Go1lPWrvPtIuCGcdef5aZNeCytUlBrwlraStYVuRYBWgQSs3/gbcgcEsCamrSh5plPe
 JwdlcsNq+9SLMcYa2k4Ck2Ro5UwvdzJ9x3rcOLPeUs112WL/a0bGm+Uy4Fd7wJ7e+2kjTOJQ7
 9AU9tUH09QmEuAxE/mt74/rzkrOczEt6JcqjhMHkbJsBfLthk1hDckY7YPDGUI6DclK5JmRHD
 HWvZgW5UPbbXwcTJImN9VLO4wnPwHEd0ApCpPVINc4udzx/Y6HE7k0AVkhjDLPoUA5zBo+FOL
 NdIu4azf6ndywa64QGtXCcz54LrqF5n/rLsqYXpurJCPJcBqBWvm6w03+6xzGyP9lsHu6NHAX
 v1DCIpeECyTN8+wbxTtaxxtatIhvLmPk4KxPFRzhDtUrAQaYYr3Y7IgG08xb1UanOrtyk5tda
 nzLIFwglKyL3cstLNXwn94vRCiMCUauUx7A7310YNCZoQms9JxPH1QJhgoQukqTBO5Cdi9FHH
 hBGj8d/VC8GOYSfrCzQBRgS+nJ8vLQrz1OoyIKzQbXEUfpPU/RM+VXCg0aaN1JOSsjsU5cimd
 C9/Jl/aAWBkKihwAHFqZPPFiJLe8ZhNenQeNItO7KSsxAQMxhZExLDMkmDFiZfdrjirMLEQWy
 VAONaAVKr5j7W0LapXlmIPULy7WPxAHuDjFx/ynHmwQuvrfpVD9ggJob7nm/b+JrIC9q8IUD8
 Hhq3S/dGb8YhoDSL91vQD3Fhfqt6RA9FU0KZ8l7RZvtQ6BV93twwjNSEXzy+dYLEP3FzqPseJ
 DDg6zdg5LdowefiVKMPbD0DvCgBye4RdisTtxcZhywqrIgpvYptuE0Ps71uug7Y1P3ev8T6F+
 MeoC7ABCkvIeB3d7Vg7ayUS15+u4LGjfhILwnPE6hL5PA9iVGdaAO/p6DLmjriLK8doanw18z
 YPFjOzjsqrG2ovliaT+o5SCbRsO1WxgLeLF5RziYzCHY3sLzSb9JOt4ARy4SWqONUHDdUq8Z5
 OveY6ib50rApMI+exK0NqBpZNibItUc2F6TXy7aWrh9YJMuQ47kHWhxKKzZs43mGiOgG2Pkd4
 9yVWlafCaUMJprzbaWCOYHQOQdkMr5Q3wm+sS/RsgojZhbE3xnuPCV0uEA3nVxHcobNnASts3
 8FCLaO6nadcumZqI+D1JHmcaWaPY0AwUae23WoxGg1F9QdnXlKG788HWuWvJnVZHhkAfX3mSv
 wep9vs7DAWr+YnGgVaAZZPFv3kcXhht+KMQpfLeCc9ix+ZZR5rdUxfrvvRkCN7q9A2VGhfsGp
 WJakhbmnhe/2lX3o+BqeCKjtdoVohCLTJbZe8EEsgKKr5hgIEFiwsveBPKLNVz1XmlMx/aE+y
 Bafhyd0g0hD/tMnD17Ozf6vsiD2xRvTHsN+6jo7lmFvzceBe+PyX2ZC7VVI43sRHVmbRoMuUt
 cUDm7st8FKopgJxlx2lU2SW/8Mpw1s55+Ot71on7xcvB4kXvE0QclS2iVRffozwbunF8lmm8Z
 tU9CMe3GFId2dgGJVbjxg/Pj0X7543XNphJRKajyIAnR7Bb+R1zfu8aFtPRRN7fWmWkpx0gea
 t5mSRYLV0Vs/qWfj74vRC+AxieLrQHVKt3Oyp8x/2LX1C+AN+mE6RKjawmuV9fCUSf6Fc+n8W
 sXQAgggZkveZ6zLlupTZ5g6i7KE0YzrUFk3mg3J19YecUFRtCnZwfk7j+tK1JJCCK9nmKDMv6
 g1YrROD3PV9aNGa3kNjBz2zuA9gOeO7PKpzckwsphwvyAWp+cO4ertNFv25I8lDm3ccZIlQQS
 0yuYw7DM1J8Lf6ud41np8OR44/DE1t4OYeLJmFCr2F7RleW3hvjGSeaKXe7UXUuljfDnOG3OK
 00TlIvAh6/EQzWOWrIp5NEZ5UuBRRs/0DWN6lXoeUzXI4k8Ofw/mT04RovpPFHSG78ozewZPq
 5KmHUkgU9QtTZXWUSnBBgCj1uN1mvW3cjyf16txUeGhfucpOD01LTrJG80l2JvV5Ah6mZY5MB
 nqQ8wb+yXMYsKVQERC8iN9UX1PVQP+MaoUFGpeDiWWAHSA==

The dell-wmi-privacy driver registers a LED class device, so
CONFIG_LEDS_CLASS needs to be reachable. Also select
CONFIG_LEDS_TRIGGERS to ensure that the trigger interface for
the audio-micmute trigger exists.

Fixes: 2cee4d0c82c0 ("platform/x86: remove obsolete calls to ledtrig_audio=
_get")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140907.TmmboDVr-lkp@=
intel.com/
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
Changes since v2:
- fix typo

Changes since v1:
- address review by sashiko
=2D--
 drivers/platform/x86/dell/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell=
/Kconfig
index 9f0016056d7e..03858d2329f0 100644
=2D-- a/drivers/platform/x86/dell/Kconfig
+++ b/drivers/platform/x86/dell/Kconfig
@@ -218,6 +218,8 @@ config DELL_WMI_PRIVACY
 	bool "Dell WMI Hardware Privacy Support"
 	depends on DELL_WMI
 	depends on ACPI_EC
+	depends on LEDS_CLASS =3D y || DELL_WMI =3D LEDS_CLASS
+	select LEDS_TRIGGERS
 	help
 	  This option adds integration with the "Dell Hardware Privacy"
 	  feature of Dell laptops to the dell-wmi driver.
=2D-=20
2.56.1

