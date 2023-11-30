Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D27F9C4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 13:45:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hLP-0003R8-2P; Thu, 30 Nov 2023 08:44:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8hLM-0003NX-Lp
 for grub-devel@gnu.org; Thu, 30 Nov 2023 08:44:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8hLH-00009e-N0
 for grub-devel@gnu.org; Thu, 30 Nov 2023 08:44:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50856 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2206960AbjK3Noc (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 30 Nov 2023 14:44:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 30 Nov 2023 14:44:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
Subject: Re: [PATCH v7 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Message-ID: <20231130134431.cabb7wdbrkjqrpzt@tomti.i.net-space.pl>
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231127115853.718827-1-stefanb@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBOb3YgMjcsIDIwMjMgYXQgMDY6NTg6NDNBTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBDIGllZWUx
Mjc1IG1lbW9yeSBhbGxvY2F0b3IKPiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAo
UG93ZXJQQykgcmVnaW9uc19jbGFpbSBtZW1vcnkgYWxsb2NhdG9yCj4gdGhhdCB0YWtlcyBpbnRv
IGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwK
PiBzdWNoIGFzIHRoZSBnYXAgYmV0d2VlbiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1v
cnkgcmVnaW9ucyBiZXlvbmQKPiBhbiBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNl
bnQuIE90aGVyd2lzZSB0aG9zZSB0d28gY291bGQgYmUKPiBsb2FkZWQgaW50byByZXN0cmljdGVk
IG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+IGNvcnJ1cHRpb24g
b2YgdGhlIGZhZHVtcC4KPiAKPiBJIGFkanVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2Fk
IGluIGxvYWRlci9wb3dlcnBjL2llZWUxMjc1IHRvIHVzZQo+IHRoZSBuZXcgbWVtb3J5IGFsbG9j
YXRvciBvbmx5IG9uIFBvd2VyVk0gYW5kIFBvd2VyS1ZNIHNpbmNlIHRoaXMgY29kZSBpcwo+IHNo
YXJlZCB3aXRoIG90aGVyIHBsYXRmb3Jtcywgc3VjaCBhcyBvbGQgUG93ZXJNQUNzIGFuZCBpMzg2
LgoKVGhpcyB0aW1lIHRoZSBwYXRjaCBzZXQgYnJlYWtzIFNQQVJDIGJ1aWxkLi4uIDotKCBJIGFt
IGF0dGFjaGluZyB0aGUKcGF0Y2ggd2hpY2ggZml4ZXMgaXQgYW5kIHRoZW4gYWxsIGJ1aWxkcyBw
YXNzLiBQbGVhc2UgbWVyZ2UgdGhlIGZpeAppbnRvIHlvdXIgcGF0Y2ggc2V0IGFuZCByZXNlbmQg
aXQuCgpEYW5pZWwKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3
NS5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwppbmRleCBmZWYzY2NmMWEu
LjM2Y2EyZGJmYyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUu
YworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jCkBAIC01OTAsOCArNTkw
LDkgQEAgZ3J1Yl9pZWVlMTI3NV9jbGFpbSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qg
c2l6ZSwgdW5zaWduZWQgaW50IGFsaWduLAogICAgICpyZXN1bHQgPSBhcmdzLmJhc2U7CiAgIGlm
IChhcmdzLmJhc2UgPT0gSUVFRTEyNzVfQ0VMTF9JTlZBTElEKQogICAgIHJldHVybiAtMTsKLSAg
Z3J1Yl9kcHJpbnRmICgibW1hcCIsICJDTEFJTUVEOiAweCV4ICglZCBNaUIpICBzaXplOiAlZCBN
aUJcbiIsCi0JCWFyZ3MuYmFzZSwgYXJncy5iYXNlID4+IDIwLCBBTElHTl9VUChzaXplLCAxIDw8
IDIwKSA+PiAyMCk7CisgIGdydWJfZHByaW50ZiAoIm1tYXAiLCAiQ0xBSU1FRDogMHglIiBQUkl4
R1JVQl9JRUVFMTI3NV9DRUxMX1QgIiAoJSIKKwkJUFJJdUdSVUJfSUVFRTEyNzVfQ0VMTF9UICIg
TWlCKSAgc2l6ZTogJSIgUFJJdUdSVUJfU0laRSAiIE1pQlxuIiwKKwkJYXJncy5iYXNlLCBhcmdz
LmJhc2UgPj4gMjAsIEFMSUdOX1VQIChzaXplLCAxIDw8IDIwKSA+PiAyMCk7CiAgIHJldHVybiAw
OwogfQogCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9pZWVlMTI3
NS5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaAppbmRleCAzYzc2
ODNmYWQuLjRlYjIwNzAxOCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEy
NzUvaWVlZTEyNzUuaAorKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9pZWVlMTI3
NS5oCkBAIC0yNSw0ICsyNSw3IEBACiAjZGVmaW5lIEdSVUJfSUVFRTEyNzVfQ0VMTF9TSVpFT0Yg
NAogdHlwZWRlZiBncnViX3VpbnQzMl90IGdydWJfaWVlZTEyNzVfY2VsbF90OwogCisjZGVmaW5l
IFBSSXhHUlVCX0lFRUUxMjc1X0NFTExfVAlQUkl4R1JVQl9VSU5UMzJfVAorI2RlZmluZSBQUkl1
R1JVQl9JRUVFMTI3NV9DRUxMX1QJUFJJdUdSVUJfVUlOVDMyX1QKKwogI2VuZGlmIC8qICEgR1JV
Ql9JRUVFMTI3NV9NQUNISU5FX0hFQURFUiAqLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Nw
YXJjNjQvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2llZWUxMjc1
L2llZWUxMjc1LmgKaW5kZXggNGIxODQ2OGQ4Li5jY2M3MWFhYzYgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9zcGFyYzY0L2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL3Nw
YXJjNjQvaWVlZTEyNzUvaWVlZTEyNzUuaApAQCAtMjUsNiArMjUsOSBAQAogI2RlZmluZSBHUlVC
X0lFRUUxMjc1X0NFTExfU0laRU9GIDgKIHR5cGVkZWYgZ3J1Yl91aW50NjRfdCBncnViX2llZWUx
Mjc1X2NlbGxfdDsKIAorI2RlZmluZSBQUkl4R1JVQl9JRUVFMTI3NV9DRUxMX1QJUFJJeEdSVUJf
VUlOVDY0X1QKKyNkZWZpbmUgUFJJdUdSVUJfSUVFRTEyNzVfQ0VMTF9UCVBSSXVHUlVCX1VJTlQ2
NF9UCisKIC8qIEVuY29kaW5nIG9mICdtb2RlJyBhcmd1bWVudCB0byBncnViX2llZWUxMjc1X21h
cF9waHlzaWNhbCgpICovCiAjZGVmaW5lIElFRUUxMjc1X01BUF9XUklURQkweDAwMDEgLyogV3Jp
dGFibGUgKi8KICNkZWZpbmUgSUVFRTEyNzVfTUFQX1JFQUQJMHgwMDAyIC8qIFJlYWRhYmxlICov
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
