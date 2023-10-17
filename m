Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 667D0CDB474
	for <grub-devel@archiver.kernel.org>; Tue, 17 Oct 2023 15:57:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qsmRI-0006yY-U2; Tue, 17 Oct 2023 11:57:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qsmRH-0006yP-Cq
 for grub-devel@gnu.org; Tue, 17 Oct 2023 11:56:59 -0400
Received: from 48.io ([37.205.10.103] helo=pruto.48.io)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qsmRD-0004h6-Gd
 for grub-devel@gnu.org; Tue, 17 Oct 2023 11:56:58 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by pruto.48.io (Postfix) with ESMTPSA id 944501A0D0D;
 Tue, 17 Oct 2023 17:56:44 +0200 (CEST)
DMARC-Filter: OpenDMARC Filter v1.3.2 pruto.48.io 944501A0D0D
Authentication-Results: pruto.48.io;
 dmarc=none (p=none dis=none) header.from=48.io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=48.io; s=default;
 t=1697558204; bh=NMeqSdL3HgHxFL7MpAxmZap7tZeXUITtkSF4Y3B69Kw=;
 h=From:To:Cc:Subject:Date;
 b=ZUCqvasD6e4u6dzZHUQIuwvxXOVpGmS4/ZUfm5XupX/X3bKZB7olva3W8z9bAPRiq
 b1gPEDgjnQ7ghYh110mCZvQXy6UYKx3DgPYFlN1oND8mTVjce+VN9fQf8x9xwfnqXg
 5kNA+CCcl4pFyfIVsG5vQflJnBX1T9LSl1qyYwsw=
From: Richard Marko <srk@48.io>
To: grub-devel@gnu.org
Cc: Richard Marko <srk@48.io>
Subject: [PATCH] configure.ac: Make the unifont FONT_SOURCE configurable as
 --with-unifont=FILE
Date: Tue, 17 Oct 2023 17:55:58 +0200
Message-ID: <20231017155558.2453752-1-srk@48.io>
MIME-Version: 1.0
Received-SPF: none client-ip=37.205.10.103; envelope-from=srk@48.io;
 helo=pruto.48.io
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmV2aXZhbCBvZiBodHRwczovL3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWItZGV2ZWxAZ251Lm9y
Zy9tc2cxODQ5Mi5odG1sCmJ5IE1hZHMgS2lpbGVyaWNoIHN0cmlwcGVkIG9mIHNldHRpbmcgREpW
VV9GT05UX1NPVVJDRS4KClNpZ25lZC1vZmYtYnk6IFJpY2hhcmQgTWFya28gPHNya0A0OC5pbz4K
LS0tCiBjb25maWd1cmUuYWMgfCAzMyArKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKCmRpZmYg
LS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggZGE5YzhkNTYwLi43Yjhj
MzY5OGMgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTE4
MzIsMjEgKzE4MzIsMjggQEAgZmkKIAogQUNfU1VCU1QoW0RKVlVfRk9OVF9TT1VSQ0VdKQogCi1G
T05UX1NPVVJDRT0KLQotZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5n
ejsgZG8KLSAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2Mg
L3Vzci9zaGFyZS9mb250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvdW5pIC91c3Ivc2hhcmUv
Zm9udHMvdHJ1ZXR5cGUvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL21pc2M7IGRvCi0gICAgaWYg
dGVzdCAtZiAiJGRpci91bmlmb250LiRleHQiOyB0aGVuCi0gICAgICBtZDU9IiQobWQ1c3VtICIk
ZGlyL3VuaWZvbnQuJGV4dCJ8YXdrICd7IHByaW50ICQxOyB9JykiCi0gICAgICAjIFBDRiBhbmQg
QkRGIGZyb20gdmVyc2lvbiA2LjMgaXNuJ3QgaGFubGVkIHByb3Blcmx5IGJ5IGxpYmZyZWV0eXBl
LgotICAgICAgaWYgdGVzdCAiJG1kNSIgPSAwYTU0ODM0ZDI3ODhjODM4ODZhM2UxNzg1YTZhMWU2
MSB8fCB0ZXN0ICIkbWQ1IiA9IDI4ZjI1NjVjN2E0MWQ4ZDQwN2UyNTUxMTU5Mzg1ZWRiIHx8IHRl
c3QgIiRtZDUiID0gZGFlNWU1ODg0NjFiM2I5MmI4N2I2ZmZlZTczNGY5MzYgfHwgdGVzdCAiJG1k
NSIgPSA0YTNkNjg3YWE1YmIzMjllZDA1ZjQyNjNhMTAxNjc5MSA7IHRoZW4KLSAgICAgICAgY29u
dGludWUKK0FDX0FSR19XSVRIKFt1bmlmb250XSwKKyAgICAgICAgICAgIEFTX0hFTFBfU1RSSU5H
KFstLXdpdGgtdW5pZm9udD1GSUxFXSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgIFtzZXQg
dGhlIHVuaWZvbnQgc291cmNlIFtbZ3Vlc3NlZF1dXSkpCisKK2lmIHRlc3QgIngkd2l0aF91bmlm
b250IiA9IHg7IHRoZW4KKyAgIyBzZWFyY2ggaW4gd2VsbC1rbm93biBkaXJlY3RvcmllcworICBm
b3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbworICAgIGZvciBk
aXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9u
dHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBl
L3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjOyBkbworICAgICAgaWYgdGVzdCAtZiAiJGRp
ci91bmlmb250LiRleHQiOyB0aGVuCisgICAgICAgIG1kNT0iJChtZDVzdW0gIiRkaXIvdW5pZm9u
dC4kZXh0Inxhd2sgJ3sgcHJpbnQgJDE7IH0nKSIKKyAgICAgICAgIyBQQ0YgYW5kIEJERiBmcm9t
IHZlcnNpb24gNi4zIGlzbid0IGhhbmxlZCBwcm9wZXJseSBieSBsaWJmcmVldHlwZS4KKyAgICAg
ICAgaWYgdGVzdCAiJG1kNSIgPSAwYTU0ODM0ZDI3ODhjODM4ODZhM2UxNzg1YTZhMWU2MSB8fCB0
ZXN0ICIkbWQ1IiA9IDI4ZjI1NjVjN2E0MWQ4ZDQwN2UyNTUxMTU5Mzg1ZWRiIHx8IHRlc3QgIiRt
ZDUiID0gZGFlNWU1ODg0NjFiM2I5MmI4N2I2ZmZlZTczNGY5MzYgfHwgdGVzdCAiJG1kNSIgPSA0
YTNkNjg3YWE1YmIzMjllZDA1ZjQyNjNhMTAxNjc5MSA7IHRoZW4KKyAgICAgICAgICBjb250aW51
ZQorICAgICAgICBmaQorICAgICAgICBGT05UX1NPVVJDRT0iJGRpci91bmlmb250LiRleHQiCisg
ICAgICAgIGJyZWFrIDIKICAgICAgIGZpCi0gICAgICBGT05UX1NPVVJDRT0iJGRpci91bmlmb250
LiRleHQiCi0gICAgICBicmVhayAyCi0gICAgZmkKKyAgICBkb25lCiAgIGRvbmUKLWRvbmUKK2Vs
c2UKKyAgRk9OVF9TT1VSQ0U9IiR3aXRoX3VuaWZvbnQiCitmaQogCiBpZiB0ZXN0IHgiJGVuYWJs
ZV9idWlsZF9ncnViX21rZm9udCIgPSB4bm8gOyB0aGVuCiAgIEZPTlRfU09VUkNFPQotLSAKMi40
Mi4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
