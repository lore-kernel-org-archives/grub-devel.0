Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 258A0C83F2D
	for <grub-devel@archiver.kernel.org>; Tue, 15 Jul 2025 17:36:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubjYe-0004Pq-Fa; Tue, 15 Jul 2025 13:35:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubj8P-0006l3-9h
 for grub-devel@gnu.org; Tue, 15 Jul 2025 13:08:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ubj8M-00048T-0B
 for grub-devel@gnu.org; Tue, 15 Jul 2025 13:08:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59522 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1919390AblGORH4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 15 Jul 2025 19:07:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 15 Jul 2025 19:07:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v5 10/21] appended signatures: Parse X.509 certificates
Message-ID: <20250715170755.5llhcuqcw464bere@tomti.i.net-space.pl>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
 <20250714173513.68324-11-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250714173513.68324-11-sudhakar@linux.ibm.com>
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

T24gTW9uLCBKdWwgMTQsIDIwMjUgYXQgMTE6MDU6MDJQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoaXMgY29kZSBhbGxvd3MgdXMgdG8gcGFyc2U6Cj4KPiAgLSBYLjUwOSBj
ZXJ0aWZpY2F0ZXM6IGF0IGxlYXN0IGVub3VnaCB0byB2ZXJpZnkgdGhlIHNpZ25hdHVyZXMgb24g
dGhlCj4gICAgUEtDUyM3IG1lc3NhZ2VzLiBXZSBleHBlY3QgdGhhdCB0aGUgY2VydGlmaWNhdGVz
IGVtYmVkZGVkIGluIEdSVUIgd2lsbAo+ICAgIGJlIGxlYWYgY2VydGlmaWNhdGVzLCBub3QgQ0Eg
Y2VydGlmaWNhdGVzLiBUaGUgcGFyc2VyIGVuZm9yY2VzIHRoaXMuCj4KPiAgLSBYLjUwOSBjZXJ0
aWZpY2F0ZXMgc3VwcG9ydCB0aGUgRXh0ZW5kZWQgS2V5IFVzYWdlIGV4dGVuc2lvbiBhbmQgaGFu
ZGxlCj4gICAgaXQgYnkgdmVyaWZ5aW5nIHRoYXQgdGhlIGNlcnRpZmljYXRlIGhhcyBhIENvZGUg
U2lnbmluZyB1c2FnZS4KPgo+IFNpZ25lZC1vZmYtYnk6IEphdmllciBNYXJ0aW5leiBDYW5pbGxh
cyA8amF2aWVybUByZWRoYXQuY29tPiAjIEVLVSBzdXBwb3J0Cj4gUmVwb3J0ZWQtYnk6IE1pY2hh
bCBTdWNoYW5layA8bXN1Y2hhbmVrQHN1c2UuY29tPiAjIGtleSB1c2FnZSBpc3N1ZQo+IFNpZ25l
ZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBB
dm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpbLi4uXQoKPiArc3RhdGljIGdydWJf
ZXJyX3QKPiArZ3J1Yl94NTA5X3JlYWRfc3ViamVjdF9wdWJsaWNfa2V5IChhc24xX25vZGUgYXNu
LCBzdHJ1Y3QgeDUwOV9jZXJ0aWZpY2F0ZSAqcmVzdWx0cykKPiArewo+ICsgIGludCByZXN1bHQ7
Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gKyAgY29uc3QgY2hhciAqYWxnb19uYW1lID0gInRic0Nl
cnRpZmljYXRlLnN1YmplY3RQdWJsaWNLZXlJbmZvLmFsZ29yaXRobS5hbGdvcml0aG0iOwo+ICsg
IGNvbnN0IGNoYXIgKnBhcmFtc19uYW1lID0gInRic0NlcnRpZmljYXRlLnN1YmplY3RQdWJsaWNL
ZXlJbmZvLmFsZ29yaXRobS5wYXJhbWV0ZXJzIjsKPiArICBjb25zdCBjaGFyICpwa19uYW1lID0g
InRic0NlcnRpZmljYXRlLnN1YmplY3RQdWJsaWNLZXlJbmZvLnN1YmplY3RQdWJsaWNLZXkiOwo+
ICsgIGNoYXIgYWxnb19vaWRbTUFYX09JRF9MRU5dOwo+ICsgIGludCBhbGdvX3NpemUgPSBzaXpl
b2YgKGFsZ29fb2lkKTsKPiArICBjaGFyIHBhcmFtc192YWx1ZVsyXTsKPiArICBpbnQgcGFyYW1z
X3NpemUgPSBzaXplb2YgKHBhcmFtc192YWx1ZSk7Cj4gKyAgZ3J1Yl91aW50OF90ICprZXlfZGF0
YSA9IE5VTEw7Cj4gKyAgaW50IGtleV9zaXplID0gMDsKPiArICB1bnNpZ25lZCBpbnQga2V5X3R5
cGU7Cj4gKwo+ICsgIC8qIEFsZ29yaXRobTogc2VlIG5vdGVzIGZvciByc2FFbmNyeXB0aW9uX29p
ZC4gKi8KPiArICByZXN1bHQgPSBhc24xX3JlYWRfdmFsdWUgKGFzbiwgYWxnb19uYW1lLCBhbGdv
X29pZCwgJmFsZ29fc2l6ZSk7Cj4gKyAgaWYgKHJlc3VsdCAhPSBBU04xX1NVQ0NFU1MpCj4gKyAg
ICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZJTEVfVFlQRSwgImVycm9yIHJlYWRp
bmcgeDUwOSBwdWJsaWMga2V5IGFsZ29yaXRobTogJXMiLAo+ICsgICAgICAgICAgICAgICAgICAg
ICAgIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCkpOwo+ICsKPiArICBpZiAoZ3J1Yl9zdHJuY21wIChh
bGdvX29pZCwgcnNhRW5jcnlwdGlvbl9vaWQsIHNpemVvZiAocnNhRW5jcnlwdGlvbl9vaWQpKSAh
PSAwKQo+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX05PVF9JTVBMRU1FTlRFRF9Z
RVQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgInVuc3VwcG9ydGVkIHg1MDkgcHVibGljIGtl
eSBhbGdvcml0aG06ICVzIiwgYWxnb19vaWQpOwo+ICsKPiArICAvKgo+ICsgICAqIFJGQyAzMjc5
IDIuMy4xCj4gKyAgICogVGhlIHJzYUVuY3J5cHRpb24gT0lEIGlzIGludGVuZGVkIHRvIGJlIHVz
ZWQgaW4gdGhlIGFsZ29yaXRobSBmaWVsZAo+ICsgICAqIG9mIGEgdmFsdWUgb2YgdHlwZSBBbGdv
cml0aG1JZGVudGlmaWVyLiAgVGhlIHBhcmFtZXRlcnMgZmllbGQgTVVTVAo+ICsgICAqIGhhdmUg
QVNOLjEgdHlwZSBOVUxMIGZvciB0aGlzIGFsZ29yaXRobSBpZGVudGlmaWVyLgo+ICsgICAqLwo+
ICsgIHJlc3VsdCA9IGFzbjFfcmVhZF92YWx1ZSAoYXNuLCBwYXJhbXNfbmFtZSwgcGFyYW1zX3Zh
bHVlLCAmcGFyYW1zX3NpemUpOwo+ICsgIGlmIChyZXN1bHQgIT0gQVNOMV9TVUNDRVNTKQo+ICsg
ICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJlcnJvciByZWFk
aW5nIHg1MDkgcHVibGljIGtleSBwYXJhbWV0ZXJzOiAlcyIsCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgYXNuMV9zdHJlcnJvciAocmVzdWx0KSk7Cj4gKwo+ICsgIGlmIChwYXJhbXNfdmFsdWVb
MF0gIT0gQVNOMV9UQUdfTlVMTCkKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfRklMRV9UWVBFLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICJpbnZhbGlkIHg1MDkgcHVi
bGljIGtleSBwYXJhbWV0ZXJzOiBleHBlY3RlZCBOVUxMLiIpOwoKRXJyb3IgbWVzc2FnZXMgZG9l
cyBub3QgZW5kIHdpdGggZnVsbCBzdG9wLiBJIHNhdyBpdCBpbiBhIGZldyBwbGFjZXMgaGVyZS4K
UGxlYXNlIGZpeCBpdCBpbiBhbGwgcGF0Y2hlcyBpZiBuZWVkZWQuIElmIHlvdSBkbyB0aGF0IHlv
dSBjYW4gcmV0YWluIG15IFJCLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
