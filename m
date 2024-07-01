Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90207C2BD09
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 14:11:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOHjy-000711-3R; Mon, 01 Jul 2024 10:10:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOHgD-0001TC-El
 for grub-devel@gnu.org; Mon, 01 Jul 2024 10:06:55 -0400
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOHgB-00019R-He
 for grub-devel@gnu.org; Mon, 01 Jul 2024 10:06:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1719842808; x=1720447608; i=scdbackup@gmx.net;
 bh=SV11t5oxp0bWoq+/s11Ad1FxQcTW95ZYlSDKyNRHKnE=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=RJVsD7UHgMUQFJ3rxtYbTiZKKa1BQZ8xUq6od4eaUVSSSwnk736etwdAcyi+1UxA
 sGOS+5AabHHxAZyRyzSuYYUe+OcqGYKdQb6saZ8pOE6+0/Au+YdMxQTyhnE/3hax+
 5tIKKl1FOk1/Ly7lvthd4+GosC/X59TcMO6DD1lP4Ysv92x2H1ADVS5LAMlIUXpT8
 MIHC4madnXeOnZiRDxUe7mpMN5jN2Fw5isIARNFSB9K4q2MR/ytgteQimS75M0nEm
 OtSTCn0ZXSZPf+xUj8TcjBu8QWl5AcbYexRkimVcAQpU6wMdnOvqxs9+Phxm+WoXU
 701ZQ67tstuENOoXbQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MN5eR-1shJy10m29-00Z2fJ for <grub-devel@gnu.org>; Mon, 01 Jul 2024 16:06:48
 +0200
Date: Mon, 01 Jul 2024 16:08:05 +0200
To: grub-devel@gnu.org
Subject: How to test grub_iso9660_uuid from userland ?
Message-Id: <6473304583545531659@scdbackup.webframe.org>
X-Provags-ID: V03:K1:SLH0HO7KzW/K4GyAeuZICzCdxm65nceWS6fsgFvrXc2Xots0ghz
 OH7SbtTyw6hCBgAD5UIsVNtqPyd1ZWeGU0URWRZAQzAmDr4esTReeAqXwcFvjl/OymIFnmT
 PccJO6yzlIpVgCE/Fz3UwXWnzlOB0N0lBo+b+GbybE1XUHQQmXPvUXPldeTt/xaP1lLktDT
 PH7197wduKdTHSkea8NBA==
UI-OutboundReport: notjunk:1;M01:P0:E7kN8nOM3gk=;sBC8I6zjbPucoY1oFQ5FHw0778T
 eCi4ZFSXaeyvxzaDydf+zwRmj7gA2Shd6qrxTUll2eyjpGPTJFI16MgPIbvRf4LbFNLGBm4ch
 T2S4bIzfvSSrBnLPanJ+8yYm4Qgs36UwuIz/yvVR5AXdKjllNEQ9a5LUjHlWaGq+oJJIFqktq
 DokxF8IW7DBdBgSQ02DMIirPUJu6InQDauk5Eh8mELDLsYw3LmqiAWR7qmlfKOSd66FKOFGe+
 oNDbbYg21LYP6FLwwGpa1lT2efgsr8lpQoMkbdLgQ1x3HGCJhuwhMO99Vj9GCXGwO5Dww7E91
 /f7NQ1yQ8B+uw2sD3aV/xx40GdQc6mThbIsutrFPbOfBPBIzHLqYanHLC+o1/YbbqBFnsuWnv
 /NMuSsQJbu2EnSaWFr3iFxjWdvmg325TVxm/NLqeezArMTk5KPs6aDlA1gjGHfvOtUiGINlON
 XgzxuPwprTuz5PNv8ZDPYbOkgKKvLLPkyudRCVUOBDCCeCk/B3IkEKvVplF9XgX31dn3OEv3c
 NY9HC2yTS7DHfBCHFN80yIwOXVjCdp7Lx+1JHSLOUqO303FM0oJDp75UXfmuNwT3ZTfF3WiqI
 8T8tX8RKCAWw7/BlZN5GuLhpivCRimTbXuwY1+adL8CweTsXMXzVYZkGOijP7B2bEqsFMbrET
 f92KVkD+d//qodkyBCJTEQxBdRPgMKPevvbx46YoUNucz1oXLiJnFjapzztbPbNoe/Gqmy+Qa
 TTBu7siNd5xnnDKcGsuapvgaBEGUKxBt975PW3hiPm9tTBrrS1s3jk4527eWtbFx8mzBHLrjh
 RRr/BRM2f0Ken3EcrwtuhaHZT3kU8Y5TAUocAn971n/caXwW6xzMZtPE2oWEfnknm1vxjxuiW
 WOgkcaYZHbQU6XA==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgppIGZvdW5kIGEgd3Jvbmcgd29yZCBpbiBhbiBlcnJvciBtZXNzYWdlIG9mIGdydWItY29y
ZS9mcy9pc285NjYwLmMKZnVuY3Rpb24gZ3J1Yl9pc285NjYwX3V1aWQoKToKCiAgICAgICAgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9OVU1CRVIsICJubyBjcmVhdGlvbiBkYXRlIGluIGZpbGVz
eXN0ZW0gdG8gZ2VuZXJhdGUgVVVJRCIpOwoKVGhlIG1pc3NpbmcgZW50aXR5IHdvdWxkIGJlIHRo
ZSBtb2RpZmljYXRpb24gZGF0ZQogIGRhdGEtPnZvbGRlc2MubW9kaWZpZWQKcmF0aGVyIHRoYW4g
dGhlIGNyZWF0aW9uIGRhdGUKICBkYXRhLT52b2xkZXNjLmNyZWF0ZWQKClRoZSBmaXggaXMgb2J2
aW91c2x5IHNpbXBsZS4gQnV0IGkgaGF2ZSBubyBpZGVhIGhvdyB0byBnZXQgdGhlIGNvZGUKZXhl
Y3V0aW9uIHRvIHRoaXMgZnVuY3Rpb24gZm9yIHRlc3RpbmcuCkFuIElTTyB3aXRoIDAgZGF0ZSB3
b3VsZCBiZSBlYXN5IHRvIGZha2UuIEEgdXNlIGNhc2Uga25vd24gdG8gbWUgaXMgaW4KR1JVQiBj
b25maWd1cmF0aW9uIHdpdGggY29tbWFuZCAic2VhcmNoIiBhbmQgb3B0aW9uICItLWZzLXV1aWQi
LgpJbiBncnViLWZzdGVzdC5jIGkgc2VlIG5vIG9wcG9ydHVuaXR5IHRvIHBlcmZvcm0gInNlYXJj
aCIuCgpBbnkgaWRlYSBob3cgdG8gdGVzdCBncnViX2lzbzk2NjBfdXVpZCgpIGZyb20gdXNlcmxh
bmQgb2YgYSBydW5uaW5nCkdOVS9MaW51eCA/CgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
