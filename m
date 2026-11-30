Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033329;
	b=x9K+6vcb+TdHMd25MENZj+cAA8GPk7Nct3AjEtRqldoJo0NIO1Cr7v2gQYos72msEshu
	 6kCCxgXm5sl6o2wdY3iyOcM5tJcMa5GVhB5sH+aOifnqkQKNh177lkS3M7tMLyQ4P6d16
	 KlYF+WXGJnG8EdddV0sI9aiqqr0wTlf2zI3XJNvdLpC4lPHOoZNopttnLFtNtXnfLdMWc
	 FqANdXhReFZMDkRnI7tmu6lYvymwvQfcbhLRvLZMWBk3yKYAP9cXaX8316jQEvfpjZC+4
	 CcyxYpoR+bfI4b98YB6MuwfJfpxTr2wJVtreRhWWnNQMK60OPuo7u+oEFqnr9MezWiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033329;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=LxMZSEZDRGUEo1yInIHm4fWHieGpjaqKI8FyPokKKS8=;
	b=rB6GUkcyCuhlb8f3WSGgQpsNAOYz8ZH1uNlWKGaPmyJtYl49Vi0maYSYPrPj/FB7LCGS
	 Qwtk8Tcy3wDqZqnt9b+fzGS3cA61ltkeEs1de6oMLBlN9Us5AUdQZyzFstiyXVZTunkna
	 EXqV9FAj83Nic3avzp/p9g7b3TZ7+CJWFRqtxC0ozXviviJb52QzkPXPHFm7ZidDMveMo
	 l04n5kx2Q7hlyhUCf/Ihbsfn19MjuvpHSBhJfHVvFL9SMQsZaDvOxzRqg+7FAXe+BMY26
	 Hfe+L2Dl0wib78PFvhafr3iv9QKkyz01fP0WjxosUk92TYeHem8mM9r5QCjfCtfX8HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mryi45Pm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.7
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010007.outbound.protection.outlook.com [52.103.33.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64200606A32D;
	Mon, 30 Nov 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64200606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=mryi45Pm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZRGO4OGaen6Eqv39UH1ZLgJ7qG9UbcEEi5xPLWASYxjrP19tU0BCdkyPDlmu+PrTaO3dbBiOmia6QtZq1futFUhLaToQdUJgV8gYmy97RC6XcPPUsbtX9+dk4fWASa/P6Y/swcgtk1ehg0SgM7xJnv4zC8FDsvpFsDf91tOMYQQP1ftapnyXaxNLzvU5P8fq4QvyOyjUzm+UtCWKpbHpLf0G0/OuGFTZxUBHmEY+XKI1RxJ0sssxzC5K8C0cmTzbFqswalUSY2vrqlwP4SrFtnyxWrLbqt3g+QKw1Vq9VKVLYozuTs3F/pCeG8fyKSo3WRjFMHem3n0V+bWpQ8HhQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LxMZSEZDRGUEo1yInIHm4fWHieGpjaqKI8FyPokKKS8=;
 b=BcRd7LdMDMJHKZEPmsVu5oATJT4Ir9tCW6ipOaVi3SUccfHoUeJH5rGDgmRd2jIn8holGdGBE9syV37K36PVP5AROOLMQ05Kvwsf+RELH7v0Igx6Tf6qRm/eXZfOGz6jZyWBIphf2CNCntH+7CnM/MHKh+D4LYfTAtcsDVRpKfjxGo649mmOXcPv9vHFBaFYE0S4pU8VDFJhr9GKKaRET8ppqYqQgkUTe6bzHfdj1cq7LW3iuP0NgxkwFdfY7/Yg/nrqTyXMWsDtKUrmKYJIw9Q5q1sStpkG6e9djWs+dDIbPnaw5rCart9E6FJZpVc6c5I4bhmwtGHUbUfMiLkIAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LxMZSEZDRGUEo1yInIHm4fWHieGpjaqKI8FyPokKKS8=;
 b=mryi45PmCAKspO4eb7hrvOh+7Zjp0S0R0ynJexGCz90gS3TFvVNTtijIzoGexxR21JPzajsuWXTZDVExlECYAZLQy79G9v7dPsMtBgqWTO//0Y+aNjOoz3eka5BuYvS1uO/RY2Q30IwPhNTtUvi9rF3SbvaQyFtr1Ot8ccCbo9e9ANyF5wob6klA+3yrzIgKkZHpuhpRc87bsKy6IMFc83BDZVJ2JDcgwg0PlpBihyYt5BunOmGVQFVZalIuJ2XXsuLMNEZq4PAGOOLxwmsDEdA04Xb0Pp6ELLg95TP7AganMOiLoyCfCq4LQZOyYVpClJU3gOoMASvnZNnHIKjo4Q==
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
 by VI0P192MB3472.EURP192.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 30 Nov 2026
 10:08:47 +0000
Received: from PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e]) by PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
 ([fe80::4cd9:8fb1:a060:f39e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:08:47 +0000
From: Kennedy Cheskaki <kkituyi@hotmail.com>
To: linux-media@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kennedy Cheskaki <kkituyi@hotmail.com>
Subject: [PATCH 4/6] media: atomisp: Add Athesi RT80 sensors and 180-deg rotation quirk
Date: Mon, 30 Nov 2026 13:08:33 +0300
Message-ID:
 <PA1P192MB32607B7F0A37FD0E38020B31B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130100835.12189-1-kkituyi@hotmail.com>
References: <20261130100835.12189-1-kkituyi@hotmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JNAP275CA0063.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:4f::21)
 To PA1P192MB3260.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:503::7)
X-Microsoft-Original-Message-ID: <20261130100835.12189-2-kkituyi@hotmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: PA1P192MB3260:EE_|VI0P192MB3472:EE_
X-MS-PublicTrafficType: Email
client-request-id: d51130fa-a909-4881-8e51-068551626d46
request-id: db3c64a2-9869-4da0-bdc7-08df4ec9ec21
X-MS-Office365-Filtering-Correlation-Id: db3c64a2-9869-4da0-bdc7-08df4ec9ec21
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|4140399003|25010399006|260925184616899003|19110799012|24021099003|8060799015|5072599009|23021999003|15080799012|25031999004|41001999006|51005399006|40105399003|30101999006|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ULw4ld/o7f8BoptedD1CPZBbdAwvmLVcdHUGtSSconhxaCVDlzP1Y1vEABlP?=
 =?us-ascii?Q?egkhWm7U0cfestxOPYn0/9matx9DmMxML1tOTmya/APTLiYD/C2PGJnhTQz2?=
 =?us-ascii?Q?kU1yL/PEO/exqF+5U4eNSOz2nhwCfE7PE2HnK0Qzl5r0mRUq/0K7m6e+z70h?=
 =?us-ascii?Q?fyVQCUylNU7m6VRpd65zPZZqnAyk6p+9mt9ob4G9tff1I+DBH6LlNyeaOZEq?=
 =?us-ascii?Q?Y3Fqh44QYEQXYSFXCEHV4c6gBCIAtkfMSsZycYTjaMsjsMLtvrIvKfFZ3hxI?=
 =?us-ascii?Q?0Odzfay3vUhV4pf0BXTJ7PU3QhrUgXw7FecYSSUmIeLA9SRdIdIqONwX5I+1?=
 =?us-ascii?Q?n9x0TkAAG10K34IzxbSVBdI3lmiv+N6J7wr36OPwCrCK2pikEI+SaqChILeZ?=
 =?us-ascii?Q?iHgnH7KyzZwtZXGJw16bTm4gEcsPbkpV1rjDaEg7sasGvTtkGo7O0WPpsqUv?=
 =?us-ascii?Q?2t9H0LSKqgrziKnA/xYjJSQKbRW6GNE2xzUoTOaxaOIfAq6LyoST0Tg7SZQu?=
 =?us-ascii?Q?89gP1en4PC4OwRNj0TUkCJ7Tr2XZWqcvUhYjZ+JR3Pl3CUx1Lr4UF6WK/NB6?=
 =?us-ascii?Q?kf5qxpL6vtvy1l7bzdyr+MxZper++fqONmUVIqr8U15oA+kJ2wrfp0sgXs2U?=
 =?us-ascii?Q?/V/qeGcPw4Xwp6vk8nNNdKHgvEcYh4ZXSqfNGWcWnxeIOQn1O8FMg92qtG2j?=
 =?us-ascii?Q?5IdE45rd2yFOuo2E3gYVJFRyWWKOCPJnGEm3rw75Hhk5/ZMrqkAXsquPSKz+?=
 =?us-ascii?Q?SrwiQ8qkIQF0tfFuMbbXYXQf8G4GJsOVorl2tKug4gEaIlSj6OrdzOma4vCq?=
 =?us-ascii?Q?LFtaDxp4C8VoaS9k0Cwmn/172OAgA9XsRdS/mgOrbR3Mk5PTqQXTXojvMkIo?=
 =?us-ascii?Q?nF8R0XQ1BNFE5wuuMDjEp4YD5s4/udz/QL5tc6uEX+j3yE5Es4pW7u5hng0W?=
 =?us-ascii?Q?Lfme5/FkvuXrj+53yj6fiZk6qZtUsjZ4Uf9I/venZSYjSOIhq3QO75wPd7jO?=
 =?us-ascii?Q?gnEGvRDYZrWez2Cwce+h8hbX7T4/36nxgXsbXo28bYYffagBiLjWqyQhXy0k?=
 =?us-ascii?Q?Kb8QnBak?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Rftqba3vq/oWyS9fvUZ3towLgoz/qWk6o9coFyEcPe7FMWnjpPIY3cUMHGNo?=
 =?us-ascii?Q?UredSlNvZtohJ3dMnfBMbhDfgdR0XgmWc3EmE2JlevGcBbx6A0PRR+xByLnu?=
 =?us-ascii?Q?2oI6WJznph1qtpApzHrUqL57tZI8rhXj9Chsw+qKeCyGmPtEK9VDzoPf7nwX?=
 =?us-ascii?Q?n2R/dSV6fbYR7JT2PDF+BUmSYzGTwan4U6eXRDykHUAiPcU63gWb27kqyAV/?=
 =?us-ascii?Q?t+6kml/t2JUsQHqu39RP8ga/sjizpAqmTk2Nvw6Rx5zK6tsG/zntNXNOTK5e?=
 =?us-ascii?Q?oWt72nQOq8jmiKgBEDJu5kU12cjfIQV5rXFc7APCHq6qb5FCrgLqMWpFFdRt?=
 =?us-ascii?Q?mriyvwwsqnZOocV8kTJjbb0clOF0fpsR3UXNMLv3yBBnSv0NSZmwOFlADv4l?=
 =?us-ascii?Q?5rDjK+SUlmInKCCQbkvgf3XyU8lY/JXWVwSAA/TG7dBw4qOUTcPM+wThGgZx?=
 =?us-ascii?Q?oVCHxpBRtU3BMVtTnK3IqnVSwmZLWPURphkqXzZ8/FwsE1kj3cpQfA0PZkRq?=
 =?us-ascii?Q?jtDifrJW8V96HD6hsaIUBqtaxEqhyA8k56m8VtO4OCOhRgwRG2AmHum4zM+B?=
 =?us-ascii?Q?p22yKKRxnsf9XyTV8LVmQIOAvJrl/oVt2231AojFTsNE7rE+UrdpxaP4pPUP?=
 =?us-ascii?Q?5eWSCqVNgSoJPVVTGQvvYWQFeWOnp+6NDkaMnJ1I3XewF2Rr0rhgwhiC5rmX?=
 =?us-ascii?Q?b7eoV/4Dn3QZ8UrH48Qyx4SiLYyVTVP+D5GmvNNJVXizpBYchSB8bRkFl5bh?=
 =?us-ascii?Q?7vawzpPP8X/PuSv5eTAcNDIgNpARIW87j7EmNP2hGvMg1CtyrIAVNbAHH7Vd?=
 =?us-ascii?Q?cnGmVKM8NPv9rHvl9iJJvMohN3RSbxH7hvvR6GJ9oH/RNXsKRv4piYfe2Nkz?=
 =?us-ascii?Q?VHQV8z2g4itj6I2sQ28kJCAnYwZ/xsikvjLUGra96hnRnSwv6QsALFfFP79f?=
 =?us-ascii?Q?UALLAWMKMdEEN/5lVqJstlcyGqCCLF/2kmozw8jDe5zFaRUX31xUGVWRG2HK?=
 =?us-ascii?Q?fQ0UXj7NwN7wU24VfWrPyfhAJThumMl5tGww6jjl5VeTpdrA5SHx89mZmy/9?=
 =?us-ascii?Q?c9VfKLGOqHJHiQql9h4mfK/jicu0DeqckcXzJqDIqrBkV9xl81YHqfQqX5op?=
 =?us-ascii?Q?RTAT9PFpADtCFUbN2L4kDzblFyTa2TZLhClGpqJIVnXQWWnj4Y+maXblxRtR?=
 =?us-ascii?Q?DWzx1Cg2LFNLZbHhQ2l+XhsDXP+oDNpL8PSG53je6rU425AHu33LnKbX1DAS?=
 =?us-ascii?Q?DWmI1V8vYr3KOIsTg419Bayym2R7VMAHxAim8dqA3hz2tfBWBmLtD1r27qC/?=
 =?us-ascii?Q?+mQPNd5TBZK3O5Y6Jyywj8B5o7yOVUWNZkWe2X8+cibYgpkhoY6wCuJWt85z?=
 =?us-ascii?Q?emB8TJzh+t2l0B+5Z2OslqlWD0mz?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: db3c64a2-9869-4da0-bdc7-08df4ec9ec21
X-MS-Exchange-CrossTenant-AuthSource: PA1P192MB3260.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:08:47.0317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P192MB3472

Register HIMX2051 and INT3477 in atomisp_sensor_configs and set
180-degree sensor rotation for INT3477 on the Athesi RT80 tablet.
Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
---
 drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c b/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
index cca91c6..07cbf06 100644
--- a/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
+++ b/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
@@ -360,6 +360,8 @@ static const struct acpi_device_id atomisp_sensor_configs[] = {
 	 * an i2c-client for the VCM, so it is disabled for now.
 	 */
 	ATOMISP_SENSOR_CONFIG("INT33BE", 2, false),	/* OV5693 */
+	ATOMISP_SENSOR_CONFIG("HIMX2051", 1, false),	/* HM2051 */
+	ATOMISP_SENSOR_CONFIG("INT3477", 4, false),	/* OV8858 */
 	{}
 };
 
@@ -411,7 +413,9 @@ static int atomisp_csi2_parse_sensor_fwnode(struct acpi_device *adev,
 		return ret;
 
 	sensor->mclkspeed = PMC_CLK_RATE_19_2MHZ;
-	sensor->rotation = 0;
+	sensor->rotation = (dmi_match(DMI_SYS_VENDOR, "ATHESI") &&
+			    dmi_match(DMI_PRODUCT_NAME, "ATHESI RT80") &&
+			    acpi_dev_hid_uid_match(adev, "INT3477", NULL)) ? 180 : 0;
 	sensor->orientation = (sensor->link == 1) ?
 		V4L2_FWNODE_ORIENTATION_BACK : V4L2_FWNODE_ORIENTATION_FRONT;
 
-- 
2.56.1

