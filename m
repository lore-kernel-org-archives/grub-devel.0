Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD415C83F1A
	for <grub-devel@archiver.kernel.org>; Mon, 21 Jul 2025 16:10:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1udt52-0000eO-I6; Mon, 21 Jul 2025 12:09:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1udt3d-0007IJ-Q4
 for grub-devel@gnu.org; Mon, 21 Jul 2025 12:08:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1udt3b-0006ID-0H
 for grub-devel@gnu.org; Mon, 21 Jul 2025 12:08:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56594 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998982AblGUQHn (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 21 Jul 2025 18:07:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 21 Jul 2025 18:07:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v5 20/21] appendedsig: Introduce GRUB commands to access
 db and dbx
Message-ID: <20250721160738.r2mxds735gcvssku@tomti.i.net-space.pl>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
 <20250714173513.68324-21-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250714173513.68324-21-sudhakar@linux.ibm.com>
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

T24gTW9uLCBKdWwgMTQsIDIwMjUgYXQgMTE6MDU6MTJQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEludHJvZHVjaW5nIHRoZSBmb2xsb3dpbmcgZGIgYW5kIGRieCBjb21tYW5k
cwo+Cj4gICAxLiBhcHBlbmRfbGlzdF9kYjoKPiAgICAgICBJdCB3aWxsIHNob3cgdGhlIGxpc3Qg
b2YgdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMgYW5kIGJpbmFyeSBoYXNoZXMKCnMvSXQgd2lsbCBzaG93
L1Nob3cvCgo+ICAgMi4gYXBwZW5kX2xpc3RfZGJ4Ogo+ICAgICAgIEl0IHdpbGwgc2hvdyB0aGUg
bGlzdCBvZiBkaXN0cnVzdGVkIGNlcnRpZmljYXRlcyBhbmQgYmluYXJ5L2NlcnRpZmljYXRlIGhh
c2hlcwoKcy9JdCB3aWxsIHNob3cvU2hvdy8gYW5kIGJlbG93IHBsZWFzZS4uLgoKPiAgIDMuIGFw
cGVuZF9hZGRfZGJfY2VydDoKPiAgICAgICBJdCB3aWxsIGFkZCB0aGUgdHJ1c3RlZCBjZXJ0aWZp
Y2F0ZSB0byB0aGUgZGIgbGlzdAo+ICAgNC4gYXBwZW5kX2FkZF9kYl9zaWc6Cj4gICAgICAgSXQg
d2lsbCBhZGQgdGhlIGNlcnRpZmljYXRlL2JpbmFyeSBoYXNoIHRvIHRoZSBkYiBsaXN0Cj4gICA1
LiBhcHBlbmRfcm1fZGJ4X2NlcnQ6Cj4gICAgICAgSXQgd2lsbCByZW1vdmUgdGhlIHRydXN0ZWQg
Y2VydGlmaWNhdGUgZnJvbSB0aGUgZGIgbGlzdAoKcy9kYi9kYngvCgo+ICAgNi4gYXBwZW5kX2Fk
ZF9kYnhfc2lnOgo+ICAgICAgIEl0IHdpbGwgYWRkIHRoZSBjZXJ0aWZpY2F0ZS9iaW5hcnkgaGFz
aCB0byB0aGUgZGJ4IGxpc3QKPgo+IE5vdGU6LQo+ICAgIFRoZSBhZGRpdGlvbi9kZWxldGlvbiBv
ZiB0cnVzdGVkIGNlcnRpZmljYXRlcyBhbmQgYmluYXJ5IGhhc2hlcwo+IGFyZSBub3QgYWxsb3dl
ZCBpbiBHUlVCIGNvbW1hbmQgcHJvbXB0IHdoaWxlIHNlY3VyZSBib290IGlzIGVuYWJsZWQuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4K
PiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgfCAz
NTEgKysrKysrKysrKysrKysrLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMjg2IGluc2VydGlvbnMo
KyksIDY1IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9h
cHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmMKPiBpbmRleCAxMzU2YmFiYWYuLmYyNWU0NzM0YiAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+ICsrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCj4gQEAgLTEwMiw2ICsx
MDIsMzggQEAgc3RhdGljIGVudW0KPiAgICBDSEVDS19TSUdTX0ZPUkNFRCA9IDIKPiAgfSBjaGVj
a19zaWdzID0gQ0hFQ0tfU0lHU19OTzsKPgo+ICtlbnVtCj4gK3sKPiArICBPUFRJT05fQklOQVJZ
X0hBU0ggPSAwLAo+ICsgIE9QVElPTl9DRVJUX0hBU0ggPSAxCj4gK307CgpQbGVhc2UgZGVmaW5l
IGVudW0gdHlwZSBwcm9wZXJseS9mdWxseSBhbmQgdXNlIGl0IG9yIHVzZSBwbGFpbiBjb25zdGFu
dHMuCgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10gPQo+
ICt7Cj4gKyAgeyJiaW5hcnktaGFzaCIsICdiJywgMCwgTl8oImhhc2ggZmlsZSBvZiB0aGUgYmlu
YXJ5LiIpLCAwLCBBUkdfVFlQRV9OT05FfSwKPiArICB7ImNlcnQtaGFzaCIsICdjJywgMSwgTl8o
Imhhc2ggZmlsZSBvZiB0aGUgY2VydGlmaWNhdGUuIiksIDAsIEFSR19UWVBFX05PTkV9LAo+ICsg
IHswLCAwLCAwLCAwLCAwLCAwfQo+ICt9Owo+ICsKPiArc3RhdGljIHZvaWQKPiArcHJpbnRfaGV4
IChjb25zdCBncnViX3VpbnQ4X3QgKmRhdGEsIGNvbnN0IGdydWJfc2l6ZV90IGxlbmd0aCkKCkNv
dWxkIHlvdSB1c2UgaGV4ZHVtcCBmdW5jdGlvbiBpbnN0ZWFkPwoKPiArewo+ICsgIGdydWJfc2l6
ZV90IGksIGNvdW50ID0gMDsKPiArCj4gKyAgZm9yIChpID0gMDsgaSA8IGxlbmd0aC0xOyBpKysp
Cj4gKyAgICB7Cj4gKyAgICAgIGdydWJfcHJpbnRmICgiJTAyeDoiLCBkYXRhW2ldKTsKPiArICAg
ICAgY291bnQrKzsKPiArICAgICAgaWYgKGNvdW50ID09IDE2KQo+ICsgICAgICAgIHsKPiArICAg
ICAgICAgIGdydWJfcHJpbnRmICgiXG5cdCAgICAgICIpOwo+ICsgICAgICAgICAgY291bnQgPSAw
Owo+ICsgICAgICAgIH0KPiArICAgIH0KPiArCj4gKyAgZ3J1Yl9wcmludGYgKCIlMDJ4XG4iLCBk
YXRhW2ldKTsKPiArfQo+ICsKPiAgLyoKPiAgICogR1VJRCBjYW4gYmUgdXNlZCB0byBkZXRlcm1p
bmUgdGhlIGhhc2hpbmcgZnVuY3Rpb24gYW5kCj4gICAqIGdlbmVyYXRlIHRoZSBoYXNoIHVzaW5n
IGRldGVybWluZWQgaGFzaGluZyBmdW5jdGlvbi4KPiBAQCAtNjM0LDM3ICs2NjYsMjAzIEBAIGdy
dWJfY21kX3ZlcmlmeV9zaWduYXR1cmUgKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9f
ICgodW51c2VkKSksIGludCBhcmdjCj4gIHsKPiAgICBncnViX2ZpbGVfdCBzaWduZWRfZmlsZTsK
PiAgICBncnViX2Vycl90IGVycjsKPiAtICBncnViX3VpbnQ4X3QgKmRhdGE7Cj4gLSAgZ3J1Yl9z
aXplX3QgZmlsZV9zaXplOwo+ICsgIGdydWJfdWludDhfdCAqc2lnbmVkX2RhdGE7Cj4gKyAgZ3J1
Yl9zaXplX3Qgc2lnbmVkX3NpemU7CgpJZiB3YW50IGJldHRlciBuYW1pbmcgcGxlYXNlIGNoYW5n
ZSB0aGF0IGluIG9yaWdpbmFsIHBhdGNoLgoKPiAgICBpZiAoYXJnYyAhPSAxKQo+IC0gICAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgIm9uZSBhcmd1bWVudCBleHBl
Y3RlZC4iKTsKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQs
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgImEgc2lnbmVkIGZpbGUgaXMgZXhwZWN0ZWQuXG5F
eGFtcGxlOlxuXHRhcHBlbmRfdmVyaWZ5IDxTSUdORUQgRklMRT5cbiIpOwo+Cj4gICAgZ3J1Yl9k
cHJpbnRmICgiYXBwZW5kZWRzaWciLCAidmVyaWZ5aW5nICVzXG4iLCBhcmdzWzBdKTsKPgo+ICAg
IHNpZ25lZF9maWxlID0gZ3J1Yl9maWxlX29wZW4gKGFyZ3NbMF0sIEdSVUJfRklMRV9UWVBFX1ZF
UklGWV9TSUdOQVRVUkUpOwo+ICAgIGlmIChzaWduZWRfZmlsZSA9PSBOVUxMKQo+IC0gICAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJjb3VsZCBub3Qgb3BlbiAl
cyBmaWxlLiIsIGFyZ3NbMF0pOwo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0ZJ
TEVfTk9UX0ZPVU5ELCAiY291bGQgbm90IG9wZW4gJXMgZmlsZS4iLCBhcmdzWzBdKTsKPgo+IC0g
IGVyciA9IGZpbGVfcmVhZF9hbGwgKHNpZ25lZF9maWxlLCAmZGF0YSwgJmZpbGVfc2l6ZSk7Cj4g
KyAgZXJyID0gZmlsZV9yZWFkX2FsbCAoc2lnbmVkX2ZpbGUsICZzaWduZWRfZGF0YSwgJnNpZ25l
ZF9zaXplKTsKPiAgICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCj4gLSAgICBlcnIgPSBncnVi
X3ZlcmlmeV9hcHBlbmRlZF9zaWduYXR1cmUgKGRhdGEsIGZpbGVfc2l6ZSk7Cj4gKyAgICBlcnIg
PSBncnViX3ZlcmlmeV9hcHBlbmRlZF9zaWduYXR1cmUgKHNpZ25lZF9kYXRhLCBzaWduZWRfc2l6
ZSk7Cj4KPiAgICBncnViX2ZpbGVfY2xvc2UgKHNpZ25lZF9maWxlKTsKPiAtICBncnViX2ZyZWUg
KGRhdGEpOwo+ICsgIGdydWJfZnJlZSAoc2lnbmVkX2RhdGEpOwo+ICsKPiArICByZXR1cm4gZXJy
OwoKQWxsIHRoZXNlcyBjaGFuZ2VzIGJlbG9uZyB0byBvcmlnaW5hbCBwYXRjaC4uLgoKPiArfQoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
