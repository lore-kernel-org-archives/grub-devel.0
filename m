Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83057C282DE
	for <grub-devel@archiver.kernel.org>; Mon, 10 Mar 2025 13:13:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1trcw0-00030W-OM; Mon, 10 Mar 2025 09:12:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1trcvy-000305-ES
 for grub-devel@gnu.org; Mon, 10 Mar 2025 09:12:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1trcvv-0004ov-Vo
 for grub-devel@gnu.org; Mon, 10 Mar 2025 09:12:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51870 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2198127AblCJNMe (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 10 Mar 2025 14:12:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 10 Mar 2025 14:12:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, mamatha4@linux.ibm.com
Subject: Re: [PATCH v2] powerpc: increase MIN RMA size for CAS negotiation
Message-ID: <20250310131233.wo4qd24bjgzfwzmv@tomti.i.net-space.pl>
References: <20250303164922.38585-1-avnish@linux.ibm.com>
 <20250304150949.wvevh5f6rxlrmabr@tomti.i.net-space.pl>
 <33f136fcd288bd539212f9dcc0918eec@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <33f136fcd288bd539212f9dcc0918eec@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gRnJpLCBNYXIgMDcsIDIwMjUgYXQgMDI6MzE6MThQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gSGkgRGFuaWVsLAo+IFRoYW5rIHlvdSBzbyBtdWNoIGZvciB5b3VyIHBhdGNoIHJl
dmlld3MuCj4KPiBJJ2xsIHJlcGxhY2UgdGhlIHdvcmRzIGFzIHN1Z2dlc3RlZCBieSB5b3UuCgpU
aGFuayB5b3UhCgo+ICoqKioKPiA+ID4gKyAgICAgICAqIElmIHdlIGhhdmUgYW4gZXJyb3Igb3Ig
dGhlIHJlYm9vdCBpcyBkZXRlY3RlZCBhcyBDQVMgcmVib290LAo+ID4gPiArICAgICAgICogZG9u
J3QgY2FsbCBDQVMsIGp1c3QgaG9wZSBmb3IgdGhlIGJlc3QuCj4gPiA+ICsgICAgICAgKiBBbG9u
ZyB3aXRoIHRoZSBhYm92ZSwgaWYgdGhlIHJtb190b3AgaXMgNTEyIE1CIG9yIGFib3ZlLiBXZQo+
ID4gPiArICAgICAgICogd2lsbCBza2lwIHRoZSBDQVMgY2FsbC4gVGhvdWdoIGlmIHdlIGNhbGwg
Q0FTLCB0aGUgcm1vX3RvcAo+ID4gPiB3aWxsCj4gPiA+ICsgICAgICAgKiBiZSBzZXQgdG8gNzY4
IE1CIHZpYSBDQVMgVmVjdG9yMi4gVGhpcyBjb25kaXRpb24gaXMKPiA+ID4gcmVxdWlyZWQgdG8g
YXZvaWQgdGhlCj4gPiA+ICsgICAgICAgKiBpc3N1ZSB3aGVyZSB0aGUgb2xkZXIgTGludXgga2Vy
bmVscyBhcmUgc3RpbGwgdXNpbmcKPiA+ID4gcm1vX3RvcCBhcyA1MTIgTUIuCj4gPiA+ICsgICAg
ICAgKiBJZiB3ZSBjYWxsIENBUyB3aGVyZSBybW9fdG9wIGlzIGxlc3MgdGhlbiA3NjggTUIsIHRo
aXMKPiA+ID4gd2lsbCByZXN1bHQgaW4gYW4gaXNzdWUKPiA+ID4gKyAgICAgICAqIGR1ZSB0byBJ
Qk0gQ0FTIHJlYm9vdCBmZWF0dXJlIGFuZCB3ZSB3b24ndCBiZSBhYmxlIHRvIGJvb3QKPiA+ID4g
dGhlIG5ld2VyIGtlcm5lbC4KPiA+Cj4gPiBDb3VsZCB5b3UgYmUgbW9yZSBzcGVjaWZpYz8gV2hh
dCBpcyAiYW4gaXNzdWUgZHVlIHRvIElCTSBDQVMgcmVib290Cj4gPiBmZWF0dXJlIj8KPiA+Cj4g
PiBBbmQgSSB0aGluayBpdCB3b3VsZCBiZSBuaWNlIGlmIHlvdSBwdXQgaGVyZSBhIHJlZmVyZW5j
ZSB0bwo+ID4gZG9jdW1lbnRhdGlvbiwKPiA+IGluY2x1ZGluZyBjaGFwdGVycyBuYW1lcywgZXRj
Liwgd2hpY2ggZGlzY3VzcyBSTUEgYW5kIGlzc3VlcyBmaXhlZCBoZXJlLgo+ID4KPiA+ID4gKyAg
ICAgICAqIFRoZSBtYWNoaW5lIHdpbGwgYm9vdCB3aXRoIHRoZSBsYXN0IGJvb3RlZCBrZXJuZWwg
d2hpY2gKPiA+ID4gaGFzIHJtb190b3AgYXMgNTEyIE1CLgo+ID4gPiArICAgICAgICovCj4gKioq
Kgo+Cj4gT24gdGhpcy4gVGhpcyBwYXRjaCBvbmx5IGNoYW5nZSB0aGUgc2l6ZSBvZiBSTUEgZnJv
bSA1MTIgTUIgdG8gNzY4IE1CLiBUaGUKPiBjaGFuZ2UgaXMgZG9uZSB2aWEgQ0FTIGNhbGwuIENv
bmRpdGlvbiBmb3IgY2FsbGluZyBhIENBUyBoYXMgbm8gY2hhbmdlIG90aGVyCj4gdGhhbiBhZGRp
bmcgYSBjaGVjayBvbiAid2hldGhlciB0aGUgcmVib290IGlzIGEgQ0FTIHJlYm9vdCIuIFRoaXMg
aXMKPiByZXF1aXJlZCB0byBhdm9pZCB1bndhbnRlZCBhbmQgcmVwZXRpdGl2ZSBDQVMgY2FsbHMu
CgpPSy4uLgoKPiBXaXRoIHRoaXMgQ0FTIHJlYm9vdCBjaGVjayBjb25kaXRpb24sIGluIGFueSBz
Y2VuYXJpbywgd2hlcmUgd2UgYXJlIHVzaW5nCj4gb2xkZXIga2VybmVsIGFuZCBDQVMgaXMgc3Rp
bGwgdXNpbmcgNTEyIE1CIFJNQSBidXQgd2l0aCB0aGUgdXBkYXRlZCBHcnViLgoKSSBhbSBub3Qg
c3VyZSBJIHVuZGVyc3RhbmQgdGhpcyBzZW50ZW5jZS4uLgoKPiBUaGUgcmVwZWF0ZWQgQ0FTIGNh
bGxzIHdpbGwgYmUgYXZvaWRlZC4KPgo+IEluIElCTSBDQVMgcmVib290IGZlYXR1cmUsIHdoZW5l
dmVyIENBUyBjYWxsIG9jY3VycmVkLiBXZSBza2lwIHByb3ZpZGluZyB0aGUKCkRpdHRvLi4uCgo+
IGtlcm5lbCBvcHRpb25zIHRvIGJvb3QgdG8gYW5kIHdlIGRpcmVjdGx5IGJvb3QgdG8gdGhlIGxh
c3RlZCBib290ZWQga2VybmVsLgoKcy9sYXN0ZWQvbGFzdC8/Cgo+IFdpdGggdGhpcyBmZWF0dXJl
IGluIHBsYWNlLiBJZiB3ZSB1cGdyYWRlIHRoZSBtYWNoaW5lJ3Mga2VybmVsIGFuZCBncnViLCBh
bmQKClRoZSBwcm9qZWN0IG5hbWUgaXMgR1JVQiBub3QgZ3J1YiBub3IgR3J1Yi4uLiBQbGVhc2Ug
YmUgY29uc2lzdGVudC4uLgoKPiBhcyB0aGUgbWFjaGluZSBpcyBsYXN0ZWQgYm9vdGVkIHdpdGgg
b2xkIGtlcm5lbC4gQW55IENBUyBjYWxsIGZyb20gR3J1YiB3aWxsCgpzL2xhc3RlZC9sYXN0Lz8K
Cj4gcmVzdHJpY3QgdXNlciB0byBrZWVwIGJvb3RpbmcgdG8gbGFzdCBib290ZWQga2VybmVsIQoK
QWdhaW4sIEkgYW0gbm90IHN1cmUgSSB1bmRlcnN0YW5kIHRoaXMgcGFyYWdyYXBoLiBQbGVhc2Ug
cmVwaHJhc2UgaXQuCgo+IFNvIHRoZXNlIGNvbmRpdGlvbnMgYXJlIG1hZGUgdG8gYXZvaWQgYW55
IG9mIHRoZXNlIHBvc3NpYmxlIGlzc3Vlcy4KPgo+IG9uIGFkZGluZyB0aGUgZG9jdW1lbnRhdGlv
biwgd2UgY2FuIGFkZCB0aGUgUEFQUiBkb2N1bWVudCBsaW5rIHdoaWNoIGhhcwo+IGJlZW4gc2hh
cmVkIHdpdGggeW91IGVhcmxpZXIgYnkgSUJNIGZvbGtzLgoKVGhhdCB3b3VsZCBiZSBwZXJmZWN0
IQoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
