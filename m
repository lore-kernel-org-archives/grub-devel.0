Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E189CD43FEB
	for <grub-devel@archiver.kernel.org>; Mon, 18 Nov 2024 08:05:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tCwko-0005ic-DL; Mon, 18 Nov 2024 03:05:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tCwkH-0005gt-Qo
 for grub-devel@gnu.org; Mon, 18 Nov 2024 03:04:29 -0500
Received: from relay4.mymailcheap.com ([137.74.80.154])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tCwkF-0008LX-Pj
 for grub-devel@gnu.org; Mon, 18 Nov 2024 03:04:29 -0500
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay4.mymailcheap.com (Postfix) with ESMTPS id BB534202E4;
 Mon, 18 Nov 2024 08:04:25 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id 5D9B540085;
 Mon, 18 Nov 2024 08:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1731917065; bh=RHR4lCV3trVZL0vgr4iXEDuI11R+9B4hBeDXBBZnroc=;
 h=From:To:Cc:Subject:Date:From;
 b=gn68V4805sfPI8ldvIQKoaAjiz4fB5BOLPle1P9FAIhoqCb6Vi8JzDSCYRIvyWT+R
 8xe7ka7Xc/n1ZbyKKDV+5AdlzH1yjZZacfQ84iLhJ0DWSgLiBvMGfWQpRB4L+JIVaf
 qcbOITb3oPXB1tf7PxvOC48jc/uQ3pNhNpuSak+E=
Received: from JellyNote.localdomain (unknown [203.175.14.48])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 6BC324086E;
 Mon, 18 Nov 2024 08:04:22 +0000 (UTC)
From: Mingcong Bai <jeffbai@aosc.io>
To: grub-devel@gnu.org
Cc: sakiiily@aosc.io, cyan@cyano.uk, chenx97@aosc.io, fsf@live.com,
 Mingcong Bai <jeffbai@aosc.io>
Subject: [PATCH v2] menu: add GRUB_RIGHT_TO_SELECT to toggle
 select-by-right-arrow-key
Date: Mon, 18 Nov 2024 16:04:15 +0800
Message-ID: <20241118080415.669509-1-jeffbai@aosc.io>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-Spamd-Result: default: False [1.40 / 10.00]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; MIME_GOOD(-0.10)[text/plain];
 ARC_NA(0.00)[]; MIME_TRACE(0.00)[0:+]; TO_DN_SOME(0.00)[];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 RCVD_COUNT_ONE(0.00)[1]; RCVD_VIA_SMTP_AUTH(0.00)[];
 FUZZY_RATELIMITED(0.00)[rspamd.com];
 SPFBL_URIBL_EMAIL_FAIL(0.00)[jeffbai.aosc.io:server
 fail,sakiiily.aosc.io:server fail]; 
 FREEMAIL_CC(0.00)[aosc.io,cyano.uk,live.com];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_SOME(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[live.com]; RCVD_TLS_ALL(0.00)[]
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 5D9B540085
Received-SPF: pass client-ip=137.74.80.154; envelope-from=jeffbai@aosc.io;
 helo=relay4.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Tm9ybWFsbHksIEdSVUIgYWxsb3dzIHVzaW5nIGEgY29tYmluYXRpb24gb2YgdGhlIFJldHVybi9F
bnRlciAoYFxuJyBhbmQKYFxyJyksIEN0cmwtRiwgYW5kIHRoZSByaWdodCBhcnJvdyBrZXkgdG8g
c2VsZWN0IGEgbWVudSBpdGVtLiBIb3dldmVyLCBvbgpzb21lIGtleWJvYXJkcyAoZXNwZWNpYWxs
eSB0aG9zZSBoYWxmLWhlaWdodCBhcnJvdyBrZXlzIGZvdW5kIG9uIGxhcHRvcApjb21wdXRlcnMp
LCBpdCBpcyB2ZXJ5IGVhc3kgdG8gYWNjaWRlbnRhbGx5IHNlbGVjdCBhIG1lbnUgaXRlbSB3aGVu
IHRoZQp1c2VyIG1lYW50IHRvIHByZXNzIHRoZSB1cC9kb3duIGFycm93IGtleS4KCkltcGxlbWVu
dCBhbiBHUlVCX1JJR0hUX1RPX1NFTEVDVCBvcHRpb24gKGJvb2xlYW4pIHRvIGVuYWJsZS9kaXNh
YmxlIHJpZ2h0CmFycm93IGtleSBmb3Igc2VsZWN0aW5nIG1lbnUgaXRlbXMuCgotLS0KCkNoYW5n
ZXMgaW4gdjI6CgogICogRml4IGNvbW1lbnQgc3R5bGUuCiAgKiBGaXggaWYgY29uZGl0aW9uIHN0
eWxpbmcgZm9yIFRFUk1fS0VZX1JJR0hUIGRldGVjdGlvbiAoQXZuaXNoOiBJIGtlcHQKICAgIHRo
ZSBpbmRlbnRhdGlvbiBzdHlsZSwgYXMgaXQncyBjb25zaXN0ZW50IHdpdGggdGhlIHN0eWxpbmcg
aW4gdGhlCiAgICBURVJNX0tFWV9FU0MgY2FzZSBiZWxvdywgaW4gaG93IHRob3NlIGluZGVudGF0
aW9ucyB3ZXJlIHdyaXR0ZW4gZm9yCiAgICB0aGF0IGlmLWFuZC1icmVhayBicmFuY2gpLgoKQ28t
ZGV2ZWxvcGVkLWJ5OiBNYWcgTWVsbCA8c2FraWlpbHlAYW9zYy5pbz4KU2lnbmVkLW9mZi1ieTog
TWluZ2NvbmcgQmFpIDxqZWZmYmFpQGFvc2MuaW8+Ci0tLQogZG9jcy9ncnViLnRleGkgICAgICAg
ICAgIHwgIDQgKysrKwogZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMgIHwgMjMgKysrKysrKysrKysr
KysrKysrKystLS0KIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAgICB8ICAzICsrLQogdXRpbC9ncnVi
LmQvMDBfaGVhZGVyLmluIHwgIDYgKysrKysrCiA0IGZpbGVzIGNoYW5nZWQsIDMyIGluc2VydGlv
bnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2Nz
L2dydWIudGV4aQppbmRleCBhMjI1ZjlhODguLjA5ZDI1MTY1OSAxMDA2NDQKLS0tIGEvZG9jcy9n
cnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTE1OTYsNiArMTU5NiwxMCBAQCBUaGlz
IG9wdGlvbiBtYXkgYmUgc2V0IHRvIGEgbGlzdCBvZiBHUlVCIG1vZHVsZSBuYW1lcyBzZXBhcmF0
ZWQgYnkgc3BhY2VzLgogRWFjaCBtb2R1bGUgd2lsbCBiZSBsb2FkZWQgYXMgZWFybHkgYXMgcG9z
c2libGUsIGF0IHRoZSBzdGFydCBvZgogQGZpbGV7Z3J1Yi5jZmd9LgogCitAaXRlbSBHUlVCX1JJ
R0hUX1RPX1NFTEVDVAorVGhpcyBvcHRpb24gbWF5IGJlIHNldCB0byBzcGVjaWZ5IHdoZXRoZXIg
dGhlIHJpZ2h0IGFycm93IGtleSBtYXkgYmUgdXNlZAordG8gbWFrZSBhIHNlbGVjdGlvbi4gVGhp
cyBvcHRpb24gZGVmYXVsdHMgdG8gQHNhbXB7dHJ1ZX0uCisKIEBlbmQgdGFibGUKIAogVGhlIGZv
bGxvd2luZyBvcHRpb25zIGFyZSBzdGlsbCBhY2NlcHRlZCBmb3IgY29tcGF0aWJpbGl0eSB3aXRo
IGV4aXN0aW5nCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbm9ybWFsL21lbnUuYyBiL2dydWItY29y
ZS9ub3JtYWwvbWVudS5jCmluZGV4IDZhOTBlMDkxZi4uZDU0ZTVhNTNiIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbm9ybWFsL21lbnUuYworKysgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwpAQCAt
MzIsNiArMzIsNyBAQAogI2luY2x1ZGUgPGdydWIvc2NyaXB0X3NoLmg+CiAjaW5jbHVkZSA8Z3J1
Yi9nZnh0ZXJtLmg+CiAjaW5jbHVkZSA8Z3J1Yi9kbC5oPgorI2luY2x1ZGUgPGdydWIvZW52Lmg+
CiAKIC8qIFRpbWUgdG8gZGVsYXkgYWZ0ZXIgZGlzcGxheWluZyBhbiBlcnJvciBtZXNzYWdlIGFi
b3V0IGEgZGVmYXVsdC9mYWxsYmFjawogICAgZW50cnkgZmFpbGluZyB0byBib290LiAgKi8KQEAg
LTU3OSwxMSArNTgwLDE4IEBAIHJ1bl9tZW51IChncnViX21lbnVfdCBtZW51LCBpbnQgbmVzdGVk
LCBpbnQgKmF1dG9fYm9vdCwgaW50ICpub3RpZnlfYm9vdCkKICAgaW50IGRlZmF1bHRfZW50cnks
IGN1cnJlbnRfZW50cnk7CiAgIGludCB0aW1lb3V0OwogICBlbnVtIHRpbWVvdXRfc3R5bGUgdGlt
ZW91dF9zdHlsZTsKKyAgYm9vbCByaWdodF90b19zZWxlY3Q7CiAKICAgKm5vdGlmeV9ib290ID0g
MTsKIAogICBkZWZhdWx0X2VudHJ5ID0gZ2V0X2VudHJ5X251bWJlciAobWVudSwgImRlZmF1bHQi
KTsKIAorICAvKgorICAgKiBSZWFkIGlmIHRoZSByaWdodCBhcnJvdyBrZXkgaXMgZW5hYmxlZCBm
b3Igc2VsZWN0aW9uLiBEZWZhdWx0IHRvIGB0cnVlJworICAgKiBpZiB1bnNldC4KKyAgICovCisg
IHJpZ2h0X3RvX3NlbGVjdCA9IGdydWJfZW52X2dldF9ib29sICgicmlnaHRfdG9fc2VsZWN0Iiwg
dHJ1ZSk7CisKICAgLyogSWYgREVGQVVMVF9FTlRSWSBpcyBub3Qgd2l0aGluIHRoZSBtZW51IGVu
dHJpZXMsIGZhbGwgYmFjayB0bwogICAgICB0aGUgZmlyc3QgZW50cnkuICAqLwogICBpZiAoZGVm
YXVsdF9lbnRyeSA8IDAgfHwgZGVmYXVsdF9lbnRyeSA+PSBtZW51LT5zaXplKQpAQCAtNzYyLDkg
Kzc3MCwxOCBAQCBydW5fbWVudSAoZ3J1Yl9tZW51X3QgbWVudSwgaW50IG5lc3RlZCwgaW50ICph
dXRvX2Jvb3QsIGludCAqbm90aWZ5X2Jvb3QpCiAJICAgIGNhc2UgJ1xyJzoKIAkgICAgY2FzZSBH
UlVCX1RFUk1fS0VZX1JJR0hUOgogCSAgICBjYXNlIEdSVUJfVEVSTV9DVFJMIHwgJ2YnOgotCSAg
ICAgIG1lbnVfZmluaSAoKTsKLSAgICAgICAgICAgICAgKmF1dG9fYm9vdCA9IDA7Ci0JICAgICAg
cmV0dXJuIGN1cnJlbnRfZW50cnk7CisJICAgICAgLyoKKwkgICAgICAgKiBSaWdodCBhcnJvdyBr
ZXkgdG8gc2VsZWN0IG9ubHkgd2hlbiBib29sZWFuIHZhbHVlCisJICAgICAgICogYHJpZ2h0X3Rv
X3NlbGVjdCcgaXMgc2V0IHRvIGB0cnVlJyBvciBub3Qgc3BlY2lmaWVkCisJICAgICAgICogKGRl
ZmF1bHRzIHRvIGB0cnVlJykuCisJICAgICAgICovCisJICAgICAgaWYgKChjICE9IEdSVUJfVEVS
TV9LRVlfUklHSFQpIHx8IHJpZ2h0X3RvX3NlbGVjdCkKKwkJeworCQkgIG1lbnVfZmluaSAoKTsK
KwkJICAqYXV0b19ib290ID0gMDsKKwkJICByZXR1cm4gY3VycmVudF9lbnRyeTsKKwkJfQorCSAg
ICAgIGJyZWFrOwogCiAJICAgIGNhc2UgR1JVQl9URVJNX0VTQzoKIAkgICAgICBpZiAobmVzdGVk
KQpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29uZmlnLmluIGIvdXRpbC9ncnViLW1rY29uZmln
LmluCmluZGV4IDMyYzQ4MGRhZS4uZDBlMGVmYmIxIDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtj
b25maWcuaW4KKysrIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCkBAIC0yNTUsNyArMjU1LDggQEAg
ZXhwb3J0IEdSVUJfREVGQVVMVCBcCiAgIEdSVUJfRU5BQkxFX0NSWVBUT0RJU0sgXAogICBHUlVC
X0JBRFJBTSBcCiAgIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCBcCi0gIEdSVUJfRElTQUJMRV9T
VUJNRU5VCisgIEdSVUJfRElTQUJMRV9TVUJNRU5VIFwKKyAgR1JVQl9SSUdIVF9UT19TRUxFQ1QK
IAogaWYgdGVzdCAieCR7Z3J1Yl9jZmd9IiAhPSAieCI7IHRoZW4KICAgcm0gLWYgIiR7Z3J1Yl9j
Zmd9Lm5ldyIKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiBiL3V0aWwvZ3J1
Yi5kLzAwX2hlYWRlci5pbgppbmRleCA2YTMxNmE1YmEuLjU0YjJmOWFhNyAxMDA2NDQKLS0tIGEv
dXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpA
QCAtMzcsNiArMzcsNyBAQCBpZiBbICJ4JHtHUlVCX0RFRkFVTFR9IiA9ICJ4IiBdIDsgdGhlbiBH
UlVCX0RFRkFVTFQ9MCA7IGZpCiBpZiBbICJ4JHtHUlVCX0RFRkFVTFR9IiA9ICJ4c2F2ZWQiIF0g
OyB0aGVuIEdSVUJfREVGQVVMVD0nJHtzYXZlZF9lbnRyeX0nIDsgZmkKIGlmIFsgIngke0dSVUJf
VElNRU9VVH0iID0gIngiIF0gOyB0aGVuIEdSVUJfVElNRU9VVD01IDsgZmkKIGlmIFsgIngke0dS
VUJfR0ZYTU9ERX0iID0gIngiIF0gOyB0aGVuIEdSVUJfR0ZYTU9ERT1hdXRvIDsgZmkKK2lmIFsg
Ingke0dSVUJfUklHSFRfVE9fU0VMRUNUfSIgPSAieCIgXSA7IHRoZW4gR1JVQl9SSUdIVF9UT19T
RUxFQ1Q9dHJ1ZSA7IGZpCiAKIGlmIFsgIngke0dSVUJfREVGQVVMVF9CVVRUT059IiA9ICJ4IiBd
IDsgdGhlbiBHUlVCX0RFRkFVTFRfQlVUVE9OPSIkR1JVQl9ERUZBVUxUIiA7IGZpCiBpZiBbICJ4
JHtHUlVCX0RFRkFVTFRfQlVUVE9OfSIgPSAieHNhdmVkIiBdIDsgdGhlbiBHUlVCX0RFRkFVTFRf
QlVUVE9OPScke3NhdmVkX2VudHJ5fScgOyBmaQpAQCAtMzU0LDMgKzM1NSw4IEBAIGZpCiBpZiBb
ICJ4JHtHUlVCX0JBRFJBTX0iICE9ICJ4IiBdIDsgdGhlbgogICBlY2hvICJiYWRyYW0gJHtHUlVC
X0JBRFJBTX0iCiBmaQorCisjIFdoZXRoZXIgdG8gYWxsb3cgc2VsZWN0aW5nIHdpdGggdGhlIHJp
Z2h0IGFycm93IGtleS4KK2NhdCA8PCBFT0YKK3NldCByaWdodF90b19zZWxlY3Q9JHtHUlVCX1JJ
R0hUX1RPX1NFTEVDVH0KK0VPRgotLSAKMi40Ny4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
