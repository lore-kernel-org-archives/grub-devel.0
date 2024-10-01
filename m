Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C116CEACDB
	for <grub-devel@archiver.kernel.org>; Tue,  1 Oct 2024 14:49:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sveBB-0004pS-K5; Tue, 01 Oct 2024 10:48:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sveB9-0004l5-QL
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:48:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sveB8-0004pE-7I
 for grub-devel@gnu.org; Tue, 01 Oct 2024 10:48:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51802 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183365AbkJAOsh (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 1 Oct 2024 16:48:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 1 Oct 2024 16:48:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 21/33] tss2: Add TPM2 Software Stack (TSS2) support
Message-ID: <20241001144834.np2dgsdwoa6mdifv@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-22-glin@suse.com>
 <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
 <20240918072844.7m6rvfwz775eni4g@GaryLaptop>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240918072844.7m6rvfwz775eni4g@GaryLaptop>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gV2VkLCBTZXAgMTgsIDIwMjQgYXQgMDM6Mjg6NDRQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gT24gVHVlLCBTZXAgMTcsIDIwMjQgYXQgMTE6MTQ6MzNQTSAtMDQw
MCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiA+IE9uIDkvNi8yNCA1OjExIEFNLCBHYXJ5IExpbiB3
cm90ZToKPiA+ID4gQSBUcnVzdGVkIFBsYXRmb3JtIE1vZHVsZSAoVFBNKSBTb2Z0d2FyZSBTdGFj
ayAoVFNTKSBwcm92aWRlcyBsb2dpYyB0bwo+ID4gPiBjb21wb3NlIGFuZCBzdWJtaXQgVFBNIGNv
bW1hbmRzIGFuZCBwYXJzZSByZXBvbnNlcy4KPiA+ID4KPiA+Cj4gPiA+ICtzdGF0aWMgVFBNX1JD
X3QKPiA+ID4gK3RwbTJfc3VibWl0X2NvbW1hbmRfcmVhbCAoY29uc3QgVFBNSV9TVF9DT01NQU5E
X1RBR190IHRhZywKPiA+ID4gKwkJCSAgY29uc3QgVFBNX0NDX3QgY29tbWFuZENvZGUsCj4gPiA+
ICsJCQkgIFRQTV9SQ190ICpyZXNwb25zZUNvZGUsCj4gPiA+ICsJCQkgIGNvbnN0IHN0cnVjdCBn
cnViX3RwbTJfYnVmZmVyICppbiwKPiA+ID4gKwkJCSAgc3RydWN0IGdydWJfdHBtMl9idWZmZXIg
Km91dCkKPiA+ID4gK3sKPiA+ID4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gPiA+ICsgIHN0cnVjdCBn
cnViX3RwbTJfYnVmZmVyIGJ1ZjsKPiA+ID4gKyAgVFBNSV9TVF9DT01NQU5EX1RBR190IHRhZ19v
dXQ7Cj4gPiA+ICsgIGdydWJfdWludDMyX3QgY29tbWFuZF9zaXplOwo+ID4gPiArICBncnViX3Np
emVfdCBtYXhfb3V0cHV0X3NpemU7Cj4gPiA+ICsKPiA+ID4gKyAgLyogTWFyc2hhbCAqLwo+ID4g
PiArICBncnViX3RwbTJfYnVmZmVyX2luaXQgKCZidWYpOwo+ID4gPiArICBncnViX3RwbTJfYnVm
ZmVyX3BhY2tfdTE2ICgmYnVmLCB0YWcpOwo+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3BhY2tf
dTMyICgmYnVmLCAwKTsKPiA+ID4gKyAgZ3J1Yl90cG0yX2J1ZmZlcl9wYWNrX3UzMiAoJmJ1Ziwg
Y29tbWFuZENvZGUpOwo+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3BhY2sgKCZidWYsIGluLT5k
YXRhLCBpbi0+c2l6ZSk7Cj4gPiA+ICsKPiA+ID4gKyAgaWYgKGJ1Zi5lcnJvciAhPSAwKQo+ID4g
PiArICAgIHJldHVybiBUUE1fUkNfRkFJTFVSRTsKPiA+ID4gKwo+ID4gPiArICBjb21tYW5kX3Np
emUgPSBncnViX3N3YXBfYnl0ZXMzMiAoYnVmLnNpemUpOwo+ID4gPiArICBncnViX21lbWNweSAo
JmJ1Zi5kYXRhW3NpemVvZiAoZ3J1Yl91aW50MTZfdCldLCAmY29tbWFuZF9zaXplLAo+ID4gPiAr
CSAgICAgICBzaXplb2YgKGNvbW1hbmRfc2l6ZSkpOwo+ID4KPiA+IFRoaXMgaXMgb2RkLiBTbyBV
RUZJIHJlcXVpcmVzIHRoYXQgdGhlIGNvbW1hbmQgc2l6ZSBpcyBpbiBsaXR0bGUgZW5kaWFuCj4g
PiB3aGlsZSB0aGUgVFBNIGNvbW1hbmRzIGFyZSB0eXBpY2FsbHkgYWxsIGluIGJpZyBlbmRpYW4g
Zm9ybWF0PyBJZiBzbywgY291bGQKPiA+IHlvdSBwdXNoIHRoaXMgaW50byB0aGUgZ3J1Yl90Y2cy
X3N1Ym1pdF9jb21tYW5kPyBPdGhlciBmaXJtd2FyZSBkb2Vzbid0IG5lZWQKPiA+IHRoaXMgb2Rk
IGVuZGlhbmVzcyBzd2l0Y2ggYW5kIGNvdWxkIGp1c3QgbGVhdmUgdGhlIHNpemUgYXMtaXMgYW5k
IGp1c3QgcGFzcwo+ID4gdGhlIFRQTSBjb21tYW5kIHRvIHRoZSBkZXZpY2Ugd2l0aG91dCBzd2l0
Y2hpbmcgZW5kaWFuZXNzIGFnYWluLgo+Cj4gRUZJX1RDRzJfUFJPVE9DT0wuU3VibWl0Q29tbWFu
ZCgpIGV4cGVjdHMgdGhlIGxpdHRsZS1lbmRpYW4KPiBJbnB1dFBhcmFtZXRlckJsb2NrU2l6ZSwg
YW5kIElucHV0UGFyYW1ldGVyQmxvY2sgaW4gYmlnLWVuZGlhbiBmb3IgdGhlCj4gVFBNIGNvbW1h
bmQgc3RyZWFtLgo+Cj4gQWN0dWFsbHksIHRoZSBjb2RlIGlzIGFsc28gbmVlZGVkIHdoZW4gcnVu
bmluZyBncnViLWVtdSBvbiBhCj4gbGl0dGxlLWVuZGlhbiBzeXN0ZW0uIE1heWJlIHdlIGNhbiBh
ZGQgYW4gYWRkaXRpb25hbCBjaGVjayBmb3IgdGhlCj4gZW5kaWFubmVzcyBoZXJlIGFuZCBvbmx5
IHJ1biB0aGUgY29kZSBmb3IgdGhlIGxpdHRsZS1lbmRpYW4gc3lzdGVtcy4KCldoeSBkbyBub3Qg
ZGVmaW5lIGdydWJfY3B1X3RvX3RwbTMyKCkvZ3J1Yl90cG1fdG9fY3B1MzIoKSBldCBjb25zb3Jl
cwptYWNyb3MgYW5kIG1ha2UgdGhlbSBub29wIG9uIHNvbWUgYXJjaHM/CgpEYW5pZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
