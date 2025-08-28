Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 44E29CA0FF9
	for <grub-devel@archiver.kernel.org>; Thu, 28 Aug 2025 17:43:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urgce-00010E-VB; Thu, 28 Aug 2025 13:41:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urgcY-0000TX-Fl
 for grub-devel@gnu.org; Thu, 28 Aug 2025 13:41:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1urgcQ-0004Ah-3Q
 for grub-devel@gnu.org; Thu, 28 Aug 2025 13:41:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35056 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2274425AblH1Rk5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 28 Aug 2025 19:40:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 28 Aug 2025 19:40:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v9 16/21] appended signatures: Read default db keys from
 the ELF Note
Message-ID: <20250828174056.2ezwhpi6klofzjph@tomti.i.net-space.pl>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
 <20250825110843.82675-17-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250825110843.82675-17-sudhakar@linux.ibm.com>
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

T24gTW9uLCBBdWcgMjUsIDIwMjUgYXQgMDQ6Mzg6MzhQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IElmIFNlY3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBkeW5hbWljIGtleSBt
YW5hZ2VtZW50IG1vZGUgYW5kIHRoZQo+IHVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIG5vdCBzZXQs
IHRoZW4gcmVhZCB0aGUga2V5cyBmcm9tIHRoZSBQS1MKPiBrZXlzdG9yZSBhcyB3ZWxsIGZyb20g
RUxGIE5vdGUsIGFuZCBhZGQgdGhlbSBpbnRvIHRoZSBkYi4KPiBPdGhlcndpc2UsIGl0IG9ubHkg
cmVhZHMgdGhlIHN0YXRpYyBrZXlzIGZyb20gdGhlIEVMRiBOb3RlIGFuZAo+IGFkZHMgdGhlbSBp
bnRvIHRoZSBkYi4KPgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFr
YXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBs
aW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jIHwgMTQgKysrKysrKysrKystLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRz
aWcvYXBwZW5kZWRzaWcuYwo+IGluZGV4IDgzZTk3ODE0YS4uNWRhNjAzZWI2IDEwMDY0NAo+IC0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPiBAQCAtMTE1NCw5
ICsxMTU0LDE3IEBAIGJ1aWxkX3Brc19rZXlzdG9yZSAodm9pZCkKPiAgICBpZiAoZXJyICE9IEdS
VUJfRVJSX05PTkUpCj4gICAgICBncnViX3ByaW50ZiAoIndhcm5pbmc6IGRieCBsaXN0IG1pZ2h0
IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwo+Cj4gLSAgZXJyID0gY3JlYXRlX2RiX2xpc3Qg
KCk7Cj4gLSAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+IC0gICAgZ3J1Yl9wcmludGYgKCJ3
YXJuaW5nOiBkYiBsaXN0IG1pZ2h0IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwo+ICsgIGlm
IChncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMgPT0gdHJ1ZSkKPiArICAgIGdydWJf
ZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgImRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUgYXQg
UEtTIGFuZCAiCj4gKyAgICAgICAgICAgICAgICAgICJ1c2luZyBhIHN0YXRpYyBrZXlzIGFzIGEg
ZGVmYXVsdCBrZXkgaW4gZGIgbGlzdFxuIik7Cj4gKwo+ICsgIGJ1aWxkX3N0YXRpY19kYl9saXN0
ICgpOwoKSSBmaW5kIHNvbWUgZnVuY3Rpb24gbmFtZXMgdmVyeSBjb25mdXNpbmcuLi4KCnMvYnVp
bGRfc3RhdGljX2RiX2xpc3QvbG9hZF9lbGYyZGIvCgo+ICsgIGlmIChncnViX3Brc19rZXlzdG9y
ZS51c2Vfc3RhdGljX2tleXMgPT0gZmFsc2UpCj4gKyAgICB7Cj4gKyAgICAgIGVyciA9IGNyZWF0
ZV9kYl9saXN0ICgpOwoKcy9jcmVhdGVfZGJfbGlzdC9sb2FkX3BrczJkYi8sIGV0Yy4uLgoKPiAr
ICAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+ICsgICAgICAgIGdydWJfcHJpbnRmICgi
d2FybmluZzogZGIgbGlzdCBtaWdodCBub3QgYmUgZnVsbHkgcG9wdWxhdGVkXG4iKTsKPiArICAg
IH0KCklmIHlvdSBzaHVmZmxlIHRoZSBjb2RlIGEgYml0IHRoZW4geW91IG5lZWQgb25lIGlmL2Vs
c2Ugb25seS4KCj4gICAgZ3J1Yl9wa3NfZnJlZV9rZXlzdG9yZSAoKTsKCnMvZ3J1Yl9wa3NfZnJl
ZV9rZXlzdG9yZS9ncnViX3Brc190bXBfZnJlZS8sIGV0Yy4uLgoKPiAgICBncnViX2RwcmludGYg
KCJhcHBlbmRlZHNpZyIsICJ0aGUgZGIgbGlzdCBub3cgaGFzICV1IGtleXNcbiIKCkRhbmllbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
