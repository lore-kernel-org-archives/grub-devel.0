Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 140A1EB64DE
	for <grub-devel@archiver.kernel.org>; Tue, 10 Sep 2024 14:11:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1so1a6-0004RE-US; Tue, 10 Sep 2024 10:10:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1so1a4-0004CJ-PE
 for grub-devel@gnu.org; Tue, 10 Sep 2024 10:10:56 -0400
Received: from serv1.kernkonzept.com ([2a01:4f8:1c1c:b490::2]
 helo=mx.kernkonzept.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1so1a2-00076c-38
 for grub-devel@gnu.org; Tue, 10 Sep 2024 10:10:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 Reply-To:Content-ID:Content-Description;
 bh=KZXPQUMXI8mvWzR4SRmrlRtYbkJXgx9a4FMUjd8nq/k=; b=ZNz/dHcLmOymLX8E01oOKAtTyu
 Di+iZVQby5r+LUk2iCmWvDvUnlyiSrAtCssYqItjEsEgANkDAi7/F9LyLll5hj78B39BUG2vNt14C
 Lnw7Hzo2CYAYAxdEoBY3XeMT6gnJa1Zs99LKlaGBMA7GLlPqR5zf18M4R/i2dtpcxw3llJsL6HiEy
 BXWg9MsFl1lcVGY4jWdQDmvARF9CylR2zO73sCa24h/mA1z0JKryoZGGxPAOTMsfk7Rn1uHcs0G0O
 q3GtWMkTqA+wCsN1OGH2kQv1HbyfHgJlCNcojqEO65Df3rFVtbxkAK5lil8VY2hwS7GG7nVmbg9jv
 rSLqzwiw==;
Received: from ipb21ac29f.dynamic.kabel-deutschland.de ([178.26.194.159]
 helo=Devinator) by mx.kernkonzept.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim 4.96)
 id 1so1Zx-00BnPO-2z; Tue, 10 Sep 2024 16:10:50 +0200
Date: Tue, 10 Sep 2024 16:10:47 +0200
From: Valentin Gehrke <valentin.gehrke@kernkonzept.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader/multiboot: do not add modules before successful
 download
Message-ID: <20240910160915.51e02469@Devinator>
In-Reply-To: <20240910130551.jq6rgoq3jjh3ovit@tomti.i.net-space.pl>
References: <20240823202024.6be556fb@Devinator>
 <20240910130551.jq6rgoq3jjh3ovit@tomti.i.net-space.pl>
Organization: KernKonzept
X-Mailer: Claws Mail 4.2.0 (GTK 3.24.43; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f8:1c1c:b490::2;
 envelope-from=valentin.gehrke@kernkonzept.com; helo=mx.kernkonzept.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBTb3JyeSwgdGhpcyBwYXRjaCBkb2VzIG5vdCBhcHBseSB0byB0aGUgdXBzdHJlYW0uCj4KPiBE
YW5pZWwKCk9vcHMuIE15IGJhZC4gVGhlcmUgd2FzIHNvbWUgdW5mb3J0dW5hdGUgbGluZSB3cmFw
cGluZyBpbiB0aGUgZGlmZgppbiB0aGUgQEAgbGluZXMgY2F1c2VkIGJ5IG15IGVtYWlsIGNsaWVu
dC4gVGhpcyB0aW1lIGl0IHNob3VsZCB3b3JrLgpJIHJlYmFzZWQgdGhlIGNvbW1pdCBvbnRvIGN1
cnJlbnQgbWFzdGVyLCBqdXN0IHRvIGJlIHN1cmUuCgpGcm9tOiBWYWxlbnRpbiBHZWhya2UgPHZh
bGVudGluLmdlaHJrZUBrZXJua29uemVwdC5jb20+CkRhdGU6IEZyaSwgMjMgQXVnIDIwMjQgMTY6
NDE6MjMgKzAyMDAKU3ViamVjdDogW1BBVENIXSBsb2FkZXIvbXVsdGlib290OiBkbyBub3QgYWRk
IG1vZHVsZXMgYmVmb3JlIHN1Y2Nlc3NmdWwKIGRvd25sb2FkCgpNdWx0aWJvb3QgbW9kdWxlcyB0
aGF0IGNvdWxkIG5vdCBiZSByZWFkIHN1Y2Nlc3NmdWxseSAoZS5nLiB2aWEgbmV0d29yaykKc2hv
dWxkIG5vdCBiZSBhZGRlZCB0byB0aGUgbGlzdCBvZiBtb2R1bGVzIHRvIGZvcndhcmQgdG8gdGhl
IG9wZXJhdGluZwpzeXN0ZW0gdGhhdCBpcyB0byBiZSBib290ZWQgc3Vic2VxdWVudGx5LgoKVGhp
cyBwYXRjaCBpcyBuZWNlc3NhcnkgYmVjYXVzZSBldmVuIGlmIGEgZ3J1Yi5jZmcgY2hlY2tzIHdo
ZXRoZXIgb3Igbm90CmEgbW9kdWxlIHdhcyBzdWNjZXNzZnVsbHkgZG93bmxvYWRlZCwgYW4gYXR0
ZW1wdCB0byByZXRyeSBhIGZhaWxlZApkb3dubG9hZCBpcyBmdXRpbGUgYmVjYXVzZSB0aGUgY29y
cnVwdGVkIG1vZHVsZSB3aWxsIGJlIGZvcndhcmRlZCBlaXRoZXIKd2F5LgoKU2lnbmVkLW9mZi1i
eTogVmFsZW50aW4gR2VocmtlIDx2YWxlbnRpbi5nZWhya2VAa2VybmtvbnplcHQuY29tPgotLS0K
IGdydWItY29yZS9sb2FkZXIvbXVsdGlib290LmMgfCAxMCArKy0tLS0tLS0tCiAxIGZpbGUgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9sb2FkZXIvbXVsdGlib290LmMgYi9ncnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jCmlu
ZGV4IDk0YmU1MTJjNC4uMzZiMjdhOTA2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL211
bHRpYm9vdC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290LmMKQEAgLTQyMCwxMyAr
NDIwLDYgQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAogICAgICAgdGFyZ2V0ID0gMDsKICAgICB9CiAKLSAgZXJyID0gR1JVQl9N
VUxUSUJPT1QgKGFkZF9tb2R1bGUpICh0YXJnZXQsIHNpemUsIGFyZ2MgLSAxLCBhcmd2ICsgMSk7
Ci0gIGlmIChlcnIpCi0gICAgewotICAgICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKLSAgICAg
IHJldHVybiBlcnI7Ci0gICAgfQotCiAgIGlmIChzaXplICYmIGdydWJfZmlsZV9yZWFkIChmaWxl
LCBtb2R1bGUsIHNpemUpICE9IHNpemUpCiAgICAgewogICAgICAgZ3J1Yl9maWxlX2Nsb3NlIChm
aWxlKTsKQEAgLTQzNyw3ICs0MzAsOCBAQCBncnViX2NtZF9tb2R1bGUgKGdydWJfY29tbWFuZF90
IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgfQogCiAgIGdydWJfZmlsZV9jbG9z
ZSAoZmlsZSk7Ci0gIHJldHVybiBHUlVCX0VSUl9OT05FOworCisgIHJldHVybiBHUlVCX01VTFRJ
Qk9PVCAoYWRkX21vZHVsZSkgKHRhcmdldCwgc2l6ZSwgYXJnYyAtIDEsIGFyZ3YgKyAxKTsKIH0K
IAogc3RhdGljIGdydWJfY29tbWFuZF90IGNtZF9tdWx0aWJvb3QsIGNtZF9tb2R1bGU7Ci0tIAoy
LjQ2LjAKCi0tLQpWYWxlbnRpbiBHZWhya2UKU29mdHdhcmUgRW5naW5lZXIKS2VybmtvbnplcHQg
R21iSCBhdCBEcmVzZGVuLCBHZXJtYW55LApIUkIgMzExMjksIENFTyBEci4tSW5nLiBNaWNoYWVs
IEhvaG11dGgKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
