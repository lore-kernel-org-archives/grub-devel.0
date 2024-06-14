Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF048C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 14:16:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI7ix-0000G0-Pk; Fri, 14 Jun 2024 10:16:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sI7iu-0000FY-Eb
 for grub-devel@gnu.org; Fri, 14 Jun 2024 10:16:12 -0400
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sI7ir-0002v4-N4
 for grub-devel@gnu.org; Fri, 14 Jun 2024 10:16:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718374564; x=1718979364; i=scdbackup@gmx.net;
 bh=42utzrSw9uRGrO/PS4ceiNaDKC9uDPmz/ZRoUqCpUm4=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Message-Id:
 cc:content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Z8r4n9IV7zf8ctv+O4hjWrgbI4SRuO4lMgjHUw+dj/aNRWfV8v/3D+9oVtkaoBdo
 fi5HYwczxQKUWhjezaPIWDcGFX4GWAE1TFth7mtZ+bFP8gOm24/4A97yo+QRZasob
 v8MPq9VzEvDLiF9Gj1AIV1Qa0ZuRvyhP8mPlZtys5nRJD79f3BYpB+Hn3DpJAaqNF
 bN8zPXmaUtTAFEyrSsyMQgMyJ1Y/Lo6t2SzCagWIAA6ss0khrbG8DaOtTHQrebnk3
 qrMeb53ih041p+159yNWjM/JS3m8em2ZMqcCFc/9tObs+KK3ki8WCW+m3VYsOpXJY
 uywhE2Sc6M0zpYuSYA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MxDou-1sbyxf3rs8-011Kue for <grub-devel@gnu.org>; Fri, 14 Jun 2024 16:16:04
 +0200
Date: Fri, 14 Jun 2024 16:16:38 +0200
To: grub-devel@gnu.org
Subject: How to test the git clone without "make install" ?
Message-Id: <14273315194362440938@scdbackup.webframe.org>
X-Provags-ID: V03:K1:B6PuuflR7cOrdMdrLXT/PGsw78Y3lvh5epqxpd59nrIdgyxCoEs
 02PSE52DkoDDZrZGoh1iBksllaplJpr3KVJSD9jf/nXNY2+eq1FKmMk+5t6NP+8LTk608rk
 SrjojZfNVNfEjuTE8syUkW5bSobdpI4VMqA3fLCYsHMA6hZRw72QwRIW9dg/rNfMh78aKGx
 zhdDmZFHYW0n6nDAc6GGA==
UI-OutboundReport: notjunk:1;M01:P0:FKRaOXRy4rc=;DeSRV6davlHP56YWhPlxJ60jT/n
 AA4caGSTD3P3Hg2jymHC6SWI8OEExK8AcaGApRjHjLH+gP+rdfXBB6hf+etW1buLqU3gThqfz
 m7AN4n9uMObabdkbLgm5HtehBxalcSvERceBsi7bYtGjzN2+YhySWWeKJNnmkZPM3kka9jUn9
 sSvEHMZ96bWJU7DF+DMrWWY8Ambydf6A686DlAcwMWSvNM6sbo8uZ3p43z68sZNnFq5Pqs9mB
 osyoAzEFUX9/w6wme6jVXoAS5iAPu5CHo/AIO5DxRRszbLFmwvyDJL1Hq5ziIIAieiGK98eXN
 FOs75mwDN8FZO+8k9TVlFyDe8NM+6M22CNosgynkhMS4QYD0+xFjIHHlh+d8adAdxlTqEmp7n
 l8kinKN4XyE83NhfW5oH8o94afS+AaJiAz2GOnQETzInI8O4Gw5J0evV7Jmoe+Tf9Kdd6NYqo
 ORfL2V51vO8nZaoT/sOYjlWEH0reqgUvceKDS17ai8chw1T9AbXlVPhZPqApfVMn58vgr021c
 SebzBovhZFhQdGBmBjMi76xektRGlzFUM+Po5TfIvdJiBOpwB+iPl9aW/EA/Cz924nC2r5vn8
 DIzAs/+BKuGdDh+uDxOKgiIJ8k2Vjqt9Vi7HytSiSeXoqjHJdiRA5HQxHvaN7oJfo8nJxyRSZ
 u8puX3MaeU33aHa5rXkNbfvzgB6EVOQ0unXslRAxn2FWH+t9tYblmPWiE+qHtVKn2WDrcELTc
 MOoPmKRksbXgVUFKuOWM1v+rClrxIRAy9SG96NiOs7sq2wtuOS/kG5TjT6Ppxm+kJRnkjdd4Y
 mI37h2VJO905B3ucrm5MDvlwowbsp9UKidPmCeDoe9KHwOBWgJbb+6khRxtBSKjPFLCsjKV58
 hGzyAxA/sKKWjC9iY1ATi4YGiQpl4Mki8Edk=
Received-SPF: pass client-ip=212.227.17.20; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpvbiBvY2Nhc2lvbiBvZgogIGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzL2luZGV4
LnBocD82NTg4MAogICJoZWFwLWJ1ZmZlci1vdmVyZmxvdyBpbiBncnViLW1rcmVzY3VlLmMiCmkg
dHJ5IHRvIGdldCBncnViLW1rcmVzY3VlIHJ1bm5pbmcgZnJvbSBnaXQuCgpNeSBwcm9ibGVtIGlz
IHRoYXQgZ3J1Yl91dGlsX2dldF9wa2dsaWJkaXIoKSByZXR1cm5zCiAgL3Vzci9sb2NhbC9saWIv
Z3J1YgphbmQgZ3J1Yl91dGlsX2dldF9wa2dkYXRhZGlyKCkgcmV0dXJucwogIC91c3IvbG9jYWwv
c2hhcmUvZ3J1Ygp3aGljaCBvZiBjb3Vyc2UgZG8gbm90IGNvbWUgd2l0aCBhIERlYmlhbiBpbnN0
YWxsYXRpb24uClNvIGdydWItbWtyZXNjdWUgcHJvZHVjZXMgb25seSBhIHZlcnkgc21hbGwgSVNP
IHdpdGggbm8gYm9vdCBsdXJlcyBvcgpib290IHByb2dyYW1zLiBRdWl0ZSB1bnJlYWxpc3RpYyBm
b3IgdGVzdGluZy4KCkkgd2FzIGFibGUgdG8gb3ZlcmNvbWUgdGhpcyBvYnN0YWNsZSBieQogIGxu
IC1zIC91c3IvbGliL2dydWIgL3Vzci9sb2NhbC9saWIvZ3J1YgogIGxuIC1zIC91c3Ivc2hhcmUv
Z3J1YiAvdXNyL2xvY2FsL3NoYXJlL2dydWIKYnV0IGkgdW5kZXJzdGFuZCB0aGF0IG5vdyBteSBn
cnViLW1rcmVzY3VlIGFjdHVhbGx5IGNvcGllcyB0aGUgSVNPIGNvbnRlbnQKZnJvbSB0aGUgRGVi
aWFuIGluc3RhbGxhdGlvbiBhbmQgbm90IGZyb20gdGhlIGdpdCBjbG9uZS4KClRoZSBtYW51YWwK
ICBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvbWFudWFsL2dydWItZGV2L2dydWIt
ZGV2Lmh0bWwKZG9lcyBub3QgZ2l2ZSBtZSBhIGNsdWUgaG93IGkgd291bGQgZ2V0IHRoZSAvdXNy
L2xvY2FsLyovZ3J1YgpkaXJlY3RvcmllcyBwb3B1bGF0ZWQgd2l0aCB0aGUgZmlsZXMgbWFkZSBm
cm9tIHRoZSBnaXQgY2xvbmUuCkkgZ3Vlc3MgIm1ha2UgaW5zdGFsbCIgd291bGQgZG8gaXQgZm9y
IG1lLCBidXQgaSBmZWFyIHRoYXQgdGhpcyBkb2VzCnRvbyBtYW55IG90aGVyIHRoaW5ncyB0byB0
aGUgR1JVQiBpbnN0YWxsYXRpb24gb2YgbXkgdmFuaWxsYSBEZWJpYW4uCkluIGdlbmVyYWwgaSB3
b3VsZCBwcmVmZXIgdG8ga2VlcCB0aGUgZ2l0IGZpbGVzIGF3YXkgZnJvbSBhbnkgc3lzdGVtCmRp
cmVjdG9yeS4KClNvIHdoYXQgY2FuIGkgZG8gdG8gbWFrZSB0aGUgZmlsZXMgYnVpbHQgZnJvbSBn
aXQgYXZhaWxhYmxlIHRvCi4vZ3J1Yi1ta3Jlc2N1ZSBidWlsdCBmcm9tIGdpdCwgd2l0aG91dCBm
cmFua2Vuc3RlaW5pbmcgbXkgRGViaWFuIDEyID8KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21h
cwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
