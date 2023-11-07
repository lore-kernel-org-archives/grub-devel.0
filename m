Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3BAE9C4332F
	for <grub-devel@archiver.kernel.org>; Tue,  7 Nov 2023 18:15:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0QbC-00040R-9k; Tue, 07 Nov 2023 13:14:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0Qb1-0003wp-Px
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:14:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0Qb0-0003Qq-G4
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:14:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39078 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200754AbjKGSOb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 7 Nov 2023 19:14:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 7 Nov 2023 19:14:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] acpi: Mark MADT entries as packed.
Message-ID: <20231107181429.lzgvw4kfoazsqpvl@tomti.i.net-space.pl>
References: <CAEaD8JMLsYauLmh46t8vcVTf8cdMV0LVbfOLD3+GVuAyi4-KrQ@mail.gmail.com>
 <20231106170410.bnm6lb6qz763brzk@tomti.i.net-space.pl>
 <CAEaD8JPMDTMKdAmxEQjP2zfF2y8TxQVBvs6VrvPBQrmOOo6z4A@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JPMDTMKdAmxEQjP2zfF2y8TxQVBvs6VrvPBQrmOOo6z4A@mail.gmail.com>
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

T24gTW9uLCBOb3YgMDYsIDIwMjMgYXQgMDg6NDM6MjlQTSArMDEwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gTGUgbHVuLiA2IG5vdi4gMjAyMywgMTg6MDQsIERhbmll
bCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gYSDDqWNyaXTCoDoKPiAgICAgIE9uIFR1ZSwg
T2N0IDMxLCAyMDIzIGF0IDA4OjIwOjE0UE0gKzAxMDAsIFZsYWRpbWlyICdwaGNvZGVyJwo+ICAg
ICAgU2VyYmluZW5rbyB3cm90ZToKPiAgICAgID4gRnJvbSA5ZDAzYWIwNGRmM2I3MjMwNThmYjBi
N2MzMDU3NmUxMzMwY2JhZDVkIE1vbiBTZXAgMTcgMDA6MDA6MDAKPiAgICAgIDIwMDEKPiAgICAg
ID4gRnJvbTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gICAgICA+
IERhdGU6IFR1ZSwgMzEgT2N0IDIwMjMgMTg6Mjc6MTkgKzAxMDAKPiAgICAgID4gU3ViamVjdDog
W1BBVENIXSBhY3BpOiBNYXJrIE1BRFQgZW50cmllcyBhcyBwYWNrZWQuCj4gICAgICA+Cj4gICAg
ICA+IE5vIGFsaWdubWVudCBpcyBndWFyYW50ZWVkIGFuZCBpbiBmYWN0IG9uIG15IGlhNjQgc2Fw
aWMgaXMgYWxpZ25lZAo+ICAgICAgPiB0byA0IGJ5dGVzIGluc3RlYWQgb2YgOCBhbmQgY2F1c2Vz
IGEgdHJhcC4gSXQgYWZmZWN0cyBvbmx5IHJhcmVseQo+ICAgICAgdXNlZAo+ICAgICAgPiBsc2Fj
cGkgY29tbWFuZCBhbmQgc28gd2VudCB1bm5vdGljZWQuCj4KPiAgICAgIEF0IGxlYXN0IHlvdSBt
aXNzZWQgZ3J1Yl9hY3BpX21hZHRfZW50cnlfaGVhZGVyIHN0cnVjdC4gSXQgc2hvdWxkCj4gICAg
ICBoYXZlCj4gICAgICBwYWNrZWQgYXR0cmlidXRlIHRvby4KPiBOb3BlLiBJdCBoYXMgb25seSB1
aW50OC4gU28gbm8gbmVlZCBmb3IgcGFja2VkCgpTb3JyeSwgSSBkaWQgbm90IHRha2UgYSBsb29r
IGF0IHRoZSB0eXBlcy4gWWVhaCwgeW91IGFyZSByaWdodC4KVGhpcyB3aWxsIG5vdCBjaGFuZ2Ug
YW55dGhpbmcuIFRob3VnaCBJIHdvdWxkIGFkZCBpdCB0byBhbGlnbgpzdHJ1Y3QgZGVmaW5pdGlv
bnMgd2l0aCBvdGhlcnMuIExhY2sgb2YgcGFja2VkIGF0dHJpYnV0ZSBpcwphIGJpdCBjb25mdXNp
bmcgYXQgZmlyc3Qgc2lnaHQuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
