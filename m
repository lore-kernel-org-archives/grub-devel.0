Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66681C61CE7
	for <grub-devel@archiver.kernel.org>; Sat,  7 Jun 2025 00:00:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uNgys-0000aA-Ni; Fri, 06 Jun 2025 20:00:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1uNfjB-0002LV-CA
 for grub-devel@gnu.org; Fri, 06 Jun 2025 18:39:57 -0400
Received: from jade.ndchost.com ([204.10.36.36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shaun.reitan@ndchost.com>)
 id 1uNfj7-0001TD-EB
 for grub-devel@gnu.org; Fri, 06 Jun 2025 18:39:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=ndchost.com
 ; s=default;
 h=Content-Type:MIME-Version:Reply-To:Message-Id:Date:Subject:To:
 From:Sender:Cc:Content-Transfer-Encoding:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=x/1SbWp/zPDpwXQV/MYDG1da7YvX4WLZ2xm7mYxPtMA=; b=OY4q9vLCaHTzj+Z7B9oWoejew/
 6dYffj77WzfhsbWKcklMejr6H/TiCgpKfwHUazFWe2Wy2Sz2zWmPzklasifMx4aL5BLpKAJ0f4+Qn
 fNAYoeD0mugBU1s5aMoQAvm2mfYB0pR+cYsojP8nMI10XjRqIflE3hyssS+kATjbSa4VPXqL4xgBy
 lJvJwWcWVZWyWwa3Dg/ApWnFipDkKGlAQtkU2nRZnKPW7mGp5VDKyG3svj90IHWLQUuSYCs9YQg9m
 DKtXMb65pFbnBkK9RABpyaCvjS2jPGWOCKtgDcvs3GJI36YV2yXeDfe0ED1M4w914eLdluEiOGIMy
 EpGBv80g==;
Received: from staff.ndchost.com ([204.10.36.76]:7375
 helo=[IPv6:::ffff:10.8.1.2])
 by jade.ndchost.com with esmtpsa (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.1)
 (envelope-from <shaun.reitan@ndchost.com>) id 1uNfiP-00000003Cn4-1g2O
 for grub-devel@gnu.org; Fri, 06 Jun 2025 15:39:07 -0700
From: "Shaun Reitan" <shaun.reitan@ndchost.com>
To: grub-devel@gnu.org
Subject: QEMU and Grub.
Date: Fri, 06 Jun 2025 22:39:07 +0000
Message-Id: <eme45c44a9-e1b9-432c-8a50-88237cc7aa9f@1f37d83a.com>
User-Agent: eM_Client/10.3.1738.0
MIME-Version: 1.0
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - jade.ndchost.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - ndchost.com
X-Get-Message-Sender-Via: jade.ndchost.com: authenticated_id:
 shaun.reitan@ndchost.com
X-Authenticated-Sender: jade.ndchost.com: shaun.reitan@ndchost.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Received-SPF: pass client-ip=204.10.36.36;
 envelope-from=shaun.reitan@ndchost.com; helo=jade.ndchost.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 06 Jun 2025 20:00:07 -0400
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
Content-Type: multipart/mixed; boundary="===============2912775507340430337=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2912775507340430337==
Content-Type: multipart/alternative;
 boundary="------=_MB1A22EB8C-608B-4AA8-83B2-F0977BEA263A"

--------=_MB1A22EB8C-608B-4AA8-83B2-F0977BEA263A
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

I've asked this question in the past and just havn't been able to get an=20
answer with a solution, or if I can even do what I want to do so I'm=20
going to throw it out here again.

I have a QEMU/KVM environment with flat disk images, no partitioning, no=20
MBR, just a ext filesystem. These instances are not all the same and are=20
running different OS's (RHEL, Ubuntu, etc). I'm wanting to boot these=20
instances using grub, it's configs, and modules from the disk just the=20
way it would if grub was installed onto the disk. So far I've been=20
building grub images using grub-mkimage -O i386-pc -o grub.img biosdisk=20
ext2 normal -p '(hd0)/boot/grub' and using the -kernel option with QEMU.=20
  This does work but not always. There are some situations where i'm=20
seeing errors like this.

unaligned pointer 0x684355af
Aborted. Press any key to exit.

The reason I want to load grub, it's modules, and config from the disk=20
is that distributions like redhat have decided to create modules like=20
blscfg that are not part of grubs core and I need my grub image to load=20
those from the disk so that the instance boots correctly.

Can I do what I'm wanting to do? If so, how?  I don't want to have to=20
build a bunch of grub versions to match each OS.

--
Shaun Reitan



--------=_MB1A22EB8C-608B-4AA8-83B2-F0977BEA263A
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head>

<style id=3D"css_styles">=20
blockquote.cite { margin-left: 5px; margin-right: 0px; padding-left: 10px;=
 padding-right:0px; border-left: 1px solid #cccccc }
blockquote.cite2 {margin-left: 5px; margin-right: 0px; padding-left: 10px;=
 padding-right:0px; border-left: 1px solid #cccccc; margin-top: 3px; padding=
-top: 0px; }
a img { border: 0px; }
li[style=3D'text-align: center;'], li[style=3D'text-align: center; '], li[s=
tyle=3D'text-align: right;'], li[style=3D'text-align: right; '] {  list-sty=
le-position: inside;}
body { font-family: 'Segoe UI'; font-size: 12pt; }
.quote { margin-left: 1em; margin-right: 1em; border-left: 5px #ebebeb soli=
d; padding-left: 0.3em; }
a.em-mention[href] { text-decoration: none; color: inherit; border-radius:=
 3px; padding-left: 2px; padding-right: 2px; background-color: #e2e2e2; }
._em_placeholder {color: gray; border-bottom: 1px dotted lightblue;} ._em_p=
laceholder:before{color:gray; content: '{{ ';} ._em_placeholder:after{color=
:gray; content: ' }}';}

 </style>
</head>
<body>I've asked this question in the past and just havn't been able to get =
an answer with a solution, or if I can even do what I want to do so I'm go=
ing to throw it out here again.<div><br /></div><div>I have a QEMU/KVM envi=
ronment with flat disk images, no partitioning, no MBR, just a ext filesyst=
em. These instances are not all the same and are running different OS's (RH=
EL, Ubuntu, etc). I'm wanting to boot these instances using grub, it's conf=
igs, and modules from the disk just the way it would if grub was installed=
 onto the disk. So far I've been building grub images using grub-mkimage -O=
 i386-pc -o grub.img biosdisk ext2 normal -p '(hd0)/boot/grub' and using the =
-kernel option with QEMU.=C2=A0 This does work but not always. There are s=
ome situations where i'm seeing errors like this.<br /><br />unaligned poin=
ter 0x684355af
</div><div>Aborted. Press any key to exit.
</div><div><br /></div><div>The reason I want to load grub, it's modules, a=
nd config from the disk is that distributions like redhat have decided to c=
reate modules like blscfg that are not part of grubs core and I need my gru=
b image to load those from the disk so that the instance boots correctly.</=
div><div><br /></div><div>Can I do what I'm wanting to do? If so, how?=C2=
=A0 I don't want to have to build a bunch of grub versions to match each OS=
.</div><div><br /></div><div>--</div><div>Shaun Reitan</div><div><br /></di=
v><div><br /></div><div><div><br /></div></div></body></html>
--------=_MB1A22EB8C-608B-4AA8-83B2-F0977BEA263A--



--===============2912775507340430337==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2912775507340430337==--


