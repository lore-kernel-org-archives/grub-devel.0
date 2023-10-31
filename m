Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DA1CC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 13:15:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxoZr-0008G2-Ct; Tue, 31 Oct 2023 09:14:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxoZp-0008Ez-6q
 for grub-devel@gnu.org; Tue, 31 Oct 2023 09:14:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxoZn-000063-Gz
 for grub-devel@gnu.org; Tue, 31 Oct 2023 09:14:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188867AbjJaNOc (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Oct 2023 14:14:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Oct 2023 14:14:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Leah Rowe <leah@libreboot.org>
Cc: grub-devel@gnu.org, pmenzel@molgen.mpg.de, phcoder@gmail.com
Subject: Re: PATCH: keylayouts: don't print "Unknown key" message
Message-ID: <20231031131431.nwphbi66yivhoase@tomti.i.net-space.pl>
References: <20231031111229.967365d9180a636afba02b72@libreboot.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031111229.967365d9180a636afba02b72@libreboot.org>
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

QWRkaW5nIFBhdWwgYW5kIFZsYWRpbWlyLi4uCgpQbGVhc2Ugc2VuZCBwYXRjaGVzIHVzaW5nIGdp
dCAic2VuZC1lbWFpbCIuLi4KCk9uIFR1ZSwgT2N0IDMxLCAyMDIzIGF0IDExOjEyOjI5QU0gKzAw
MDAsIExlYWggUm93ZSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgYXR0YWNoZWQgcGF0Y2gg
KHNlZSBhdHRhY2hlZCkgcmVtb3ZlcyB0aGUgbWVzc2FnZSBlLmcuICJVbmtub3duIGtleQo+IDB4
ZmYiLgo+Cj4gRmF1bHR5IGtleWJvYXJkcyBtYWtlIEdSVUIgdW51c2FibGUuIE5vcm1hbGx5IGl0
IGhhcHBlbnMKPiB3aGVuIGEgdXNlciBwbHVncyBpbiBhIGZhdWx0eSBVU0Iga2V5Ym9hcmQsIGJ1
dCBpZiBpdCdzCj4gdGhlIGxhcHRvcCBrZXlib2FyZCwgdGhlbiBHUlVCIGJlY29tZXMgdW51c2Fi
bGUgYW5kIHRoZQo+IHVzZXIgY2Fubm90IGJvb3QgYW55dGhpbmcuCj4KPiBUaGlzIGhhcyBiZWVu
IG9ic2VydmVkIHdoZW4gdXNpbmcgR1JVQiBhcyBhIGNvcmVib290IHBheWxvYWQuCj4KPiBTbywg
eW91ciBsYXB0b3Aga2V5Ym9hcmQgaXMgYSB0aWNraW5nIHRpbWVib21iIGlmIHlvdSB1c2UKPiBH
UlVCOyB3aXRoIHRoaXMgcGF0Y2gsIHRoYXQncyBubyBsb25nZXIgdGhlIGNhc2UuCj4KPiAtLQo+
IExlYWggUm93ZSA8bGVhaEBsaWJyZWJvb3Qub3JnPgoKPiA+RnJvbSAwYTZhYmViNDBhYzQyODRm
YmZmNmVmNTk1ODk4OWQ1NjFiNjI5MGE3IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206
IExlYWggUm93ZSA8bGVhaEBsaWJyZWJvb3Qub3JnPgo+IERhdGU6IFR1ZSwgMzEgT2N0IDIwMjMg
MTA6MzM6MjggKzAwMDAKPiBTdWJqZWN0OiBbUEFUQ0ggMS8xXSBrZXlsYXlvdXRzOiBkb24ndCBw
cmludCAiVW5rbm93biBrZXkiIG1lc3NhZ2UKPgo+IG9uIGtleWJvYXJkcyB3aXRoIHN0dWNrIGtl
eXMsIHRoaXMgcmVzdWx0cyBpbiBHUlVCIGp1c3QKPiBzcGV3aW5nIGl0IHJlcGVhdGVkbHksIHBy
ZXZlbnRpbmcgdXNlIG9mIEdSVUIuCj4KPiBpbiBzdWNoIGNhc2VzLCBpdCdzIHN0aWxsIHBvc3Np
YmxlIHRvIHVzZSB0aGUga2V5Ym9hcmQsCj4gYW5kIHdlIHNob3VsZCBsZXQgdGhlIHVzZXIgYXQg
bGVhc3QgYm9vdC4KPgo+IGl0IG9mdGVuIGFwcGVhcnMgd2hlbiBwZW9wbGUgcGx1ZyBpbiBmYXVs
dHkgdXNiIGtleWJvYXJkcywKPiBidXQgY2FuIGFwcGVhciBmb3IgbGFwdG9wIGtleWJvYXJkcyB0
b287IG9uZSBvZiBteSBlNjQwMAo+IGhhcyBzdHVjayBrZXlzLgo+Cj4gd2l0aCB0aGlzIHBhdGNo
LCBncnViIHNob3VsZCBiZSBhIGJpdCBtb3JlIHJlbGlhYmxlIGluCj4gdGVybXMgb2YgdXNlciBl
eHBlcmllbmNlLCB3aGVuIHRoZSBrZXlib2FyZCBpcyBmYXVsdHkuCj4KPiBTaWduZWQtb2ZmLWJ5
OiBMZWFoIFJvd2UgPGxlYWhAbGlicmVib290Lm9yZz4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2tleWxheW91dHMuYyB8IDEgLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQo+
Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9rZXlsYXlvdXRzLmMgYi9ncnViLWNv
cmUvY29tbWFuZHMva2V5bGF5b3V0cy5jCj4gaW5kZXggYWEzYmEzNGYyLi40NDVmYTA2MDEgMTAw
NjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2tleWxheW91dHMuYwo+ICsrKyBiL2dydWIt
Y29yZS9jb21tYW5kcy9rZXlsYXlvdXRzLmMKPiBAQCAtMTc0LDcgKzE3NCw2IEBAIGdydWJfdGVy
bV9tYXBfa2V5IChncnViX2tleWJvYXJkX2tleV90IGNvZGUsIGludCBzdGF0dXMpCj4gICAga2V5
ID0gbWFwX2tleV9jb3JlIChjb2RlLCBzdGF0dXMsICZhbHRfZ3JfY29uc3VtZWQpOwo+Cj4gICAg
aWYgKGtleSA9PSAwIHx8IGtleSA9PSBHUlVCX1RFUk1fU0hJRlQpIHsKPiAtICAgIGdydWJfcHJp
bnRmICgiVW5rbm93biBrZXkgMHgleCBkZXRlY3RlZFxuIiwgY29kZSk7CgpJIHdvdWxkIGNvbnZl
cnQgdGhpcyB0byBncnViX2RwcmludGYgKCJrZXlib2FyZCIsIC4uLgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
