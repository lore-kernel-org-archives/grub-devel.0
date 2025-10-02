Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C6BBCAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 15:49:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4LXa-00077Q-5M; Thu, 02 Oct 2025 11:48:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LXT-000779-MS
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:48:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v4LXL-0000Jl-Hi
 for grub-devel@gnu.org; Thu, 02 Oct 2025 11:48:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33076 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248881AblJBPsB (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Oct 2025 17:48:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Oct 2025 17:47:59 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3 4/9] util/grub-editenv: wire set_variables to optional
 fs_envblk
Message-ID: <20251002154759.d3tbgk22kjtijuyc@tomti.i.net-space.pl>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-5-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002064622.154952-5-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDI6NDY6MTdQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGlzIHBhdGNoIGNoYW5nZXMgc2V0X3ZhcmlhYmxlcyBz
byB0aGF0IGl0IGNhbiB1c2UgYW4gZXh0ZXJuYWwKCnMvc2V0X3ZhcmlhYmxlcy9zZXRfdmFyaWFi
bGVzKCkvCgpJbiBnZW5lcmFsIHBsZWFzZSBtYXJrIGZ1bmN0aW9uIG5hbWVzIGluIHRoZSBjb21t
aXQgbWVzc2FnZXMgYW5kCmNvbW1lbnRzIHdpdGggIigpIi4KCj4gZW52aXJvbm1lbnQgYmxvY2sg
d2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlhYmxlIG5leHRfZW50cnkgaXMKPiB3cml0dGVu
IGludG8gdGhlIGV4dGVybmFsIGJsb2NrLCBlbnZfYmxvY2sgaXMgdHJlYXRlZCBhcyByZWFkIG9u
bHksIGFuZAo+IGFsbCBvdGhlciB2YXJpYWJsZXMgYXJlIHdyaXR0ZW4gaW50byB0aGUgbm9ybWFs
IGZpbGUgYmFzZWQgZW52YmxrLgo+Cj4gQSBjbGVhbnVwIHN0ZXAgaXMgYWRkZWQgdG8gaGFuZGxl
IGNhc2VzIHdoZXJlIEdSVUIgYXQgcnVudGltZSB3cml0ZXMKPiB2YXJpYWJsZXMgaW50byB0aGUg
ZXh0ZXJuYWwgYmxvY2sgYmVjYXVzZSBmaWxlIGJhc2VkIHVwZGF0ZXMgYXJlIG5vdAo+IHNhZmUg
b24gYSBjb3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW0gc3VjaCBhcyBCdHJmcy4gRm9yIGV4YW1wbGUs
IHRoZQo+IHNhdmVkZWZhdWx0IGNvbW1hbmQgY2FuIHVwZGF0ZSBzYXZlZF9lbnRyeSwgYW5kIG9u
IEJ0cmZzIEdSVUIgd2lsbCBwbGFjZQo+IHRoYXQgdXBkYXRlIGluIHRoZSBleHRlcm5hbCBibG9j
ayBpbnN0ZWFkIG9mIHRoZSBmaWxlIGVudmJsay4gSWYgYW4KPiBvbGRlciBjb3B5IHJlbWFpbnMg
aW4gdGhlIGV4dGVybmFsIGJsb2NrLCBpdCB3b3VsZCBvdmVycmlkZSB0aGUgbmV3ZXIKPiB2YWx1
ZSBmcm9tIHRoZSBmaWxlIGVudmJsayB3aGVuIEdSVUIgZmlyc3QgbG9hZHMgdGhlIGZpbGUgYW5k
IHRoZW4KPiBhcHBsaWVzIHRoZSBleHRlcm5hbCBibG9jayBvbiB0b3Agb2YgaXQuIFRvIGF2b2lk
IHRoaXMsIHdoZW5ldmVyIGEKPiB2YXJpYWJsZSBpcyB1cGRhdGVkIGluIHRoZSBmaWxlIGVudmJs
aywgYW55IHNhbWUgbmFtZWQga2V5IGluIHRoZQo+IGV4dGVybmFsIGJsb2NrIGlzIGRlbGV0ZWQu
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2
aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KPiAtLS0KPiAgdXRpbC9n
cnViLWVkaXRlbnYuYyB8IDU1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgNTMgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMo
LSkKPgo+IGRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRl
bnYuYwo+IGluZGV4IDQ1MGJiMDBhNS4uZWZjNmVjNWYyIDEwMDY0NAo+IC0tLSBhL3V0aWwvZ3J1
Yi1lZGl0ZW52LmMKPiArKysgYi91dGlsL2dydWItZWRpdGVudi5jCj4gQEAgLTM5NCwxMiArMzk0
LDMzIEBAIGZzX2VudmJsa193cml0ZSAoZ3J1Yl9lbnZibGtfdCBlbnZibGspCj4gICAgZmNsb3Nl
IChmcCk7Cj4gIH0KPgo+ICtzdHJ1Y3QgdmFyX2xvb2t1cF9jdHggewo+ICsgIGNvbnN0IGNoYXIg
KnZhcm5hbWU7Cj4gKyAgYm9vbCBmb3VuZDsKPiArfTsKCnR5cGVkZWYgc3RydWN0IHZhcl9sb29r
dXBfY3R4IHZhcl9sb29rdXBfY3R4X3Q7Cgo+ICtzdGF0aWMgaW50Cj4gK3Zhcl9sb29rdXBfaXRl
ciAoY29uc3QgY2hhciAqdmFybmFtZSwgY29uc3QgY2hhciAqdmFsdWUgX19hdHRyaWJ1dGVfXyAo
KHVudXNlZCkpLCB2b2lkICpob29rX2RhdGEpCj4gK3sKPiArICBzdHJ1Y3QgdmFyX2xvb2t1cF9j
dHggKmN0eCA9IChzdHJ1Y3QgdmFyX2xvb2t1cF9jdHggKikgaG9va19kYXRhOwoKTWlzc2luZyBl
bXB0eSBsaW5lLi4uCgo+ICsgIGlmIChncnViX3N0cmNtcCAoY3R4LT52YXJuYW1lLCB2YXJuYW1l
KSA9PSAwKQo+ICsgICAgewo+ICsgICAgICBjdHgtPmZvdW5kID0gdHJ1ZTsKPiArICAgICAgcmV0
dXJuIDE7Cj4gKyAgICB9Cj4gKyAgcmV0dXJuIDA7Cj4gK30KPiArCj4gIHN0YXRpYyB2b2lkCj4g
IHNldF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBjaGFyICphcmd2W10p
Cj4gIHsKPiAgICBncnViX2VudmJsa190IGVudmJsazsKPiArICBncnViX2VudmJsa190IGVudmJs
a19mcyA9IE5VTEw7CgpJIGFtIG5vdCBoYXBweSB3aXRoIHR3byBhbG1vc3QgdGhlIHNhbWUgbmFt
ZXMuIENvdWxkIHlvdSBjb21lIHVwIHdpdGgKbW9yZSBtZWFuaW5nZnVsIHZhcmlhYmxlIG5hbWVz
IGhlcmU/Cgo+ICAgIGVudmJsayA9IG9wZW5fZW52YmxrX2ZpbGUgKG5hbWUpOwo+ICsgIGlmIChm
c19lbnZibGsgIT0gTlVMTCkKPiArICAgIGVudmJsa19mcyA9IGZzX2VudmJsay0+b3BzLT5vcGVu
IChlbnZibGspOwo+ICsKPiAgICB3aGlsZSAoYXJnYykKPiAgICAgIHsKPiAgICAgICAgY2hhciAq
cDsKPiBAQCAtNDEwLDggKzQzMSwzMiBAQCBzZXRfdmFyaWFibGVzIChjb25zdCBjaGFyICpuYW1l
LCBpbnQgYXJnYywgY2hhciAqYXJndltdKQo+Cj4gICAgICAgICoocCsrKSA9IDA7Cj4KPiAtICAg
ICAgaWYgKCEgZ3J1Yl9lbnZibGtfc2V0IChlbnZibGssIGFyZ3ZbMF0sIHApKQo+IC0gICAgICAg
IGdydWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZW52aXJvbm1lbnQgYmxvY2sgdG9vIHNtYWxsIikp
Owo+ICsgICAgICBpZiAoKHN0cmNtcCAoYXJndlswXSwgIm5leHRfZW50cnkiKSA9PSAwKSAmJiBl
bnZibGtfZnMpCj4gKwl7Cj4gKwkgIGlmICghIGdydWJfZW52YmxrX3NldCAoZW52YmxrX2ZzLCBh
cmd2WzBdLCBwKSkKPiArCSAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50
IGJsb2NrIHRvbyBzbWFsbCIpKTsKPiArCX0KPiArICAgICAgZWxzZSBpZiAoc3RyY21wIChhcmd2
WzBdLCAiZW52X2Jsb2NrIikgPT0gMCkKPiArCXsKPiArCSAgZ3J1Yl91dGlsX3dhcm4gKF8oImNh
bid0IHNldCBlbnZfYmxvY2sgYXMgaXQncyByZWFkLW9ubHkiKSk7Cj4gKwl9CgpQbGVhc2UgZHJv
cCByZWR1bmRhbnQgY3VybHkgYnJhY2VzLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
