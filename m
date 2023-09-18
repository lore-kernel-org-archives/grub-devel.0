Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0EFECD37B0
	for <grub-devel@archiver.kernel.org>; Mon, 18 Sep 2023 16:49:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qiHQj-0008Uy-GT; Mon, 18 Sep 2023 12:49:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GrabbenD@hotmail.com>)
 id 1qiHQi-0008UY-4w
 for grub-devel@gnu.org; Mon, 18 Sep 2023 12:49:00 -0400
Received: from mail-ve1eur01olkn0827.outbound.protection.outlook.com
 ([2a01:111:f400:fe1f::827]
 helo=EUR01-VE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GrabbenD@hotmail.com>)
 id 1qiHQg-0004mz-9d
 for grub-devel@gnu.org; Mon, 18 Sep 2023 12:48:59 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lO+Vfe+HN0rvVAUDxIDtt8amBXHwbAFR7Vrw9csb/iTzu2yPHhQW3p5cVeYQnwWgCq3ujMFmDELurE9BMq0XlG65pz1EmaI086ozIPJ+SgSl3Dfc0ZyludqtZfvppzBKZAtKljlAh+J4TRqycWlk1elYvinIMebWDlK9ydy6I79kicbtvE7hmYueXdKgsIRoBpw+WVti7tfQUgklHRGMRqe2RALMqSb/kQFg6VG0M/cpN5/vWAc8lN5fJLo1RNNXUmDABGxXwDEETGqv9+ahkpF1zkdKfZX6t7FveBC1eSnvs6EtkoEwQtwZqNgQPpQIsvFDgQoiPBkkR81T6V/eJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HISIX4ZuhUyHW0Y/Jnu1kz34lrUAcPoQ089O5eTEilM=;
 b=QN6mIEZEardhTIDyKTgSLmFFpXQDu4eKY/lHss5QmdRJ859NM+asqgK7ZiPKyPzteOSvl9YBXG+R1FpTsiL2afNWkqbMCCjNBzW7H95xLs3uOO5r+iTb3LAGG4mJSRAQu4X1oHiRBVN5QsK81OR/uvHistTJOzR87/qU7VmtmR4aq8a3BcvlFD1G5C3+5Ock+7xmQMjWVyaQylxZAGm0PmC5Tt75L0jo8HXdYNPgFULrBEsN4viKsJdRZ3AJDO+vPfQp2JAQepogivPK9K347pvmQM3iPTH/hUR+lpRk3i7KVBU9RqLVU5YXxT+B8kc+HxzqMyeo/DmAnZzhKeRSNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HISIX4ZuhUyHW0Y/Jnu1kz34lrUAcPoQ089O5eTEilM=;
 b=rE+01AQ/vL0UgD4qJ0IlCrnYNwWmv54LghvybjJAnUF7fRl2Ube8v9LQeITYvW6PbFjyYRFSd0Pc3QNxYTo4P+674oo7tj7i0dbTvyyXoMNQcMo1V2/Xfnn7JeEs/WM83d4rAXRgzalyWZRHestgR5moGri9kfh1zq0UdUzsd2rvvjCyfY03/3WblVj6HEN1DR5cdjzes+BISSLWIxrc0BPTu9bKAYHSTSZjX8LAnibtIVmLiJ6fTFbDeY8MBqNC5puCeyii6it+ZLomXexU9dsfJnhTpRjg+Cs3pBpK67U0ETXMupVfwOF7RZgG+9aT9wlhfBNd3p5ottvJgs8y9g==
Received: from PR3P189MB0986.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:2a::7) by
 DBBP189MB1273.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:1e8::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.6792.26; Mon, 18 Sep 2023 16:43:52 +0000
Received: from PR3P189MB0986.EURP189.PROD.OUTLOOK.COM
 ([fe80::b4d9:a106:1f75:2175]) by PR3P189MB0986.EURP189.PROD.OUTLOOK.COM
 ([fe80::b4d9:a106:1f75:2175%6]) with mapi id 15.20.6792.026; Mon, 18 Sep 2023
 16:43:52 +0000
From: Grabben D <GrabbenD@hotmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Ability to specify root directory with grub-mkconfig command?
Thread-Topic: Ability to specify root directory with grub-mkconfig command?
Thread-Index: AQHZ6k8eESvOsGSWN0+EDpz30nEo3A==
Date: Mon, 18 Sep 2023 16:43:52 +0000
Message-ID: <PR3P189MB0986CE47B7DEA53F7B752D12D4FBA@PR3P189MB0986.EURP189.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-exchange-messagesentrepresentingtype: 1
x-tmn: [+4E5oQLHOdob8rBUBKVB+XLF+7l8/CSL]
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PR3P189MB0986:EE_|DBBP189MB1273:EE_
x-ms-office365-filtering-correlation-id: 50a97b74-5a9e-4c10-6142-08dbb86670f4
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: zXOCfvMsnq5GCbFonHYnjfXSrektaP7v6GJ43q6YGKCfzMPvwGC4/81SCI9j4BHGYpq1X5/bachxPWJyqlzt5Wck1aEK4gXvoUi8TI4G2QfoiM7rFLh8MBPdIaEJkIXojc2wuXJVtLNNG9dlIf0jQrNTAfFub7qVqtXn53AXGWl08FmgKBX15QvjtFupUG84poo+RsOWk2mIJ8pqx+RdrMdvmQW8+P+yWmcUC5ZankPgqs76RyY4Yx/3ritjryuT7+tl5UlWtmETcK+jLx8uRU+gS2nFbqcgY+Pn05SvEwVQBrurpZumdNubaXgTRF1XONI/vQw7dtfboJybkKTgpG09vxDT1nVxQTuybcWnmpyjUOLKeESniWD5edaK6NPw9Ao+f1TBYGnnoN5ATJjIV76f0UKf2gpRDtrMc2rk+NVSgiIzMnjR6gBm3dvEtD/CIXt9KXkjy9X9vQHco1abzQuF+W7mcZejEnOkgRCMM1HGz7/mh5BBb35TtwPxJEs06FoLFdCqm5cnqcwpzMREnPTDQZ+i+JSA3+CoqeHMdp7CRPUGaSloAJcSS0SGlhzC
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?vtLEeshkKvjsRNrJMHPcDGxYKWaX/cRW4u2gfgmqbPT2LQrMnP1jpMr9Ci?=
 =?iso-8859-1?Q?p5eH7m7pYk8FWqgPI9lc2aKBOfXem85FVpUYyYEFNf6vZDknF5m1E3P9Ua?=
 =?iso-8859-1?Q?7SkRgNsXpFUds5i0Y7k9WXYa711BuNaL6AdbC6hqoKQM3YM8Z/ilJiC2IE?=
 =?iso-8859-1?Q?FmCgWq4iIhKfu5yLVU9DjPiZsB9iG5MBRG/ZvNEC0BiKM5s6ShKStOT2aM?=
 =?iso-8859-1?Q?vOJrLiCjozdZrXP2Dr6Lt2H24UufTHyE8a4RvE4K1EmVRoX33zduFnH+Cq?=
 =?iso-8859-1?Q?9ck1A+A7poTL9SBCKzcBTHHUAtnze+VynPY7GWKlsa9qdYSVz1DEKC2zZg?=
 =?iso-8859-1?Q?LwdzIymq/SwRJOBrr5qoQGRZUpMQAyhtCFiYZHfsg5Apx7omnTHlycrMN4?=
 =?iso-8859-1?Q?ef78MI/2HqYHs1DXwpMzmEkF5ldpCixEKoYpaaD7r4gUf6J9D0OSTQQaME?=
 =?iso-8859-1?Q?NHyIKwoKgV2u0sBXpLfw2EE9Hd++pWiIxV8b0497yX61yDpGv4xJtFBQPr?=
 =?iso-8859-1?Q?kGzEdEvZqXDYLAlKvJ/M2oaZUcMZlbtyfAyWE94OMl4+laqekfIaWu19qN?=
 =?iso-8859-1?Q?pDu4JEcgfgduUqvEWJIAX8ffnOqXqZSSoAy4OJRg3WkyC2E3znpRNoM2qr?=
 =?iso-8859-1?Q?OxKhziZQrpASQUe1xBkClJL1Wl0Lah7CDwbYonZn2m7Z1cMuCPgyr1zhKE?=
 =?iso-8859-1?Q?dE277a3nLsqNv0w3OHZ5UWE/XeEzDlpoYtt47qq4PT45T6IniaaIzOcuz0?=
 =?iso-8859-1?Q?JeqJzyK07ztqCNLQjmL6bjetnibXmH5vnQovorunsWsVbEFh2OP69ce0Em?=
 =?iso-8859-1?Q?O45eLMnlyQ4bnfMbswp9CgkL0STnnMRtXOJOQb2MHhqVi5e24dwQcDJiEV?=
 =?iso-8859-1?Q?d/6JFcyyUttcl9WI8e4/TjXk829mgV0nCpTdflWB14K/Wr5ICZO2BcjjPM?=
 =?iso-8859-1?Q?8oCCRxDEZL3JnDWc1W39QNyW/oCx0j/1y5o3KpPSvNKBIQtCdcK8bDSxbm?=
 =?iso-8859-1?Q?Lc7eJ3e6TicsNRJqc6NWZjt9Awe1P0QO2zzeVum3HsOMxpe8nAQHea9T++?=
 =?iso-8859-1?Q?mvD2ll/+xnErbxNv1lZt+QrARPckjqnzwxqL01m4XAHQQnel22Yd+piGrn?=
 =?iso-8859-1?Q?UYjABkXf7DHFgKBvrSAM9IDhIucS1y9QYZdzgObTszi2HYajyDFmhDjIG1?=
 =?iso-8859-1?Q?V9IF2OXMytqnBIdN4qnIpxezAGcKpPdDfs2zVxSBZCYy2CbJQsxQMbo7?=
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-4734-24-msonline-outlook-c54b5.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PR3P189MB0986.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 50a97b74-5a9e-4c10-6142-08dbb86670f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Sep 2023 16:43:52.4244 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1273
Received-SPF: pass client-ip=2a01:111:f400:fe1f::827;
 envelope-from=GrabbenD@hotmail.com;
 helo=EUR01-VE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============0698073026295170672=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0698073026295170672==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_PR3P189MB0986CE47B7DEA53F7B752D12D4FBAPR3P189MB0986EURP_"

--_000_PR3P189MB0986CE47B7DEA53F7B752D12D4FBAPR3P189MB0986EURP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

After successfully building a OSTree system to a dedicated disk which is mo=
unted in /mnt directory, the final rootfs looks like this:
  $ ls /mnt
  boot  ostree

Generating bootloader to /mnt/boot/efi works as intended:
  $ grub-install --target=3Dx86_64-efi --efi-directory=3D/mnt/boot/efi --re=
movable --boot-directory=3D/mnt/boot/efi/EFI --bootloader-id=3Darchlinux /d=
ev/sda1

However, generation of grub.cfg doesn't support switching root, because of =
this it generates boot entries which uses the disk of the parent system and=
 not /mnt:
  $ grub-mkconfig -o /mnt/boot/efi/EFI/grub/grub.cfg

Currently the only workaround is to mount: the OSTree system (/mnt/ostree/d=
eploy/archlinux/deploy/*), bootloader (/mnt/boot), device nodes from parent=
 (/dev /proc /sys) and use chroot to finalize generation of grub.cfg

Ability to use a different root as the reference point while generating gru=
b.cfg would be tremendously useful to build OSTree systems and even when re=
scuing a regular installation which has a broken bootloader.
Would love to hear what you guys think about this

Regards

--_000_PR3P189MB0986CE47B7DEA53F7B752D12D4FBAPR3P189MB0986EURP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof ContentPasted0">
After successfully building a OSTree system to a dedicated disk which is mo=
unted in /mnt directory, the final rootfs looks like this:
<div class=3D"ContentPasted0">&nbsp; $ ls /mnt</div>
<div class=3D"ContentPasted0">&nbsp; boot &nbsp;ostree</div>
<div><br class=3D"ContentPasted0">
</div>
<div class=3D"ContentPasted0">Generating bootloader to /mnt/boot/efi works =
as intended:</div>
<div class=3D"ContentPasted0">&nbsp; $ grub-install --target=3Dx86_64-efi -=
-efi-directory=3D/mnt/boot/efi --removable --boot-directory=3D/mnt/boot/efi=
/EFI --bootloader-id=3Darchlinux /dev/sda1</div>
<div><br class=3D"ContentPasted0">
</div>
<div class=3D"ContentPasted0">However, generation of grub.cfg doesn't suppo=
rt switching root, because of this it generates boot entries which uses the=
 disk of the parent system and not /mnt:</div>
<div class=3D"ContentPasted0">&nbsp; $ grub-mkconfig -o /mnt/boot/efi/EFI/g=
rub/grub.cfg</div>
<div><br class=3D"ContentPasted0">
</div>
<div class=3D"ContentPasted0">Currently the only workaround is to mount: th=
e OSTree system (/mnt/ostree/deploy/archlinux/deploy/*), bootloader (/mnt/b=
oot), device nodes from parent (/dev /proc /sys) and use chroot to finalize=
 generation of grub.cfg</div>
<div><br class=3D"ContentPasted0">
</div>
<div class=3D"ContentPasted0">Ability to use a different root as the refere=
nce point while generating grub.cfg would be tremendously useful to build O=
STree systems and even when rescuing a regular installation which has a bro=
ken bootloader.</div>
<div class=3D"ContentPasted0">Would love to hear what you guys think about =
this</div>
<div><br class=3D"ContentPasted0">
</div>
Regards<br>
</div>
</body>
</html>

--_000_PR3P189MB0986CE47B7DEA53F7B752D12D4FBAPR3P189MB0986EURP_--


--===============0698073026295170672==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0698073026295170672==--

