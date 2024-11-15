Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 719B7D6DDED
	for <grub-devel@archiver.kernel.org>; Fri, 15 Nov 2024 10:04:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tBtBh-0004F6-Bt; Fri, 15 Nov 2024 05:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tBtBe-0004Bb-1P
 for grub-devel@gnu.org; Fri, 15 Nov 2024 05:04:22 -0500
Received: from relay4.mymailcheap.com ([137.74.80.154])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffbai@aosc.io>) id 1tBtBb-0001ol-L8
 for grub-devel@gnu.org; Fri, 15 Nov 2024 05:04:21 -0500
Received: from nf1.mymailcheap.com (nf1.mymailcheap.com [51.75.14.91])
 by relay4.mymailcheap.com (Postfix) with ESMTPS id EEFC320517;
 Fri, 15 Nov 2024 10:04:13 +0000 (UTC)
Received: from mail20.mymailcheap.com (mail20.mymailcheap.com [51.83.111.147])
 by nf1.mymailcheap.com (Postfix) with ESMTPSA id 63ACF40085;
 Fri, 15 Nov 2024 10:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=aosc.io; s=default;
 t=1731665053; bh=BC3utxOfDAv+MIvzkm2sHR6NKru96Q7CuRUKawUndic=;
 h=From:To:Cc:Subject:Date:From;
 b=HosfcBJj1EEfBUOtPw6zhnq+EjLs5hyqa+UhT2Ck/M0LE7+k2sQPd+6c9qWqwd6db
 RraPc8ioP45JC6c8cL67jIQeZowEIoZL8oL3G1UW0oQkpRkwo84v7/loWZGwpq7YjD
 Bcct7UDr0NcauWg2Y63t8AOBr+TJBoch0yfuiiLc=
Received: from JellyNote.localdomain (unknown [38.179.66.19])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mail20.mymailcheap.com (Postfix) with ESMTPSA id 2C16040584;
 Fri, 15 Nov 2024 10:04:09 +0000 (UTC)
From: Mingcong Bai <jeffbai@aosc.io>
To: grub-devel@gnu.org
Cc: sakiiily@aosc.io, cyan@cyano.uk, chenx97@aosc.io, jeffbai@aosc.io,
 fsf@live.com
Subject: [PATCH] menu: add GRUB_RIGHT_TO_SELECT to toggle
 select-by-right-arrow-key
Date: Fri, 15 Nov 2024 18:04:03 +0800
Message-ID: <20241115100403.6305-1-jeffbai@aosc.io>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-Spamd-Result: default: False [1.40 / 10.00]; MID_CONTAINS_FROM(1.00)[];
 R_MISSING_CHARSET(0.50)[]; MIME_GOOD(-0.10)[text/plain];
 FREEMAIL_ENVRCPT(0.00)[live.com]; ARC_NA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[];
 ASN(0.00)[asn:16276, ipnet:51.83.0.0/16, country:FR];
 MIME_TRACE(0.00)[0:+]; RCVD_COUNT_ONE(0.00)[1];
 FROM_EQ_ENVFROM(0.00)[]; FUZZY_RATELIMITED(0.00)[rspamd.com];
 RCPT_COUNT_FIVE(0.00)[6]; FROM_HAS_DN(0.00)[];
 SPFBL_URIBL_EMAIL_FAIL(0.00)[jeffbai.aosc.io:server
 fail,sakiiily.aosc.io:server fail]; TO_DN_NONE(0.00)[];
 FREEMAIL_CC(0.00)[aosc.io,cyano.uk,live.com];
 TO_MATCH_ENVRCPT_SOME(0.00)[]; RCVD_TLS_ALL(0.00)[]
X-Rspamd-Server: nf1.mymailcheap.com
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 63ACF40085
Received-SPF: pass client-ip=137.74.80.154; envelope-from=jeffbai@aosc.io;
 helo=relay4.mymailcheap.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
YmxlIHJpZ2h0CmFycm93IGtleSBmb3Igc2VsZWN0aW5nIG1lbnUgaXRlbXMuCgpDby1kZXZlbG9w
ZWQtYnk6IE1hZyBNZWxsIDxzYWtpaWlseUBhb3NjLmlvPgpTaWduZWQtb2ZmLWJ5OiBNaW5nY29u
ZyBCYWkgPGplZmZiYWlAYW9zYy5pbz4KLS0tCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgfCAg
NCArKysrCiBncnViLWNvcmUvbm9ybWFsL21lbnUuYyAgfCAyMCArKysrKysrKysrKysrKysrKy0t
LQogdXRpbC9ncnViLW1rY29uZmlnLmluICAgIHwgIDMgKystCiB1dGlsL2dydWIuZC8wMF9oZWFk
ZXIuaW4gfCAgNiArKysrKysKIDQgZmlsZXMgY2hhbmdlZCwgMjkgaW5zZXJ0aW9ucygrKSwgNCBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhp
CmluZGV4IGFjZjZmNDQyOC4uN2FlNGY0ODg2IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQor
KysgYi9kb2NzL2dydWIudGV4aQpAQCAtMTU5Myw2ICsxNTkzLDEwIEBAIFRoaXMgb3B0aW9uIG1h
eSBiZSBzZXQgdG8gYSBsaXN0IG9mIEdSVUIgbW9kdWxlIG5hbWVzIHNlcGFyYXRlZCBieSBzcGFj
ZXMuCiBFYWNoIG1vZHVsZSB3aWxsIGJlIGxvYWRlZCBhcyBlYXJseSBhcyBwb3NzaWJsZSwgYXQg
dGhlIHN0YXJ0IG9mCiBAZmlsZXtncnViLmNmZ30uCiAKK0BpdGVtIEdSVUJfUklHSFRfVE9fU0VM
RUNUCitUaGlzIG9wdGlvbiBtYXkgYmUgc2V0IHRvIHNwZWNpZnkgd2hldGhlciB0aGUgcmlnaHQg
YXJyb3cga2V5IG1heSBiZSB1c2VkCit0byBtYWtlIGEgc2VsZWN0aW9uLiBUaGlzIG9wdGlvbiBk
ZWZhdWx0cyB0byBAc2FtcHt0cnVlfS4KKwogQGVuZCB0YWJsZQogCiBUaGUgZm9sbG93aW5nIG9w
dGlvbnMgYXJlIHN0aWxsIGFjY2VwdGVkIGZvciBjb21wYXRpYmlsaXR5IHdpdGggZXhpc3RpbmcK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvbWVudS5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9t
ZW51LmMKaW5kZXggNmE5MGUwOTFmLi43ODU2NmIyNjQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9u
b3JtYWwvbWVudS5jCisrKyBiL2dydWItY29yZS9ub3JtYWwvbWVudS5jCkBAIC0zMiw2ICszMiw3
IEBACiAjaW5jbHVkZSA8Z3J1Yi9zY3JpcHRfc2guaD4KICNpbmNsdWRlIDxncnViL2dmeHRlcm0u
aD4KICNpbmNsdWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1Yi9lbnYuaD4KIAogLyogVGlt
ZSB0byBkZWxheSBhZnRlciBkaXNwbGF5aW5nIGFuIGVycm9yIG1lc3NhZ2UgYWJvdXQgYSBkZWZh
dWx0L2ZhbGxiYWNrCiAgICBlbnRyeSBmYWlsaW5nIHRvIGJvb3QuICAqLwpAQCAtNTc5LDExICs1
ODAsMTYgQEAgcnVuX21lbnUgKGdydWJfbWVudV90IG1lbnUsIGludCBuZXN0ZWQsIGludCAqYXV0
b19ib290LCBpbnQgKm5vdGlmeV9ib290KQogICBpbnQgZGVmYXVsdF9lbnRyeSwgY3VycmVudF9l
bnRyeTsKICAgaW50IHRpbWVvdXQ7CiAgIGVudW0gdGltZW91dF9zdHlsZSB0aW1lb3V0X3N0eWxl
OworICBib29sIHJpZ2h0X3RvX3NlbGVjdDsKIAogICAqbm90aWZ5X2Jvb3QgPSAxOwogCiAgIGRl
ZmF1bHRfZW50cnkgPSBnZXRfZW50cnlfbnVtYmVyIChtZW51LCAiZGVmYXVsdCIpOwogCisgIC8q
IFJlYWQgaWYgdGhlIHJpZ2h0IGFycm93IGtleSBpcyBlbmFibGVkIGZvciBzZWxlY3Rpb24uIERl
ZmF1bHQgdG8gYHRydWUnCisgICAgIGlmIHVuc2V0LiAqLworICByaWdodF90b19zZWxlY3QgPSBn
cnViX2Vudl9nZXRfYm9vbCAoInJpZ2h0X3RvX3NlbGVjdCIsIHRydWUpOworCiAgIC8qIElmIERF
RkFVTFRfRU5UUlkgaXMgbm90IHdpdGhpbiB0aGUgbWVudSBlbnRyaWVzLCBmYWxsIGJhY2sgdG8K
ICAgICAgdGhlIGZpcnN0IGVudHJ5LiAgKi8KICAgaWYgKGRlZmF1bHRfZW50cnkgPCAwIHx8IGRl
ZmF1bHRfZW50cnkgPj0gbWVudS0+c2l6ZSkKQEAgLTc2Miw5ICs3NjgsMTcgQEAgcnVuX21lbnUg
KGdydWJfbWVudV90IG1lbnUsIGludCBuZXN0ZWQsIGludCAqYXV0b19ib290LCBpbnQgKm5vdGlm
eV9ib290KQogCSAgICBjYXNlICdccic6CiAJICAgIGNhc2UgR1JVQl9URVJNX0tFWV9SSUdIVDoK
IAkgICAgY2FzZSBHUlVCX1RFUk1fQ1RSTCB8ICdmJzoKLQkgICAgICBtZW51X2ZpbmkgKCk7Ci0g
ICAgICAgICAgICAgICphdXRvX2Jvb3QgPSAwOwotCSAgICAgIHJldHVybiBjdXJyZW50X2VudHJ5
OworCSAgICAgIC8qIFJpZ2h0IGFycm93IGtleSB0byBzZWxlY3Qgb25seSB3aGVuIGJvb2xlYW4g
dmFsdWUKKwkJIGByaWdodF90b19zZWxlY3QnIGlzIHNldCB0byBgdHJ1ZScgb3Igbm90IHNwZWNp
ZmllZAorCQkgKGRlZmF1bHRzIHRvIGB0cnVlJykuICovCisJICAgICAgaWYgKChjICE9IEdSVUJf
VEVSTV9LRVlfUklHSFQpIHx8CisJCSAgcmlnaHRfdG9fc2VsZWN0KQorCQl7CisJCSAgbWVudV9m
aW5pICgpOworCQkgICphdXRvX2Jvb3QgPSAwOworCQkgIHJldHVybiBjdXJyZW50X2VudHJ5Owor
CQl9CisJICAgICAgYnJlYWs7CiAKIAkgICAgY2FzZSBHUlVCX1RFUk1fRVNDOgogCSAgICAgIGlm
IChuZXN0ZWQpCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWcuaW4gYi91dGlsL2dydWIt
bWtjb25maWcuaW4KaW5kZXggNzNhOTczYjI1Li5iMTViZmMxM2EgMTAwNjQ0Ci0tLSBhL3V0aWwv
Z3J1Yi1ta2NvbmZpZy5pbgorKysgYi91dGlsL2dydWItbWtjb25maWcuaW4KQEAgLTI1NCw3ICsy
NTQsOCBAQCBleHBvcnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9FTkFCTEVfQ1JZUFRPRElTSyBc
CiAgIEdSVUJfQkFEUkFNIFwKICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUIFwKLSAgR1JVQl9E
SVNBQkxFX1NVQk1FTlUKKyAgR1JVQl9ESVNBQkxFX1NVQk1FTlUgXAorICBHUlVCX1JJR0hUX1RP
X1NFTEVDVAogCiBpZiB0ZXN0ICJ4JHtncnViX2NmZ30iICE9ICJ4IjsgdGhlbgogICBybSAtZiAi
JHtncnViX2NmZ30ubmV3IgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluIGIv
dXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCmluZGV4IDVlMTdhOWRiNC4uMGFkZjg0MDE5IDEwMDY0
NAotLS0gYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KKysrIGIvdXRpbC9ncnViLmQvMDBfaGVh
ZGVyLmluCkBAIC0zNyw2ICszNyw3IEBAIGlmIFsgIngke0dSVUJfREVGQVVMVH0iID0gIngiIF0g
OyB0aGVuIEdSVUJfREVGQVVMVD0wIDsgZmkKIGlmIFsgIngke0dSVUJfREVGQVVMVH0iID0gInhz
YXZlZCIgXSA7IHRoZW4gR1JVQl9ERUZBVUxUPScke3NhdmVkX2VudHJ5fScgOyBmaQogaWYgWyAi
eCR7R1JVQl9USU1FT1VUfSIgPSAieCIgXSA7IHRoZW4gR1JVQl9USU1FT1VUPTUgOyBmaQogaWYg
WyAieCR7R1JVQl9HRlhNT0RFfSIgPSAieCIgXSA7IHRoZW4gR1JVQl9HRlhNT0RFPWF1dG8gOyBm
aQoraWYgWyAieCR7R1JVQl9SSUdIVF9UT19TRUxFQ1R9IiA9ICJ4IiBdIDsgdGhlbiBHUlVCX1JJ
R0hUX1RPX1NFTEVDVD10cnVlIDsgZmkKIAogaWYgWyAieCR7R1JVQl9ERUZBVUxUX0JVVFRPTn0i
ID0gIngiIF0gOyB0aGVuIEdSVUJfREVGQVVMVF9CVVRUT049IiRHUlVCX0RFRkFVTFQiIDsgZmkK
IGlmIFsgIngke0dSVUJfREVGQVVMVF9CVVRUT059IiA9ICJ4c2F2ZWQiIF0gOyB0aGVuIEdSVUJf
REVGQVVMVF9CVVRUT049JyR7c2F2ZWRfZW50cnl9JyA7IGZpCkBAIC0zNzMsMyArMzc0LDggQEAg
ZmkKIGlmIFsgIngke0dSVUJfQkFEUkFNfSIgIT0gIngiIF0gOyB0aGVuCiAgIGVjaG8gImJhZHJh
bSAke0dSVUJfQkFEUkFNfSIKIGZpCisKKyMgV2hldGhlciB0byBhbGxvdyBzZWxlY3Rpbmcgd2l0
aCB0aGUgcmlnaHQgYXJyb3cga2V5LgorY2F0IDw8IEVPRgorc2V0IHJpZ2h0X3RvX3NlbGVjdD0k
e0dSVUJfUklHSFRfVE9fU0VMRUNUfQorRU9GCi0tIAoyLjQ3LjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
