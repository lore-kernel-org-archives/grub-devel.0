Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA3B4CDB465
	for <grub-devel@archiver.kernel.org>; Thu, 19 Oct 2023 13:24:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qtT0H-0000Hz-UH; Thu, 19 Oct 2023 09:23:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtSzt-0008Bt-QP
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:23:35 -0400
Received: from 48.io ([37.205.10.103] helo=pruto.48.io)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtSzq-0005LB-GW
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:23:32 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by pruto.48.io (Postfix) with ESMTPSA id B65831A5975;
 Thu, 19 Oct 2023 15:23:19 +0200 (CEST)
DMARC-Filter: OpenDMARC Filter v1.3.2 pruto.48.io B65831A5975
Authentication-Results: pruto.48.io;
 dmarc=none (p=none dis=none) header.from=48.io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=48.io; s=default;
 t=1697721799; bh=SD+d7m2haphcCZoyy2lCjjOWuOmYY8C+8LGo5l5EfzY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nzP+cieddawsY9Aj1vvao8zKydAB7tmYp3qzeME5st78WpKy47zB/O4ndyFlvcQDs
 mLOgrj4qkGAG1ZV2jK5vHhfLD+PopCEbrMcMT0XhR9FLoSbvH72FEwySpzIZTDzeqK
 lvrjeXScaDPE2gFkeNQHuTHCP6WEea5JdnWlQG10=
From: Richard Marko <srk@48.io>
To: grub-devel@gnu.org
Cc: Mads Kiilerich <mads@kiilerich.com>,
	Richard Marko <srk@48.io>
Subject: [PATCH v2 1/2] configure.ac: Make the unifont FONT_SOURCE
 configurable as --with-unifont=FILE
Date: Thu, 19 Oct 2023 15:22:51 +0200
Message-ID: <20231019132252.680191-1-srk@48.io>
In-Reply-To: <20231017155558.2453752-1-srk@48.io>
References: <20231017155558.2453752-1-srk@48.io>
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

RnJvbTogTWFkcyBLaWlsZXJpY2ggPG1hZHNAa2lpbGVyaWNoLmNvbT4KCkZvbnRzIG1pZ2h0IGJl
IGxvY2F0ZWQgaW4gZGlmZmVyZW50IGxvY2F0aW9ucywKdGhlIGRlZmF1bHQgZm9udHMgKFVuaWZv
bnQgYW5kIERlamFWdSBTYW5zKSBhcmUgbm90IGF2YWlsYWJsZQpvbiBhbGwgc3lzdGVtcyBvciBv
dGhlciBmb250cyBtaWdodCBiZSBwcmVmZXJyZWQuCgpTaWduZWQtb2ZmLWJ5OiBSaWNoYXJkIE1h
cmtvIDxzcmtANDguaW8+ClNpZ25lZC1vZmYtYnk6IE1hZHMgS2lpbGVyaWNoIDxtYWRzQGtpaWxl
cmljaC5jb20+Ci0tLQogY29uZmlndXJlLmFjIHwgMzMgKysrKysrKysrKysrKysrKysrKystLS0t
LS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGRhOWM4
ZDU2MC4uN2I4YzM2OThjIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJl
LmFjCkBAIC0xODMyLDIxICsxODMyLDI4IEBAIGZpCiAKIEFDX1NVQlNUKFtESlZVX0ZPTlRfU09V
UkNFXSkKIAotRk9OVF9TT1VSQ0U9Ci0KLWZvciBleHQgaW4gcGNmIHBjZi5neiBiZGYgYmRmLmd6
IHR0ZiB0dGYuZ3o7IGRvCi0gIGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRz
L1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAv
dXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjOyBk
bwotICAgIGlmIHRlc3QgLWYgIiRkaXIvdW5pZm9udC4kZXh0IjsgdGhlbgotICAgICAgbWQ1PSIk
KG1kNXN1bSAiJGRpci91bmlmb250LiRleHQifGF3ayAneyBwcmludCAkMTsgfScpIgotICAgICAg
IyBQQ0YgYW5kIEJERiBmcm9tIHZlcnNpb24gNi4zIGlzbid0IGhhbmxlZCBwcm9wZXJseSBieSBs
aWJmcmVldHlwZS4KLSAgICAgIGlmIHRlc3QgIiRtZDUiID0gMGE1NDgzNGQyNzg4YzgzODg2YTNl
MTc4NWE2YTFlNjEgfHwgdGVzdCAiJG1kNSIgPSAyOGYyNTY1YzdhNDFkOGQ0MDdlMjU1MTE1OTM4
NWVkYiB8fCB0ZXN0ICIkbWQ1IiA9IGRhZTVlNTg4NDYxYjNiOTJiODdiNmZmZWU3MzRmOTM2IHx8
IHRlc3QgIiRtZDUiID0gNGEzZDY4N2FhNWJiMzI5ZWQwNWY0MjYzYTEwMTY3OTEgOyB0aGVuCi0g
ICAgICAgIGNvbnRpbnVlCitBQ19BUkdfV0lUSChbdW5pZm9udF0sCisgICAgICAgICAgICBBU19I
RUxQX1NUUklORyhbLS13aXRoLXVuaWZvbnQ9RklMRV0sCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICBbc2V0IHRoZSB1bmlmb250IHNvdXJjZSBbW2d1ZXNzZWRdXV0pKQorCitpZiB0ZXN0ICJ4
JHdpdGhfdW5pZm9udCIgPSB4OyB0aGVuCisgICMgc2VhcmNoIGluIHdlbGwta25vd24gZGlyZWN0
b3JpZXMKKyAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5nejsgZG8K
KyAgICBmb3IgZGlyIGluIC4gL3Vzci9zcmMgL3Vzci9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNy
L3NoYXJlL2ZvbnRzL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy91bmkgL3Vzci9zaGFyZS9mb250
cy90cnVldHlwZS91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvbWlzYzsgZG8KKyAgICAgIGlmIHRl
c3QgLWYgIiRkaXIvdW5pZm9udC4kZXh0IjsgdGhlbgorICAgICAgICBtZDU9IiQobWQ1c3VtICIk
ZGlyL3VuaWZvbnQuJGV4dCJ8YXdrICd7IHByaW50ICQxOyB9JykiCisgICAgICAgICMgUENGIGFu
ZCBCREYgZnJvbSB2ZXJzaW9uIDYuMyBpc24ndCBoYW5sZWQgcHJvcGVybHkgYnkgbGliZnJlZXR5
cGUuCisgICAgICAgIGlmIHRlc3QgIiRtZDUiID0gMGE1NDgzNGQyNzg4YzgzODg2YTNlMTc4NWE2
YTFlNjEgfHwgdGVzdCAiJG1kNSIgPSAyOGYyNTY1YzdhNDFkOGQ0MDdlMjU1MTE1OTM4NWVkYiB8
fCB0ZXN0ICIkbWQ1IiA9IGRhZTVlNTg4NDYxYjNiOTJiODdiNmZmZWU3MzRmOTM2IHx8IHRlc3Qg
IiRtZDUiID0gNGEzZDY4N2FhNWJiMzI5ZWQwNWY0MjYzYTEwMTY3OTEgOyB0aGVuCisgICAgICAg
ICAgY29udGludWUKKyAgICAgICAgZmkKKyAgICAgICAgRk9OVF9TT1VSQ0U9IiRkaXIvdW5pZm9u
dC4kZXh0IgorICAgICAgICBicmVhayAyCiAgICAgICBmaQotICAgICAgRk9OVF9TT1VSQ0U9IiRk
aXIvdW5pZm9udC4kZXh0IgotICAgICAgYnJlYWsgMgotICAgIGZpCisgICAgZG9uZQogICBkb25l
Ci1kb25lCitlbHNlCisgIEZPTlRfU09VUkNFPSIkd2l0aF91bmlmb250IgorZmkKIAogaWYgdGVz
dCB4IiRlbmFibGVfYnVpbGRfZ3J1Yl9ta2ZvbnQiID0geG5vIDsgdGhlbgogICBGT05UX1NPVVJD
RT0KLS0gCjIuNDIuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
