Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47E9FC48BF8
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 15:06:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdAF3-0002ny-R9; Thu, 22 Feb 2024 09:40:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAF0-0002nU-Ki
 for grub-devel@gnu.org; Thu, 22 Feb 2024 09:40:02 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAEy-0000Cz-D0
 for grub-devel@gnu.org; Thu, 22 Feb 2024 09:40:02 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59148 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1855142AbkBVOj5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Feb 2024 15:39:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Feb 2024 15:39:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] MULTIBOOT: Fix handling of errors in broken aout-kludge
Message-ID: <20240222143956.b66sk7eou37opel3@tomti.i.net-space.pl>
References: <CAEaD8JMZ2RgZfWS-o7LbttYXsu9wtU=kXEQDboWm9qywXMYFBA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMZ2RgZfWS-o7LbttYXsu9wtU=kXEQDboWm9qywXMYFBA@mail.gmail.com>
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

PiBPbiBUdWUsIEZlYiAyMCwgMjAyNCBhdCAwMToxNDo0MlBNICswMzAwLCBWbGFkaW1pciAncGhj
b2RlcicgU2VyYmluZW5rbyB3cm90ZToKPiBDdXJyZW50IGNvZGUgaW4gc29tZSBjb2RlcGF0aHMg
bmVpdGhlciBkaXNjYXJkcyBub3IgcmVwb3J0cwo+IGVycm9ycy4gUHJvcGVybHkgc3VyZmFjZSB0
aGUgZXJyb3IKCllvdSBhcmUgZG9pbmcgbW9yZSB0aGFuIHRoYXQsIGkuZS4sIHNodWZmbGluZyBl
cnIgdmFyaWFibGUgZGVmaW5pdGlvbi4KRG8gd2UgcmVhbGx5IG5lZWQgdGhhdD8gSWYgeWVzIHBs
ZWFzZSBjcmVhdGUgc2VwYXJhdGUgcGF0Y2ggb3IgYWRkCmEgYmx1cmIgdG8gdGhlIGNvbW1pdCBt
ZXNzYWdlIGxpc3RpbmcgdGhhdCBjaGFuZ2UuCgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbG9hZGVyL2kz
ODYvbXVsdGlib290X21iaS5jIHwgNyArKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L211bHRpYm9vdF9tYmkuYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3Rf
bWJpLmMKPiBpbmRleCBmYWU1ZDZmYjguLmNlMTM4MWYwNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvbG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L211bHRpYm9vdF9tYmkuYwo+IEBAIC02OSw3ICs2OSw2IEBAIHN0YXRpYyBncnViX2Vycl90
Cj4gIGxvYWRfa2VybmVsIChncnViX2ZpbGVfdCBmaWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSwK
PiAgCSAgICAgY2hhciAqYnVmZmVyLCBzdHJ1Y3QgbXVsdGlib290X2hlYWRlciAqaGVhZGVyKQo+
ICB7Cj4gLSAgZ3J1Yl9lcnJfdCBlcnI7Cj4gICAgbWJpX2xvYWRfZGF0YV90IG1sZDsKPgo+ICAg
IG1sZC5maWxlID0gZmlsZTsKPiBAQCAtODEsMTIgKzgwLDE1IEBAIGxvYWRfa2VybmVsIChncnVi
X2ZpbGVfdCBmaWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSwKPgo+ICAgIGlmIChncnViX211bHRp
Ym9vdF9xdWlya3MgJiBHUlVCX01VTFRJQk9PVF9RVUlSS19CQURfS0xVREdFKQo+ICAgICAgewo+
ICsgICAgICBncnViX2Vycl90IGVycjsKClBsZWFzZSBhZGQgZW1wdHkgbGluZSBoZXJlLi4uCgo+
ICAgICAgICBlcnIgPSBncnViX211bHRpYm9vdF9sb2FkX2VsZiAoJm1sZCk7CgouLi4gb3IuLi4K
CmdydWJfZXJyX3QgZXJyID0gZ3J1Yl9tdWx0aWJvb3RfbG9hZF9lbGYgKCZtbGQpOwoKLi4uYW5k
IHRoYW4gZW1wdHkgbGluZSBhZnRlciBpdC4uLgoKPiAgICAgICAgaWYgKGVyciA9PSBHUlVCX0VS
Ul9OT05FKSB7Cj4gIAlyZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAgICAgICAgfQo+ICAgICAgICBp
ZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fT1MgJiYgKGhlYWRlci0+ZmxhZ3MgJiBNVUxUSUJP
T1RfQU9VVF9LTFVER0UpKQo+IC0JZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7Cj4gKwlncnVi
X2Vycm5vID0gZXJyID0gR1JVQl9FUlJfTk9ORTsKPiArICAgICAgaWYgKGVycikKCkV2ZW4gaWYg
dGhhdCB3b3JrcyBJIHByZWZlciB0byBiZSBmdWxseSBjb3JyZWN0Li4uCgppZiAoZXJyICE9IEdS
VUJfRVJSX05PTkUpCgo+ICsJcmV0dXJuIGVycjsKPiAgICAgIH0KPiAgICBpZiAoaGVhZGVyLT5m
bGFncyAmIE1VTFRJQk9PVF9BT1VUX0tMVURHRSkKPiAgICAgIHsKPiBAQCAtOTcsNiArOTksNyBA
QCBsb2FkX2tlcm5lbCAoZ3J1Yl9maWxlX3QgZmlsZSwgY29uc3QgY2hhciAqZmlsZW5hbWUsCj4g
ICAgICAgIGdydWJfc2l6ZV90IGNvZGVfc2l6ZTsKPiAgICAgICAgdm9pZCAqc291cmNlOwo+ICAg
ICAgICBncnViX3JlbG9jYXRvcl9jaHVua190IGNoOwo+ICsgICAgICBncnViX2Vycl90IGVycjsK
Pgo+ICAgICAgICBpZiAoaGVhZGVyLT5ic3NfZW5kX2FkZHIpCj4gIAljb2RlX3NpemUgPSAoaGVh
ZGVyLT5ic3NfZW5kX2FkZHIgLSBoZWFkZXItPmxvYWRfYWRkcik7CgpEYW5pZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
