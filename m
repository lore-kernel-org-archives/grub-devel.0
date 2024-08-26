Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11871C5472C
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 12:48:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1siZ5n-0002hE-3i; Mon, 26 Aug 2024 08:45:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5l-0002gw-OC
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:45:05 -0400
Received: from 8.mo575.mail-out.ovh.net ([46.105.74.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5h-0007NQ-UK
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:45:04 -0400
Received: from director6.ghost.mail-out.ovh.net (unknown [10.109.176.96])
 by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4Wsr3v3FMlz1dMl
 for <grub-devel@gnu.org>; Mon, 26 Aug 2024 12:44:59 +0000 (UTC)
Received: from ghost-submission-6684bf9d7b-22cmt (unknown [10.110.178.134])
 by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B07641FEB1;
 Mon, 26 Aug 2024 12:44:58 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.95])
 by ghost-submission-6684bf9d7b-22cmt with ESMTPSA
 id syecJcp4zGb42gAAPhzzZQ
 (envelope-from <sergii.dmytruk@3mdeb.com>); Mon, 26 Aug 2024 12:44:58 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-95G001d8eaabb6-b7ae-45c6-9197-2233b1799e17,
 3CB806F6B2F81E5451CD8484CA7EDC666794A900) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.182.154
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH 08/24] i386/tpm: Rename tpm module to tpm_verifier
Date: Mon, 26 Aug 2024 15:44:18 +0300
Message-ID: <616e69118c281d05471e0171f34be085b7bd970c.1724676214.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 8704050707586331804
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddruddvkedgheegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedvrdduheegpdefjedrheelrddugedvrdelheenucevlhhushhtvghrufhiiigvpedunecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehjeehpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=RnT8EuQ/e0IdDBC41r9N29gguA33yMwBPQmqtRz6NCo=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1724676299; v=1;
 b=PJnH/I47UVGY0W6FZy2gdF8UBqt5K/uqSixtNNjqraDw1HBEnTobQ4suKZYT4+U8jMV1V+IZ
 NQIUPOsEobBkZ4YcVCGJWxJSkFNauJkbwuljVdVz2kyqUo+AGEqLis38nrL77dtFOc6hWRWGkw8
 E20CSgDzJkVKFSCjWekBAUsmBbSykRRYX0ZS5a8ahParexguDSLK1atD8UI2TIV2ivctx0FtCJl
 NTTI143ectG+DAurNytL3J+lo07VnyApUu+i36glG1Bz+612MniUHnqStszSRIGTxUJWRxMDvis
 HFJR9N5H8kRgOTumrOr0l0kM7irdsYSRwE0UxyJRLyeWA==
Received-SPF: pass client-ip=46.105.74.219;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=8.mo575.mail-out.ovh.net
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL=1.31, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCi4uLnRvIGF2b2lk
IG5hbWluZyBjb2xsaXNpb24gd2l0aCBUUE0gVElTIGFuZCBDUkIgZHJpdmVyIGludHJvZHVjZWQK
Ynkgc3Vic2VxdWVudCBwYXRjaC4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgfCAxNSArKysrKysrKy0tLS0tLS0KIGdydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZiAgICAgICAgICAgICAgICAgIHwgIDQgKystLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3t0cG0u
YyA9PiB0cG1fdmVyaWZpZXIuY30gfCAgNiArKystLS0KIDMgZmlsZXMgY2hhbmdlZCwgMTMgaW5z
ZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pCiByZW5hbWUgZ3J1Yi1jb3JlL2NvbW1hbmRzL3t0
cG0uYyA9PiB0cG1fdmVyaWZpZXIuY30gKDk3JSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4
aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGEwNTBkYzBmYy4uZjdhOTI2MGY0IDEwMDY0NAotLS0g
YS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtNjYxNSwxMCArNjYxNSwx
MCBAQCBncnViLW1raW1hZ2UgLU8geDg2XzY0LWVmaSAtbyBncnVieDY0LmVmaSAtcCAnKHRmdHAp
L2dydWInIC0tc2JhdCBzYmF0LmNzdiBlZmluZQogQG5vZGUgTWVhc3VyZWQgQm9vdAogQHNlY3Rp
b24gTWVhc3VyaW5nIGJvb3QgY29tcG9uZW50cwogCi1JZiB0aGUgdHBtIG1vZHVsZSBpcyBsb2Fk
ZWQgYW5kIHRoZSBwbGF0Zm9ybSBoYXMgYSBUcnVzdGVkIFBsYXRmb3JtIE1vZHVsZQotaW5zdGFs
bGVkLCBHUlVCIHdpbGwgbG9nIGVhY2ggY29tbWFuZCBleGVjdXRlZCBhbmQgZWFjaCBmaWxlIGxv
YWRlZCBpbnRvIHRoZQotVFBNIGV2ZW50IGxvZyBhbmQgZXh0ZW5kIHRoZSBQQ1IgdmFsdWVzIGlu
IHRoZSBUUE0gY29ycmVzcG9uZGluZ2x5LiBBbGwgZXZlbnRzCi13aWxsIGJlIGxvZ2dlZCBpbnRv
IHRoZSBQQ1IgZGVzY3JpYmVkIGJlbG93IHdpdGggYSB0eXBlIG9mIEVWX0lQTCBhbmQgYW4KK0lm
IHRoZSB0cG1fdmVyaWZpZXIgbW9kdWxlIGlzIGxvYWRlZCBhbmQgdGhlIHBsYXRmb3JtIGhhcyBh
IFRydXN0ZWQgUGxhdGZvcm0KK01vZHVsZSBpbnN0YWxsZWQsIEdSVUIgd2lsbCBsb2cgZWFjaCBj
b21tYW5kIGV4ZWN1dGVkIGFuZCBlYWNoIGZpbGUgbG9hZGVkIGludG8KK3RoZSBUUE0gZXZlbnQg
bG9nIGFuZCBleHRlbmQgdGhlIFBDUiB2YWx1ZXMgaW4gdGhlIFRQTSBjb3JyZXNwb25kaW5nbHku
IEFsbAorZXZlbnRzIHdpbGwgYmUgbG9nZ2VkIGludG8gdGhlIFBDUiBkZXNjcmliZWQgYmVsb3cg
d2l0aCBhIHR5cGUgb2YgRVZfSVBMIGFuZCBhbgogZXZlbnQgZGVzY3JpcHRpb24gYXMgZGVzY3Jp
YmVkIGJlbG93LgogCiBAbXVsdGl0YWJsZSBAY29sdW1uZnJhY3Rpb25zIDAuMyAwLjEgMC42CkBA
IC02NjQzLDkgKzY2NDMsMTAgQEAgY29ycmVzcG9uZGluZyB0byB0aGUgZmlsZW5hbWUuCiAKIEdS
VUIgd2lsbCBub3QgbWVhc3VyZSBpdHMgb3duIEBmaWxle2NvcmUuaW1nfSAtIGl0IGlzIGV4cGVj
dGVkIHRoYXQgZmlybXdhcmUKIHdpbGwgY2FycnkgdGhpcyBvdXQuIEdSVUIgd2lsbCBhbHNvIG5v
dCBwZXJmb3JtIGFueSBtZWFzdXJlbWVudHMgdW50aWwgdGhlCi10cG0gbW9kdWxlIGlzIGxvYWRl
ZC4gQXMgc3VjaCBpdCBpcyByZWNvbW1lbmRlZCB0aGF0IHRoZSB0cG0gbW9kdWxlIGJlIGJ1aWx0
Ci1pbnRvIEBmaWxle2NvcmUuaW1nfSBpbiBvcmRlciB0byBhdm9pZCBhIHBvdGVudGlhbCBnYXAg
aW4gbWVhc3VyZW1lbnQgYmV0d2VlbgotQGZpbGV7Y29yZS5pbWd9IGJlaW5nIGxvYWRlZCBhbmQg
dGhlIHRwbSBtb2R1bGUgYmVpbmcgbG9hZGVkLgordHBtX3ZlcmlmaWVyIG1vZHVsZSBpcyBsb2Fk
ZWQuIEFzIHN1Y2ggaXQgaXMgcmVjb21tZW5kZWQgdGhhdCB0aGUgdHBtX3ZlcmlmaWVyCittb2R1
bGUgYmUgYnVpbHQgaW50byBAZmlsZXtjb3JlLmltZ30gaW4gb3JkZXIgdG8gYXZvaWQgYSBwb3Rl
bnRpYWwgZ2FwIGluCittZWFzdXJlbWVudCBiZXR3ZWVuIEBmaWxle2NvcmUuaW1nfSBiZWluZyBs
b2FkZWQgYW5kIHRoZSB0cG1fdmVyaWZpZXIgbW9kdWxlCitiZWluZyBsb2FkZWQuCiAKIE1lYXN1
cmVkIGJvb3QgaXMgY3VycmVudGx5IG9ubHkgc3VwcG9ydGVkIG9uIEVGSSBhbmQgSUJNIElFRUUx
Mjc1IFBvd2VyUEMKIHBsYXRmb3Jtcy4KZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgppbmRleCA3MDVkNzNmYWIuLmI5
ODgzNjJkZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAtMjU1Niw4ICsyNTU2LDggQEAgbW9kdWxlID0g
ewogfTsKIAogbW9kdWxlID0gewotICBuYW1lID0gdHBtOwotICBjb21tb24gPSBjb21tYW5kcy90
cG0uYzsKKyAgbmFtZSA9IHRwbV92ZXJpZmllcjsKKyAgY29tbW9uID0gY29tbWFuZHMvdHBtX3Zl
cmlmaWVyLmM7CiAgIGVmaSA9IGNvbW1hbmRzL2VmaS90cG0uYzsKICAgZW5hYmxlID0gZWZpOwog
fTsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy90cG0uYyBiL2dydWItY29yZS9jb21t
YW5kcy90cG1fdmVyaWZpZXIuYwpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5hbWUgZnJvbSBncnVi
LWNvcmUvY29tbWFuZHMvdHBtLmMKcmVuYW1lIHRvIGdydWItY29yZS9jb21tYW5kcy90cG1fdmVy
aWZpZXIuYwppbmRleCAzMjQ0MjNlZjguLjUxNDE5NTE4ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3RwbS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy90cG1fdmVyaWZpZXIuYwpA
QCAtODgsMTMgKzg4LDEzIEBAIGdydWJfdHBtX3ZlcmlmeV9zdHJpbmcgKGNoYXIgKnN0ciwgZW51
bSBncnViX3ZlcmlmeV9zdHJpbmdfdHlwZSB0eXBlKQogfQogCiBzdHJ1Y3QgZ3J1Yl9maWxlX3Zl
cmlmaWVyIGdydWJfdHBtX3ZlcmlmaWVyID0gewotICAubmFtZSA9ICJ0cG0iLAorICAubmFtZSA9
ICJ0cG1fdmVyaWZpZXIiLAogICAuaW5pdCA9IGdydWJfdHBtX3ZlcmlmeV9pbml0LAogICAud3Jp
dGUgPSBncnViX3RwbV92ZXJpZnlfd3JpdGUsCiAgIC52ZXJpZnlfc3RyaW5nID0gZ3J1Yl90cG1f
dmVyaWZ5X3N0cmluZywKIH07CiAKLUdSVUJfTU9EX0lOSVQgKHRwbSkKK0dSVUJfTU9EX0lOSVQg
KHRwbV92ZXJpZmllcikKIHsKICAgLyoKICAgICogRXZlbiB0aG91Z2ggdGhpcyBub3cgY2FsbHMg
aWJtdnRwbSdzIGdydWJfdHBtX3ByZXNlbnQoKSBmcm9tIEdSVUJfTU9EX0lOSVQoKSwKQEAgLTEw
Nyw3ICsxMDcsNyBAQCBHUlVCX01PRF9JTklUICh0cG0pCiAgIGdydWJfdmVyaWZpZXJfcmVnaXN0
ZXIgKCZncnViX3RwbV92ZXJpZmllcik7CiB9CiAKLUdSVUJfTU9EX0ZJTkkgKHRwbSkKK0dSVUJf
TU9EX0ZJTkkgKHRwbV92ZXJpZmllcikKIHsKICAgaWYgKCFncnViX3RwbV9wcmVzZW50KCkpCiAg
ICAgcmV0dXJuOwotLSAKMi40Ni4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
