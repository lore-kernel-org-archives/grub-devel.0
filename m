Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 480DAC8303F
	for <grub-devel@archiver.kernel.org>; Thu, 29 Aug 2024 11:06:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sjcyv-0002Y1-Ct; Thu, 29 Aug 2024 07:06:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rasmus.villemoes@prevas.dk>)
 id 1sjcyt-0002W8-1R
 for grub-devel@gnu.org; Thu, 29 Aug 2024 07:06:23 -0400
Received: from mail-db5eur02on2046.outbound.protection.outlook.com
 ([40.107.249.46] helo=EUR02-DB5-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rasmus.villemoes@prevas.dk>)
 id 1sjcyp-00084f-7Y
 for grub-devel@gnu.org; Thu, 29 Aug 2024 07:06:22 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r8SiDN5BdSS5F6Uz9nJCa27egWgYgP78igWJel6gDxd/s1kiW4hfEbQ7Q1hQbi131brNCIZODIe1Ai1o+Qgt58eLL23zLM2EpvHkMVb86SGDGDNPuZDNVvXLAqtQ8MaTd2VptqSlA4wrrkP2MnqiDs20pD9mjgS+2tHkKhZSxtzLxxbTVx1KZSGe5A679hGCCr+nj0ZR+ig/L6CJi1DjAspHzHgqzI2MUG77YEfqVwD6Z2Sq0sXWJqGvd8Nyj2SBPTo8mA6AQEdUtLVmW/eX/g34NqU7SKGEmXb8w6DLiOwLMb+d9DhQJwOemSuxESpzzDnW6/4Dl9fvc1noq0WVJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+jEpFFgphow7jDLP1QL2ZP2freAHeh4+EXCTawDKNsQ=;
 b=y2v/YpJSDkW64MNwusxf1SMr0lW7ri1vepJRogAVEoBUhXrOA/h5/HQdEDF0CZ/VBCVjnfxL3XPH+0wAPJ5bDUkEPyM1wcjApo+s1TCqD/cMAF6OKCziMuCWYPHdKLrZSbw3rDQZFD/dk5uYHj7rdTpeEpIrg8nc0Lk/ydb+DS3Q9FSbpk5gDMhNOcvoC9XZTPh/wpvauDgn/Eq3ES13Y0GgNEBm42KKJ1Omy6oBBaB9Ziscej59ZZHnSgSs2xgOh5lZS66w3WSr6EfmL7TPd+DEX4O/zzHR/IM9SqNApXlLjl3JWDgaCpOkeNm7oXDdJVykHDNXRz6l4rht6D07Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=prevas.dk; dmarc=pass action=none header.from=prevas.dk;
 dkim=pass header.d=prevas.dk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+jEpFFgphow7jDLP1QL2ZP2freAHeh4+EXCTawDKNsQ=;
 b=hy2eveS4c1eeGuIxqfKndNxzi1Q+Lkg7eRHaekeCZQ0Sjiq9/e/oatlYA8gvdWh8mRJ9nzN0mF+F3fCzSG2JsgIOrjBCNcpluNiPIqVSqTOqNr1jQpRqHOO2oGA8KwJewO4Xy+gRn4rOSSk8pCjj/05+DPowRnWe6WiTsSZusD0=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:45a::14)
 by DB9PR10MB7315.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:45d::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7897.28; Thu, 29 Aug
 2024 11:01:12 +0000
Received: from DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9fcc:5df3:197:6691]) by DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9fcc:5df3:197:6691%5]) with mapi id 15.20.7875.019; Thu, 29 Aug 2024
 11:01:11 +0000
To: grub-devel@gnu.org
Subject: [PATCH] kern/fs: honour file->read_hook in grub_fs_blocklist_read()
Date: Thu, 29 Aug 2024 13:01:02 +0200
Message-ID: <20240829110102.4062070-1-rasmus.villemoes@prevas.dk>
X-Mailer: git-send-email 2.46.0
X-ClientProxiedBy: BE1P281CA0292.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:8a::15) To DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:45a::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB9PR10MB7100:EE_|DB9PR10MB7315:EE_
X-MS-Office365-Filtering-Correlation-Id: 6046dc20-09a7-494b-e045-08dcc819e4b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|52116014|38350700014; 
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?sCl1LO9FyAuGYjxcUmi37xmG8J1WaKsFXpgmHyPrzWsKhoxPZirRpDv5TyAw?=
 =?us-ascii?Q?bwJsGn1B6EsZQ60l0SEc9RqPB6L75mwg/nQhDNm837KqxLc+NrimI5tDdbeM?=
 =?us-ascii?Q?h+JIT0uvrMRBG9Irhv5kgwwj4bRMZhK6+uk5wO20PTB/KIzYnI/mE+lIEBMe?=
 =?us-ascii?Q?JRkL8urhFhDjdCLwQeuafkbdoPLeWk4ecm9eFQHMhYDgTvzMfG6bc+4JO6Oh?=
 =?us-ascii?Q?BSDYNu8gHEv5rHcdmPzIcdOFDQKNmoIVw7tceoNEnzpIwLJHE/7PrxhxgsRX?=
 =?us-ascii?Q?iNsBDMaCgseqLXWWLGeY5shexlhAeqcnc6ZONJdjjv1y52ZqdO+pmkLo18Tj?=
 =?us-ascii?Q?h6ABL7z9sF9d8ZWeZYd7eqCNK1tVMR+x/KW3tvNMED6A5ZOgAJOU/ml8m7Tf?=
 =?us-ascii?Q?Zr1MOrve9TZ1Q9Rs1HL2hkrp2KTqYbHPRQLNXd8rFqhUr58EtmEr2XIs+FwG?=
 =?us-ascii?Q?0QZ2miYAKcA9ESltx38nSaIUcBMKN8W3EccyCg9hRBXsmhp+KXWIn2oYAcI5?=
 =?us-ascii?Q?/toqF+Axhj/huFWOwpDWOcxAUeSRM+zVcYwjNnkGR+tkrr8a4yoIGt79KhpF?=
 =?us-ascii?Q?+l2/8JeuyxwXsCJpIxpjVRZwF8/dPCrZc1eaOHrT7obFnFh+CNAiYO2Vetsf?=
 =?us-ascii?Q?s2ToXgOHgyoGRY9dLtusDcGnWqmscyd0MOQs5rivB68fuzKuhN9bAc72Hyme?=
 =?us-ascii?Q?t/4UtQQ6F1feuawo3AFVQDP2HQibIpqqFLbJ4RmB6raYbKQfvsxj7aOh0y9v?=
 =?us-ascii?Q?hlO0agMlRUaoGnRlCtq1z/apyoGvdgw7X+GkTssET16OPY3VWw5V1MTqUDuJ?=
 =?us-ascii?Q?MLyIRvZuN2MB/BAbWuAoyOlUD7OTuQMU0a4SFCQN747+wm8tt+NqY6BJ0NG4?=
 =?us-ascii?Q?705glJxGPIiGa5LPuD7IVEA6NMsWq1FdNtULaEsRBqp/6QvMbOwK1/v4DbdM?=
 =?us-ascii?Q?VOSuF4NdMkrGsjdFKQQkg/f1hkuNsfWvJWXV3vVrMOCOClfNesXDKh2dIzvE?=
 =?us-ascii?Q?Knt1Ptuk1d7qsDaPCCFpt35NRC5qx+jtYmPtub+d8ynD4Uk1Dsx/0iTDBICP?=
 =?us-ascii?Q?VrRgUTiGB3J63mT3AhBP3ldIzJNxpKh2R73ORBDUlGj63OSqftda1noQ8MW0?=
 =?us-ascii?Q?OUZM/uv6lkMinju4QedqzzOm1sd1BASzMkfF1YCdcPqK7JM7RNpLcOO4CtHZ?=
 =?us-ascii?Q?BapOXL6G3M/mBDjGJIzA5vBQQlXYBOo10wiK1TXe6pmgvW6VQevNHjHhJn0P?=
 =?us-ascii?Q?YFkiBK4k4TTfqhsiNWhHk67llquXLpmtvDN58mvAImcxmMyT/+xE3zaEhI96?=
 =?us-ascii?Q?gZrpoVCgfMb7pGs8pT2S3iJKmvmvJVHQjh+0i/uJolYIncO07wPgUcIYKo9i?=
 =?us-ascii?Q?l/oq3oM0v3/4p4Xlx2tAVjqCZBkqKFe4dPaES78B5TnG0S4NKQ=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(52116014)(38350700014); DIR:OUT;
 SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PqWl9eTmUv66iF/PF3M/d+5sfKurswRBOgGYZvlKiE/zd5i077E3wJFpxMlv?=
 =?us-ascii?Q?JzC3AIMlLrX0LVtpA+tCmVHAfB/c6/93sgdQ8Q3qFDy9CymrsuZlS/C+/cOi?=
 =?us-ascii?Q?86ctnV8ZRyPMp2RtLr5H9jx0fjRjA1YsYdxdLV8P1JSa41yIEccAwSB3Gaj2?=
 =?us-ascii?Q?JstIbj6q4iQeT0FNGikJFIJU8Xmp7vGOgqMbtZ04jM6Aen7nYcxXj86q0UF+?=
 =?us-ascii?Q?R6YR9l1pKRRqDr/eBn5Va3dMLqvZmQe+zIKmrSn0HD/UGNynSgYJGwQ7l37D?=
 =?us-ascii?Q?QeQjHWLU4Ipi47lMT8cT4oUreZpDuNNtaUrwD07EsZdVCB2Tn4S0BhcTlHPO?=
 =?us-ascii?Q?xE/yQSl/qA1675ZG3UGggLJT54mrS0DatudSZkcjwwhSkiw+6WaiAYrGriAU?=
 =?us-ascii?Q?jgju9b0qcC7pPUeVgGk2HpM5ppgjgGLMR83joUJ1Uf/pJIizw2caqD+eqXSA?=
 =?us-ascii?Q?WBOZj0YX93TXDGnO9G7z5OGuZxuW5TcIeOEtPWTiovSe/9l5XO/u1Ceag/It?=
 =?us-ascii?Q?ki8Q6Ga3p8xCpHI60cV1DzlBHdQLEltH4d9+HcCZM4vyLIK3B/gGCgcYvDuT?=
 =?us-ascii?Q?+JvPqFf7JjDORxReMcFIvXlFfzW8KKMiprNCgG581o44AvmR4e/13m3N/D5H?=
 =?us-ascii?Q?KPGVZoEtQK8EChsq5uPtR9SCfMIrGKc8GgLdxEBS7ejmMXUt2KmyObOAQfN6?=
 =?us-ascii?Q?d0/VgNGuN74rXAUPpJts71XneDqGM0rNRdsZmI24Ev/ev+KbQ4in2b1yzERY?=
 =?us-ascii?Q?31j0aL9vl4V+n0HX1S0nAa069+6+QWrzdbOYcNuqEw60Kpw5vZvNXxGLRQwm?=
 =?us-ascii?Q?cKIqAhjT/rFB612UG7ndtBKGXFmNO7ebI/XFeeEtDyndKSj0bpIzvMdhHl2r?=
 =?us-ascii?Q?wQJK0wKSTvm9TiKAVu0YFwRV73T+/FxQKX0fYDF66oFgwEB+2E0yqQhNMI7m?=
 =?us-ascii?Q?vlKR4ZtYAGe7t822NEwdYpzZg4eWE++/7WNZZoKgqZpBoaZn7Cl3942NHCXl?=
 =?us-ascii?Q?7eAyyg7T4sM9BVIWb6NE2nW73hYJmuLYICm2EyzzcGoYdgqRqp+QOl104r9x?=
 =?us-ascii?Q?uGEdl008xwTnHxHdWjoB9NbuavKE0G+GEU18VrTXOSoIGXwAWKxgwGFwHGd0?=
 =?us-ascii?Q?yDOmsP8Kplp2/z8vK40BXcoDsmg8EIo1rbKF+3IQJBd6WaOW6JSmSN/f3Wzt?=
 =?us-ascii?Q?HsGJxYrJJM0TQ3oyjLragUr/G0aKfGDsVlfssWw9zOn257zoLiewxCbnDeLa?=
 =?us-ascii?Q?Ohl/AfAVbDalJJxQ6GhW0oYTF23gHdyZKaXSflAkl9y6juVh4uBZF99JylcM?=
 =?us-ascii?Q?NeCVvF/MiEuKW/jtB/TPfOH3Zm7MEJMWzKVhYVdECjAO4/wt8RxE5kzqftGI?=
 =?us-ascii?Q?sH/jCQRgZKXWXfIh6nBxHnoAW4uX6ni1trDe2Dgx31TaHsBOQXHQqG5H0yUH?=
 =?us-ascii?Q?2LRX56pIoXF82aFXe5zqURjcY82vEZrn67NM88TVTyqGw1f9qDbNB/D3ewfl?=
 =?us-ascii?Q?Iqgq8waq3tIQFKrT9a6Zob2EkLd5HxmhQqrnGmMhGC7ixv9SDex8BeUtqvyK?=
 =?us-ascii?Q?GQ1HkB30hr03z6qHxedOSAEVi8g2KuR/AdQhHeyg1U+kigC53q0ODAykeMZ9?=
 =?us-ascii?Q?kw=3D=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: 6046dc20-09a7-494b-e045-08dcc819e4b8
X-MS-Exchange-CrossTenant-AuthSource: DB9PR10MB7100.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Aug 2024 11:01:11.8255 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n0dfG6wdyjLu7314ee4OVXlOBrHiAZnfx9NltqmpBk+vKdSn5uCNXMvj54tC1MFZ3fKHSDWJLZAYvYyzlZajlN8c4/cPvhZko+uaojUHCMo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7315
Received-SPF: pass client-ip=40.107.249.46;
 envelope-from=rasmus.villemoes@prevas.dk;
 helo=EUR02-DB5-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Rasmus Villemoes via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Rasmus Villemoes <rasmus.villemoes@prevas.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VW5saWtlIGZpbGVzIGFjY2Vzc2VkIHZpYSBhIG5vcm1hbCBmaWxlIHN5c3RlbSwgdGhlIGZpbGUt
PnJlYWRfaG9vayBpcwpub3QgaG9ub3VyZWQgd2hlbiB1c2luZyBibG9ja2xpc3Qgbm90YXRpb24u
CgpUaGlzIG1lYW5zIHRoYXQgd2hlbiB0cnlpbmcgdG8gdXNlIGEgZGVkaWNhdGVkLCAxS2lCLCBy
YXcgcGFydGl0aW9uCmZvciB0aGUgZW52aXJvbm1lbnQgYmxvY2sgYW5kIGhlbmNlIGRvZXMgc29t
ZXRoaW5nIGxpa2UKCiAgc2F2ZV9lbnYgLS1maWxlPShoZDAsZ3B0OSkwKzIgWCBZIFoKCnRoaXMg
ZmFpbHMgd2l0aCAic3BhcnNlIGZpbGUgbm90IGFsbG93ZWQiLCB3aGljaCBpcyByYXRoZXIgdW5l
eHBlY3RlZCwKYXMgSSd2ZSBleHBsaWNpdGx5IHNhaWQgZXhhY3RseSB3aGljaCBibG9ja3Mgc2hv
dWxkIGJlIHVzZWQuIEFkZGluZyBhCmxpdHRsZSBkZWJ1Z2dpbmcgcmV2ZWFscyB0aGF0IGdydWJf
ZmlsZV9zaXplIChmaWxlKSBpcyAxMDI0IGFzCmV4cGVjdGVkLCBidXQgdG90YWxfbGVuZ3RoIGlz
IDAsIHNpbXBseSBiZWNhdXNlIHRoZSBjYWxsYmFjayB3YXMgbmV2ZXIKaW52b2tlZCwgc28gYmxv
Y2tsaXN0cyBpcyBhbiBlbXB0eSBsaXN0LgoKRml4IHRoYXQgYnkgaG9ub3VyaW5nIHRoZSAtPnJl
YWRfaG9vayBzZXQgYnkgdGhlIGNhbGxlciwgYWxzbyB3aGVuIGEKImZpbGUiIGlzIHNwZWNpZmll
ZCB3aXRoIGJsb2NrbGlzdCBub3RhdGlvbi4KClNpZ25lZC1vZmYtYnk6IFJhc211cyBWaWxsZW1v
ZXMgPHJhc211cy52aWxsZW1vZXNAcHJldmFzLmRrPgotLS0KSSd2ZSB0cmllZCB0byBrZWVwIHRo
ZSBwYXRjaCBhdCBhIG1pbmltdW0sIGJ1dCBzaW5jZSB0aGUKZGlzay0+cmVhZF9ob29rIG5lZWRz
IHRvIGJlIGNsZWFyZWQgb24gYWxsIHJldHVybiBwYXRocywgaXQgc2VlbWVkIGEKbGl0dGxlIGVh
c2llciB0byBkcm9wIHRoZSAncmV0dXJuIC0xJyBhbmQgaW5zdGVhZCBzZXQgcmV0IGFuZCBicmVh
ay4KCkZvciByZWFkYWJpbGl0eSwgaXQgc2VlbWVkIGJlc3QgdG8gaW50cm9kdWNlIHRoZSBkaXNr
IGxvY2FsIHZhcmlhYmxlIHRvCmhvbGQgZmlsZS0+ZGV2aWNlLT5kaXNrLCBhbmQgdGhlbiB0aGVy
ZSdzIG5vIHBvaW50IGluIG5vdCBhbHNvIHVzaW5nCnRoYXQgaW4gdGhlIGdydWJfZGlza19yZWFk
KCkgY2FsbC4KCiBncnViLWNvcmUva2Vybi9mcy5jIHwgMTEgKysrKysrKysrLS0KIDEgZmlsZSBj
aGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2tlcm4vZnMuYyBiL2dydWItY29yZS9rZXJuL2ZzLmMKaW5kZXggN2FkMGFhZjRlLi43
OWYxYTc5N2MgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2ZzLmMKKysrIGIvZ3J1Yi1jb3Jl
L2tlcm4vZnMuYwpAQCAtMjE1LDEyICsyMTUsMTUgQEAgZ3J1Yl9mc19ibG9ja2xpc3RfcmVhZCAo
Z3J1Yl9maWxlX3QgZmlsZSwgY2hhciAqYnVmLCBncnViX3NpemVfdCBsZW4pCiAgIGdydWJfZGlz
a19hZGRyX3Qgc2VjdG9yOwogICBncnViX29mZl90IG9mZnNldDsKICAgZ3J1Yl9zc2l6ZV90IHJl
dCA9IDA7CisgIGdydWJfZGlza190IGRpc2sgPSBmaWxlLT5kZXZpY2UtPmRpc2s7CiAKICAgaWYg
KGxlbiA+IGZpbGUtPnNpemUgLSBmaWxlLT5vZmZzZXQpCiAgICAgbGVuID0gZmlsZS0+c2l6ZSAt
IGZpbGUtPm9mZnNldDsKIAogICBzZWN0b3IgPSAoZmlsZS0+b2Zmc2V0ID4+IEdSVUJfRElTS19T
RUNUT1JfQklUUyk7CiAgIG9mZnNldCA9IChmaWxlLT5vZmZzZXQgJiAoR1JVQl9ESVNLX1NFQ1RP
Ul9TSVpFIC0gMSkpOworICBkaXNrLT5yZWFkX2hvb2sgPSBmaWxlLT5yZWFkX2hvb2s7CisgIGRp
c2stPnJlYWRfaG9va19kYXRhID0gZmlsZS0+cmVhZF9ob29rX2RhdGE7CiAgIGZvciAocCA9IGZp
bGUtPmRhdGE7IHAtPmxlbmd0aCAmJiBsZW4gPiAwOyBwKyspCiAgICAgewogICAgICAgaWYgKHNl
Y3RvciA8IHAtPmxlbmd0aCkKQEAgLTIzMiw5ICsyMzUsMTIgQEAgZ3J1Yl9mc19ibG9ja2xpc3Rf
cmVhZCAoZ3J1Yl9maWxlX3QgZmlsZSwgY2hhciAqYnVmLCBncnViX3NpemVfdCBsZW4pCiAJICAg
ICAgID4+IEdSVUJfRElTS19TRUNUT1JfQklUUykgPiBwLT5sZW5ndGggLSBzZWN0b3IpCiAJICAg
IHNpemUgPSAoKHAtPmxlbmd0aCAtIHNlY3RvcikgPDwgR1JVQl9ESVNLX1NFQ1RPUl9CSVRTKSAt
IG9mZnNldDsKIAotCSAgaWYgKGdydWJfZGlza19yZWFkIChmaWxlLT5kZXZpY2UtPmRpc2ssIHAt
Pm9mZnNldCArIHNlY3Rvciwgb2Zmc2V0LAorCSAgaWYgKGdydWJfZGlza19yZWFkIChkaXNrLCBw
LT5vZmZzZXQgKyBzZWN0b3IsIG9mZnNldCwKIAkJCSAgICAgIHNpemUsIGJ1ZikgIT0gR1JVQl9F
UlJfTk9ORSkKLQkgICAgcmV0dXJuIC0xOworCSAgICB7CisJICAgICAgcmV0ID0gLTE7CisJICAg
ICAgYnJlYWs7CisJICAgIH0KIAogCSAgcmV0ICs9IHNpemU7CiAJICBsZW4gLT0gc2l6ZTsKQEAg
LTI0NCw2ICsyNTAsNyBAQCBncnViX2ZzX2Jsb2NrbGlzdF9yZWFkIChncnViX2ZpbGVfdCBmaWxl
LCBjaGFyICpidWYsIGdydWJfc2l6ZV90IGxlbikKICAgICAgIGVsc2UKIAlzZWN0b3IgLT0gcC0+
bGVuZ3RoOwogICAgIH0KKyAgZGlzay0+cmVhZF9ob29rID0gMDsKIAogICByZXR1cm4gcmV0Owog
fQotLSAKMi40Ni4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
