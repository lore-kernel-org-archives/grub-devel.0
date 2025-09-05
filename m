Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4BD9CA0FED
	for <grub-devel@archiver.kernel.org>; Fri,  5 Sep 2025 20:26:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uuczw-0004LB-75; Fri, 05 Sep 2025 16:25:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuczm-0004H6-Pn
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:25:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uuczZ-0007ll-3N
 for grub-devel@gnu.org; Fri, 05 Sep 2025 16:25:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58034 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274704AblIEUY7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 5 Sep 2025 22:24:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 5 Sep 2025 22:24:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH 4/8] util/grub-editenv: wire set_variables to optional
 fs_envblk
Message-ID: <20250905202458.lwqfh2zhq2s6hwhm@tomti.i.net-space.pl>
References: <20250902064605.206895-1-mchang@suse.com>
 <20250902064605.206895-5-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250902064605.206895-5-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 T_SPF_HELO_TEMPERROR=0.01,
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

T24gVHVlLCBTZXAgMDIsIDIwMjUgYXQgMDI6NDY6MDBQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIGNoYW5nZXMgc2V0X3ZhcmlhYmxlcyBz
byB0aGF0IGl0IGNhbiB1c2UgYW4gZXh0ZXJuYWwKPiBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9u
ZSBpcyBwcmVzZW50LiBUaGUgdmFyaWFibGUgbmV4dF9lbnRyeSBpcwo+IHdyaXR0ZW4gaW50byB0
aGUgZXh0ZXJuYWwgYmxvY2ssIGVudl9ibG9jayBpcyB0cmVhdGVkIGFzIHJlYWQgb25seSwgYW5k
Cj4gYWxsIG90aGVyIHZhcmlhYmxlcyBhcmUgd3JpdHRlbiBpbnRvIHRoZSBub3JtYWwgZmlsZSBi
YXNlZCBlbnZibGsuCj4KPiBBIGNsZWFudXAgc3RlcCBpcyBhZGRlZCB0byBoYW5kbGUgY2FzZXMg
d2hlcmUgR1JVQiBhdCBydW50aW1lIHdyaXRlcwo+IHZhcmlhYmxlcyBpbnRvIHRoZSBleHRlcm5h
bCBibG9jayBiZWNhdXNlIGZpbGUgYmFzZWQgdXBkYXRlcyBhcmUgbm90Cj4gc2FmZSBvbiBhIGNv
cHkgb24gd3JpdGUgZmlsZXN5c3RlbSBzdWNoIGFzIEJ0cmZzLiBGb3IgZXhhbXBsZSwgdGhlCj4g
c2F2ZWRlZmF1bHQgY29tbWFuZCBjYW4gdXBkYXRlIHNhdmVkX2VudHJ5LCBhbmQgb24gQnRyZnMg
R1JVQiB3aWxsIHBsYWNlCj4gdGhhdCB1cGRhdGUgaW4gdGhlIGV4dGVybmFsIGJsb2NrIGluc3Rl
YWQgb2YgdGhlIGZpbGUgZW52YmxrLiBJZiBhbgo+IG9sZGVyIGNvcHkgcmVtYWlucyBpbiB0aGUg
ZXh0ZXJuYWwgYmxvY2ssIGl0IHdvdWxkIG92ZXJyaWRlIHRoZSBuZXdlcgo+IHZhbHVlIGZyb20g
dGhlIGZpbGUgZW52YmxrIHdoZW4gR1JVQiBmaXJzdCBsb2FkcyB0aGUgZmlsZSBhbmQgdGhlbgo+
IGFwcGxpZXMgdGhlIGV4dGVybmFsIGJsb2NrIG9uIHRvcCBvZiBpdC4gVG8gYXZvaWQgdGhpcywg
d2hlbmV2ZXIgYQo+IHZhcmlhYmxlIGlzIHVwZGF0ZWQgaW4gdGhlIGZpbGUgZW52YmxrLCBhbnkg
c2FtZSBuYW1lZCBrZXkgaW4gdGhlCj4gZXh0ZXJuYWwgYmxvY2sgaXMgZGVsZXRlZC4KClNvcnJ5
LCBJIGRvIG5vdCB1bmRlcnN0YW5kIHRoYXQuIFdoeSBkbyB5b3UgdXNlIHR3byBlbnZpcm9ubWVu
dCBibG9ja3MKaW5zdGVhZCBvZiBvbmU/IEkgdGhpbmsgb25seSBvbmUgc2hvdWxkIGJlIHVzZWQu
IFdoZW4gZW52IGJsb2NrIGlzIG1vdmVkCnRvIEJydGZzIGJvb3Rsb2FkZXIgYmxvY2sgdGhlbiBl
bnZpcm9ubWVudCBmaWxlIHNob3VsZCBiZSBpbW1lZGlhdGVseQpkZWxldGVkIGZyb20gdGhlIGZp
bGVzeXN0ZW0uCgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNv
bT4KPiBSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgo+IC0tLQo+
ICB1dGlsL2dydWItZWRpdGVudi5jIHwgNTUgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA1MyBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dy
dWItZWRpdGVudi5jCj4gaW5kZXggYTMxOWQwMWI3Li5jYTM3ODdjOTggMTAwNjQ0Cj4gLS0tIGEv
dXRpbC9ncnViLWVkaXRlbnYuYwo+ICsrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiBAQCAtMzkx
LDEyICszOTEsMzMgQEAgZnNfZW52YmxrX3dyaXRlIChncnViX2VudmJsa190IGVudmJsaykKPiAg
ICBmY2xvc2UgKGZwKTsKPiAgfQo+Cj4gK3N0cnVjdCB2YXJfbG9va3VwX2N0eCB7Cj4gKyAgY29u
c3QgY2hhciAqdmFybmFtZTsKPiArICBpbnQgZm91bmQ7Cgpib29sIHBsZWFzZS4uLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
