Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88B73CA0EED
	for <grub-devel@archiver.kernel.org>; Thu, 28 Aug 2025 15:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ureCK-0003jX-Cm; Thu, 28 Aug 2025 11:05:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urdwG-0004Tr-6a
 for grub-devel@gnu.org; Thu, 28 Aug 2025 10:49:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urdwD-0001mh-Um
 for grub-devel@gnu.org; Thu, 28 Aug 2025 10:49:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S206648AblH1OtM (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 28 Aug 2025 16:49:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 28 Aug 2025 16:49:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v9 11/21] appended signatures: Introducting GRUB commands
 to manage the db list
Message-ID: <20250828144911.meqpepzqdpqqpeuc@tomti.i.net-space.pl>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
 <20250825110843.82675-12-sudhakar@linux.ibm.com>
 <20250827154130.rig3tlgeaj23xxe2@tomti.i.net-space.pl>
 <722D4867-01CB-48BF-B2AA-6B7F0A78C81C@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <722D4867-01CB-48BF-B2AA-6B7F0A78C81C@linux.ibm.com>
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

T24gV2VkLCBBdWcgMjcsIDIwMjUgYXQgMTA6MDc6MzVQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoYW5rIHlvdSBEYW5pZWwgZm9yIHRoZSByZXZpZXcuCj4KPiA+IE9uIDI3
IEF1ZyAyMDI1LCBhdCA5OjEx4oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5w
bD4gd3JvdGU6Cj4gPiBPbiBNb24sIEF1ZyAyNSwgMjAyNSBhdCAwNDozODozM1BNICswNTMwLCBT
dWRoYWthciBLdXBwdXNhbXkgd3JvdGU6CgpbLi4uXQoKPiA+PiArc3RhdGljIGdydWJfY29tbWFu
ZF90IGNtZF92ZXJpZnksIGNtZF9saXN0X2RiLCBjbWRfZGJ4X2NlcnQsIGNtZF9kYl9jZXJ0Owo+
ID4+ICsKPiA+PiArLyogSXQgcmVnaXN0ZXJzIHRoZSBhcHBlbmRlZCBzaWduYXR1cmVzIEdSVUIg
Y29tbWFuZHMuICovCj4gPj4gK3N0YXRpYyB2b2lkCj4gPj4gK3JlZ2lzdGVyX2FwcGVuZGVkX3Np
Z25hdHVyZXNfY21kICh2b2lkKQo+ID4+ICt7Cj4gPj4gKyAgY21kX3ZlcmlmeSA9IGdydWJfcmVn
aXN0ZXJfY29tbWFuZCAoImFwcGVuZF92ZXJpZnkiLCBncnViX2NtZF92ZXJpZnlfc2lnbmF0dXJl
LCBOXygiU0lHTkVEX0ZJTEUiKSwKPiA+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBOXygiVmVyaWZ5IFNJR05FRF9GSUxFIGFnYWluc3QgdGhlIHRydXN0ZWQgWC41MDkg
Y2VydGlmaWNhdGVzIGluIHRoZSBkYiBsaXN0IikpOwo+ID4+ICsgIGNtZF9saXN0X2RiID0gZ3J1
Yl9yZWdpc3Rlcl9jb21tYW5kICgiYXBwZW5kX2xpc3RfZGIiLCBncnViX2NtZF9saXN0X2RiLCAw
LAo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygiU2hvdyB0
aGUgbGlzdCBvZiB0cnVzdGVkIFguNTA5IGNlcnRpZmljYXRlcyBmcm9tIHRoZSBkYiBsaXN0Iikp
Owo+ID4+ICsgIGNtZF9kYl9jZXJ0ID0gZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgiYXBwZW5kX2Fk
ZF9kYl9jZXJ0IiwgZ3J1Yl9jbWRfZGJfY2VydCwgTl8oIlg1MDlfQ0VSVElGSUNBVEUiKSwKPiA+
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgTl8oIkFkZCB0cnVzdGVk
IFg1MDlfQ0VSVElGSUNBVEUgdG8gdGhlIGRiIGxpc3QiKSk7Cj4gPj4gKyAgY21kX2RieF9jZXJ0
ID0gZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgiYXBwZW5kX3JtX2RieF9jZXJ0IiwgZ3J1Yl9jbWRf
ZGJ4X2NlcnQsIE5fKCJYNTA5X0NFUlRJRklDQVRFIiksCj4gPj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBOXygiUmVtb3ZlIGRpc3RydXN0ZWQgWDUwOV9DRVJUSUZJ
Q0FURSBmcm9tIHRoZSBkYiBsaXN0IikpOwo+ID4+ICt9Cj4gPj4gKwo+ID4+ICsvKiBJdCB1bnJl
Z2lzdGVycyB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlcyBHUlVCIGNvbW1hbmRzLiAqLwo+ID4+ICtz
dGF0aWMgdm9pZAo+ID4+ICt1bnJlZ2lzdGVyX2FwcGVuZGVkX3NpZ25hdHVyZXNfY21kICh2b2lk
KQo+ID4+ICt7Cj4gPj4gKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF92ZXJpZnkpOwo+
ID4+ICsgIGdydWJfdW5yZWdpc3Rlcl9jb21tYW5kIChjbWRfbGlzdF9kYik7Cj4gPj4gKyAgZ3J1
Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9kYl9jZXJ0KTsKPiA+PiArICBncnViX3VucmVnaXN0
ZXJfY29tbWFuZCAoY21kX2RieF9jZXJ0KTsKPiA+PiArfQo+ID4KPiA+IEkgY2Fubm90IHNlZW4g
YW55IHJlYXNvbiB0byBoYXZlIHJlZ2lzdGVyX2FwcGVuZGVkX3NpZ25hdHVyZXNfY21kKCkgYW5k
Cj4gPiB1bnJlZ2lzdGVyX2FwcGVuZGVkX3NpZ25hdHVyZXNfY21kKCkgZnVuY3Rpb25zLiBQbGVh
c2UgcHV0IHRoZWlyIGNvZGUKPiA+IGRpcmVjdGx5IGludG8gR1JVQl9NT0RfSU5JVCgpIGFuZCBH
UlVCX01PRF9GSU5JKCkuCj4KPiBTdWJzZXF1ZW50IHBhdGNoZXMgKHBhdGNoIDE3KSB1c2UgdGhl
c2UgZnVuY3Rpb25zIHRvIHJlZ2lzdGVyL3VucmVnaXN0ZXIgdGhlIHN0YXRpYyBhbmQKPiBkeW5h
bWljIGtleSBzdXBwb3J0IEdSVUIgY29tbWFuZHMgYmFzZWQgb24ga2V5IG1hbmFnZW1lbnQuIFRo
YXQncyB3aHkgSSBrZXB0IGl0IGFzIGEgc2VwYXJhdGUgZnVuY3Rpb25zLgoKSSBoYXZlIGNoZWNr
ZWQgdGhlIGNvZGUuIEkgdGhpbmsgdGhpcyBpcyBub3QgbmVlZGVkLiBJdCBzaG91bGQgYmUgZW5v
dWdoCnRvIGNoYW5nZSB1c2Vfa2V5c3RvcmUgZmxhZy4gSWYgaXQgaXMgbm90IHRoZW4gcHJvYmFi
bHkgc29tZXRoaW5nIGlzIHdyb25nCmluIHRoZSBjb2RlLi4uCgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
