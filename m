Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A043C83F2F
	for <grub-devel@archiver.kernel.org>; Thu, 31 Aug 2023 17:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qblM0-0007ro-Qr; Thu, 31 Aug 2023 13:21:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblLu-0007qz-UZ
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:21:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qblLs-00075G-KK
 for grub-devel@gnu.org; Thu, 31 Aug 2023 13:21:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46686 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2193752AbjHaRVA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 31 Aug 2023 19:21:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 31 Aug 2023 19:20:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "daan.j.demeyer@gmail.com" <daan.j.demeyer@gmail.com>,
 "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH v5 00/16] Support searching by PARTUUID and PARTLABEL
Message-ID: <20230831172058.2ojxenpfjiqtsnpa@tomti.i.net-space.pl>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230830142631.ccwslopiwcl4gjmb@tomti.i.net-space.pl>
 <7cd7e4bff91d926af64163fc2dc1eb72f1972480.camel@rtsoft.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7cd7e4bff91d926af64163fc2dc1eb72f1972480.camel@rtsoft.de>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gVGh1LCBBdWcgMzEsIDIwMjMgYXQgMDk6NTM6NTRBTSArMDAwMCwgVml0YWx5IEt1em1pY2hl
diB3cm90ZToKPiBIaSBEYW5pZWwsCj4KPiBPbiBXZWQsIDIwMjMtMDgtMzAgYXQgMTY6MjYgKzAy
MDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+IEFkZGluZyBEYWFuIHdobyBzZW50IHNpbWlsYXIg
cGF0Y2ggYSBkYXkgZWFybGllci4uLgo+ID4KPiA+IE9uIFR1ZSwgQXVnIDIyLCAyMDIzIGF0IDEx
OjM5OjA4UE0gKzAyMDAsIFZpdGFseSBLdXptaWNoZXYgd3JvdGU6Cj4gPiA+IEltcHJvdmUgJ3Nl
YXJjaCcgZ3J1Yi1zaGVsbCBjb21tYW5kIHdpdGggZnVuY3Rpb25hbGl0eSB0byBzZWFyY2gKPiA+
ID4gZm9yCj4gPiA+IGEgcGFydGl0aW9uIGJ5IFBBUlRVVUlEIGFuZCBQQVJUTEFCRUwgc3RyaW5n
cy4gVGhpcyBpcyB1c2VmdWwgZm9yCj4gPiA+IGVtYmVkZGVkIHN5c3RlbXMgd2hlcmUgRlNVVUlE
IGlzIG5vdCBndWFyYW50ZWVkIHRvIGJlIGNvbnN0YW50LAo+ID4gPiBlLmcuCj4gPiA+IGl0IGlz
IG5vdCBwcmVzZXJ2ZWQgYmV0d2VlbiBzeXN0ZW0gdXBkYXRlcywgYW5kIG1vZGlmeWluZyBncnVi
LmNmZwo+ID4gPiBpcyB1bmRlc2lyZWQuCj4gPiA+Cj4gPiA+IFNpZ25lZC1vZmYtYnk6IFZpdGFs
eSBLdXptaWNoZXYgPHZpdGFseS5rdXptaWNoZXZAcnRzb2Z0LmRlPgo+ID4KPiA+IFZpdGFseSwg
RGFhbiwgc29ycnksIHRoaXMgcGF0Y2ggc2V0IGlzIHRvbyBpbnRydXNpdmUgdG8gZ2V0IGl0IGlu
Cj4gPiB0aGlzCj4gPiBzdGFnZSBvZiBHUlVCIGRldmVsb3BtZW50LiBSaWdodCBub3cgd2UgYXJl
IGZvY3VzaW5nIG9uIGZpeGluZwo+ID4gdmFyaW91cwo+ID4gaXNzdWVzIGJlZm9yZSB0aGUgcmVs
ZWFzZS4gV2Ugc3RvcHBlZCB0YWtpbmcgbmV3IGZlYXR1cmVzIGJlZm9yZQo+ID4gMi4xMn5yYzEK
PiA+IGN1dC4gVGhvdWdoIEkgd291bGQgYmUgbW9yZSB0aGFuIGhhcHB5IHRvIHJldmlldyBhbmQg
dGFrZSB0aGUgcGF0Y2gKPiA+IHNldAo+ID4gYWZ0ZXIgdGhlIHJlbGVhc2UuCj4KPiBPay4KPiBQ
bGVhc2UgY29uc2lkZXIgdG8gaW5jbHVkZSAiW1BBVENIIHY1IDA0LzE2XSBpbmNsdWRlL2dydWIv
bWlzYy5oOiBGaXgKPiBlZGdlIGNhc2UgaW4gZ3J1Yl91dWlkY2FzZWNtcCgpIiBbMV0sIHdoaWNo
IGlzIGEgYnVnZml4IGZvciBleGlzdGluZwo+IGNvZGUuCj4gU2hvdWxkIEkgc2VuZCBpdCBzZXBh
cmF0ZWx5PwoKTm8sIHlvdSBzaG91bGQgbm90IGlmIHlvdSBhZ3JlZSB3aXRoIG15IGNvbW1lbnQg
YW5kIGNvbmRpdGlvbmFsIFJCLi4uCgo+IEkgdGhpbmsgaXQgbWFrZXMgc2Vuc2XCoHRvIGZvbGQg
c29tZSBwYXRjaGVzIHRvZ2V0aGVyLCBzbyB0aGF0IGlmIGFueSBvZgo+IGRpc3RybyBtYWludGFp
bmVycyB3b3VsZCBsaWtlIHRvIGluY2x1ZGUgdGhpcyBmdW5jdGlvbmFsaXR5LCB0aGV5IHdvdWxk
Cj4gbm90IG5lZWQgdG8gZGVhbCB3aXRoIHNvIG1hbnkgcGF0Y2hlcy4KClNvcnJ5LCBJIGNhbm5v
dCBjb21tZW50IG9uIHRoYXQgYmVjYXVzZSBJIGRpZCBub3QgaGF2ZSBhIHRpbWUgdG8gdGFrZQph
IGxvb2sgYXQgdGhlIHBhdGNoZXMuIEkgd2lsbCB0YWtlIGEgbG9vayBhdCB0aGVtIGFmdGVyIHRo
ZSByZWxlYXNlLgpNYXliZSBpZiBvdGhlcnMgaGFzIHNvbWUgdGltZSB3aWxsIHRha2UgYSBsb29r
IGF0IHRoZSBwYXRjaCBzZXQgZWFybGllci4KSSB0aGluayB5b3Ugc2hvdWxkIGNvbnNpZGVyIHRh
a2luZyBpbnRvIGFjY291bnQgVmxhZGltaXIncyBjb21tZW50cy4uLgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
