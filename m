Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0148C61DF4
	for <grub-devel@archiver.kernel.org>; Fri, 24 Nov 2023 21:32:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6dlh-0000pG-7c; Fri, 24 Nov 2023 16:31:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6dlZ-0000oi-Vz
 for grub-devel@gnu.org; Fri, 24 Nov 2023 16:31:17 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r6dlV-0002jf-8F
 for grub-devel@gnu.org; Fri, 24 Nov 2023 16:31:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45184 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206629AbjKXVbB (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Nov 2023 22:31:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Nov 2023 22:31:00 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 hbathini@linux.ibm.com, pavrampu@in.ibm.com, mpe@ellerman.id.au,
 cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
Subject: Re: [PATCH v6 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Message-ID: <20231124213100.kgalwoybiagst6zq@tomti.i.net-space.pl>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
 <20231123163852.37q2gqvfo6ub5ded@tomti.i.net-space.pl>
 <4afcfa7c-02b3-4970-9dfa-e8e4bae8fc37@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <4afcfa7c-02b3-4970-9dfa-e8e4bae8fc37@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBOb3YgMjQsIDIwMjMgYXQgMDI6MTA6MDVQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBPbiAxMS8yMy8yMyAxMTozOCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+ID4gT24gTW9u
LCBOb3YgMjAsIDIwMjMgYXQgMDk6NDk6NTdBTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToK
PiA+ID4gVGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgUG93ZXJQQyBpZWVlMTI3
NSBtZW1vcnkgYWxsb2NhdG9yCj4gPiA+IGZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhl
IChQb3dlclBDKSByZWdpb25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKPiA+ID4gdGhhdCB0YWtl
cyBpbnRvIGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUg
dXNlZCwKPiA+ID4gc3VjaCBhcyB0aGUgZ2FwIGJldHdlZW4gNjQwTUIgYW5kIDc2OE1CIGFzIHdl
bGwgYXMgbWVtb3J5IHJlZ2lvbnMgYmV5b25kCj4gPiA+IGFuIGFkZHJlc3MgaW4gY2FzZSBhbiBm
YWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3aXNlIHRob3NlIHR3byBjb3VsZCBiZQo+ID4gPiBsb2Fk
ZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFz
aCBvcgo+ID4gPiBjb3JydXB0aW9uIG9mIHRoZSBmYWR1bXAuCj4gPiA+Cj4gPiA+IEkgYWRqdXN0
ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQgaW4gbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUg
dG8gdXNlIHRoZQo+ID4gPiBuZXcgbWVtb3J5IGFsbG9jYXRvciBvbmx5IG9uIFBvd2VyVk0gYW5k
IFBvd2VyS1ZNIHNpbmNlIHRoaXMgY29kZSBpcyBzaGFyZWQKPiA+ID4gd2l0aCBvdGhlciBwbGF0
Zm9ybXMsIHN1Y2ggYXMgb2xkIFBvd2VyTUFDcy4KPiA+Cj4gPiBTYWRseSB5b3VyIHBhdGNoIHNl
dCBicmVha3MgYXQgbGVhc3QgaTM4Ni9pZWVlMTI3NSBidWlsZC4uLgo+ID4KPiA+ICAgIC4vY29u
ZmlndXJlIC0tdGFyZ2V0PWkzODYgLS13aXRoLXBsYXRmb3JtPWllZWUxMjc1IC4uLgo+ID4gICAg
bWFrZQo+ID4KPiA+ICAgIGtlcm4vaWVlZTEyNzUvY21haW4uYzogSW4gZnVuY3Rpb24g4oCYZ3J1
Yl9pZWVlMTI3NV9maW5kX29wdGlvbnPigJk6Cj4gPiAgICBrZXJuL2llZWUxMjc1L2NtYWluLmM6
MTk5OjMxOiBlcnJvcjog4oCYR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTeKAmSB1bmRlY2xh
cmVkIChmaXJzdCB1c2UgaW4gdGhpcyBmdW5jdGlvbikKPiA+ICAgICAgICAgICBncnViX2llZWUx
Mjc1X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKTsKPiA+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBefn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+Cj4g
Pgo+ID4gLi4uIG9yLi4uCj4gPgo+ID4gICAga2Vybi9pZWVlMTI3NS9pbml0LmM6MzIyOjE6IGVy
cm9yOiBubyBwcmV2aW91cyBwcm90b3R5cGUgZm9yIOKAmGdydWJfcmVnaW9uc19jbGFpbeKAmSBb
LVdlcnJvcj1taXNzaW5nLXByb3RvdHlwZXNdCj4gPiAgICAgIDMyMiB8IGdydWJfcmVnaW9uc19j
bGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwKPiA+ICAgICAgICAg
IHwgXn5+fn5+fn5+fn5+fn5+fn5+Cj4gPiAgICBrZXJuL2llZWUxMjc1L2luaXQuYzogSW4gZnVu
Y3Rpb24g4oCYZ3J1Yl9yZWdpb25zX2NsYWlt4oCZOgo+ID4gICAga2Vybi9pZWVlMTI3NS9pbml0
LmM6NTEwOjEwOiBlcnJvcjogaW52YWxpZCB1c2Ugb2YgdW5kZWZpbmVkIHR5cGUg4oCYc3RydWN0
IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdOKAmQo+ID4gICAgICA1MTAgfCAgIGlmIChyY3ItPmFsaWdu
KQo+ID4gICAgICAgICAgfCAgICAgICAgICBefgo+ID4gICAgSW4gZmlsZSBpbmNsdWRlZCBmcm9t
IC4uL2luY2x1ZGUvZ3J1Yi9kbC5oOjI5LAo+ID4gICAgICAgICAgICAgICAgICAgICBmcm9tIGtl
cm4vaWVlZTEyNzUvaW5pdC5jOjIzOgo+ID4gICAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTEyOjUz
OiBlcnJvcjogaW52YWxpZCB1c2Ugb2YgdW5kZWZpbmVkIHR5cGUg4oCYc3RydWN0IHJlZ2lvbnNf
Y2xhaW1fcmVxdWVzdOKAmQo+ID4gICAgICA1MTIgfCAgICAgICBncnViX3VpbnQ2NF90IGFsaWdu
X2FkZHIgPSBBTElHTl9VUCAoYWRkciwgcmNyLT5hbGlnbik7Cj4gPiAgICAgICAgICB8ICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBefgo+ID4gICAg
Li4vaW5jbHVkZS9ncnViL21pc2MuaDozMTozNzogbm90ZTogaW4gZGVmaW5pdGlvbiBvZiBtYWNy
byDigJhBTElHTl9VUOKAmQo+ID4gICAgICAgMzEgfCAgICAgICAgICgoKGFkZHIpICsgKHR5cGVv
ZiAoYWRkcikpIChhbGlnbikgLSAxKSAmIH4oKHR5cGVvZiAoYWRkcikpIChhbGlnbikgLSAxKSkK
PiA+ICAgICAgICAgIHwgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXn5+fn4K
PiA+ICAgIC4uLgo+ID4KPiA+IFBsZWFzZSBmaXggdGhlc2UgaXNzdWVzLi4uCj4KPiBUaGlzIHJl
cXVpcmVkIHR3byBmaXhlczoKPiAtIG1vdmUgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUv
YWxsb2MuaCB0bwo+IGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5oCj4gLSBtb3ZlIHRoZSAy
IG5ldyAjZGVmaW5lcyBmb3IgUE9XRVJfVk0gYW5kIEtWTSBvdXQgb2YgI2lmZGVmIF9fcG93ZXJw
Y19fCgpJIHRoaW5rIHdlIG5lZWQgc29tZSBtb3JlICNpZmRlZiBfX3Bvd2VycGNfXyBpbnN0ZWFk
LCBlLmcuIGFyb3VuZApncnViX2llZWUxMjc1X3NldF9mbGFnKEdSVUJfSUVFRTEyNzVfRkxBR19Q
T1dFUl9LVk0pLgoKPiAgQ2FuIEkga2VlcCB5b3VyIFJldmlld2VkLWJ5IHRhZ3M/CgpJZiBjaGFu
Z2VzIGFyZSBub3QgdGhhdCBiaWcgYW5kIHlvdSBwcm92aWRlIGdpdCByYW5nZS1kaWZmIHRoZW4g
eWVzLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
