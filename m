Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B3D11D0C602
	for <grub-devel@archiver.kernel.org>; Fri, 25 Oct 2024 12:00:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t4Iyf-0001U1-UX; Fri, 25 Oct 2024 07:59:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t4Iyd-0001Tn-OP
 for grub-devel@gnu.org; Fri, 25 Oct 2024 07:59:35 -0400
Received: from serv1.kernkonzept.com ([2a01:4f8:1c1c:b490::2]
 helo=mx.kernkonzept.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <valentin.gehrke@kernkonzept.com>)
 id 1t4Iyb-0004Nb-7R
 for grub-devel@gnu.org; Fri, 25 Oct 2024 07:59:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kernkonzept.com; s=mx1; h=Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:From:Date:
 Reply-To:Content-ID:Content-Description;
 bh=tt0t+xDI5yRl+Cq6f3PxruXxjoMkVrEhMUh130UavKQ=; b=WsPPvN2fABlEWIjmT5hn2b6nX4
 Hq/gZe89WRa3JiMPgC2CaMcg9QRQ8BfPY/k2VWmd7ML37CiyFZCF8SBrHK6kNIbMRNN4mMOeL6vOC
 FXLH4ID2FP1ebHe1BCTXn8kvUtj1mKv2CLcGjW2vkirhLVMIG6B+uFjeG0qhoxH+p9+8ELZjNFxoF
 H+aYJNb3jGjTMLcUBfktNVzY7Ybrrda4xoNxxRmC/eSE1pV70tQ3wqDcOtYHZ8eUpljiNBVceuTJN
 jLEGy90+VpcoS7iJhMwW5MIn1CevAn8zItii0cNDLPoEbo8KSANpCoJNe2HAL37nsMQa+9XahkZoh
 O8jIODAQ==;
Received: from ipb21ac29f.dynamic.kabel-deutschland.de ([178.26.194.159]
 helo=Devinator) by mx.kernkonzept.com with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim 4.96)
 id 1t4IyV-001Yh7-2M; Fri, 25 Oct 2024 13:59:27 +0200
Date: Fri, 25 Oct 2024 13:59:25 +0200
From: Valentin Gehrke <valentin.gehrke@kernkonzept.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader/multiboot: do not add modules before successful
 download
Message-ID: <20241025135800.6f9c3c17@Devinator>
In-Reply-To: <20240910160915.51e02469@Devinator>
References: <20240823202024.6be556fb@Devinator>
 <20240910130551.jq6rgoq3jjh3ovit@tomti.i.net-space.pl>
 <20240910160915.51e02469@Devinator>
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

SGV5IERhbmllbCwKCmRpZCB5b3UgaGF2ZSB0aW1lIHlldCB0byBnaXZlIHRoZSBwYXRjaCBpbiBt
eSBsYXN0IGVtYWlsCmEgdHJ5PyBJIGp1c3Qgd2FudCB0byBtYWtlIHN1cmUgdGhlIGVtYWlsIGRp
ZG4ndCBnZXQKb3Zlcmxvb2tlZC4KCkJlc3QgcmVnYXJkcywKVmFsZW50aW4uCgpPbiBUdWUsIDEw
IFNlcCAyMDI0IDE2OjEwOjQ3ICswMjAwClZhbGVudGluIEdlaHJrZSA8dmFsZW50aW4uZ2Vocmtl
QGtlcm5rb256ZXB0LmNvbT4gd3JvdGU6Cgo+ID4gU29ycnksIHRoaXMgcGF0Y2ggZG9lcyBub3Qg
YXBwbHkgdG8gdGhlIHVwc3RyZWFtLgo+ID4KPiA+IERhbmllbCAgCj4gCj4gT29wcy4gTXkgYmFk
LiBUaGVyZSB3YXMgc29tZSB1bmZvcnR1bmF0ZSBsaW5lIHdyYXBwaW5nIGluIHRoZSBkaWZmCj4g
aW4gdGhlIEBAIGxpbmVzIGNhdXNlZCBieSBteSBlbWFpbCBjbGllbnQuIFRoaXMgdGltZSBpdCBz
aG91bGQgd29yay4KPiBJIHJlYmFzZWQgdGhlIGNvbW1pdCBvbnRvIGN1cnJlbnQgbWFzdGVyLCBq
dXN0IHRvIGJlIHN1cmUuCj4gCj4gRnJvbTogVmFsZW50aW4gR2VocmtlIDx2YWxlbnRpbi5nZWhy
a2VAa2VybmtvbnplcHQuY29tPgo+IERhdGU6IEZyaSwgMjMgQXVnIDIwMjQgMTY6NDE6MjMgKzAy
MDAKPiBTdWJqZWN0OiBbUEFUQ0hdIGxvYWRlci9tdWx0aWJvb3Q6IGRvIG5vdCBhZGQgbW9kdWxl
cyBiZWZvcmUKPiBzdWNjZXNzZnVsIGRvd25sb2FkCj4gCj4gTXVsdGlib290IG1vZHVsZXMgdGhh
dCBjb3VsZCBub3QgYmUgcmVhZCBzdWNjZXNzZnVsbHkgKGUuZy4gdmlhCj4gbmV0d29yaykgc2hv
dWxkIG5vdCBiZSBhZGRlZCB0byB0aGUgbGlzdCBvZiBtb2R1bGVzIHRvIGZvcndhcmQgdG8gdGhl
Cj4gb3BlcmF0aW5nIHN5c3RlbSB0aGF0IGlzIHRvIGJlIGJvb3RlZCBzdWJzZXF1ZW50bHkuCj4g
Cj4gVGhpcyBwYXRjaCBpcyBuZWNlc3NhcnkgYmVjYXVzZSBldmVuIGlmIGEgZ3J1Yi5jZmcgY2hl
Y2tzIHdoZXRoZXIgb3IKPiBub3QgYSBtb2R1bGUgd2FzIHN1Y2Nlc3NmdWxseSBkb3dubG9hZGVk
LCBhbiBhdHRlbXB0IHRvIHJldHJ5IGEgZmFpbGVkCj4gZG93bmxvYWQgaXMgZnV0aWxlIGJlY2F1
c2UgdGhlIGNvcnJ1cHRlZCBtb2R1bGUgd2lsbCBiZSBmb3J3YXJkZWQKPiBlaXRoZXIgd2F5Lgo+
IAo+IFNpZ25lZC1vZmYtYnk6IFZhbGVudGluIEdlaHJrZSA8dmFsZW50aW4uZ2VocmtlQGtlcm5r
b256ZXB0LmNvbT4KCgotLS0KIGdydWItY29yZS9sb2FkZXIvbXVsdGlib290LmMgfCAxMCArKy0t
LS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvbXVsdGlib290LmMgYi9ncnViLWNvcmUvbG9h
ZGVyL211bHRpYm9vdC5jCmluZGV4IDk0YmU1MTJjNC4uMzZiMjdhOTA2IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbG9hZGVyL211bHRpYm9vdC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvbXVsdGli
b290LmMKQEAgLTQyMCwxMyArNDIwLDYgQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnViX2NvbW1hbmRf
dCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAgICAgdGFyZ2V0ID0gMDsKICAgICB9
CiAKLSAgZXJyID0gR1JVQl9NVUxUSUJPT1QgKGFkZF9tb2R1bGUpICh0YXJnZXQsIHNpemUsIGFy
Z2MgLSAxLCBhcmd2ICsgMSk7Ci0gIGlmIChlcnIpCi0gICAgewotICAgICAgZ3J1Yl9maWxlX2Ns
b3NlIChmaWxlKTsKLSAgICAgIHJldHVybiBlcnI7Ci0gICAgfQotCiAgIGlmIChzaXplICYmIGdy
dWJfZmlsZV9yZWFkIChmaWxlLCBtb2R1bGUsIHNpemUpICE9IHNpemUpCiAgICAgewogICAgICAg
Z3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKQEAgLTQzNyw3ICs0MzAsOCBAQCBncnViX2NtZF9tb2R1
bGUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgfQog
CiAgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7Ci0gIHJldHVybiBHUlVCX0VSUl9OT05FOworCisg
IHJldHVybiBHUlVCX01VTFRJQk9PVCAoYWRkX21vZHVsZSkgKHRhcmdldCwgc2l6ZSwgYXJnYyAt
IDEsIGFyZ3YgKyAxKTsKIH0KIAogc3RhdGljIGdydWJfY29tbWFuZF90IGNtZF9tdWx0aWJvb3Qs
IGNtZF9tb2R1bGU7Ci0tIAoyLjQ2LjAKCi0tLQpWYWxlbnRpbiBHZWhya2UKU29mdHdhcmUgRW5n
aW5lZXIKS2VybmtvbnplcHQgR21iSCBhdCBEcmVzZGVuLCBHZXJtYW55LApIUkIgMzExMjksIENF
TyBEci4tSW5nLiBNaWNoYWVsIEhvaG11dGgKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
