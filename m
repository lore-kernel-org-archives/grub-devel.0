Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3175AC48260
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 18:46:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rY9Pm-0008Q7-LP; Thu, 08 Feb 2024 13:46:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY9Pl-0008Pw-E0
 for grub-devel@gnu.org; Thu, 08 Feb 2024 13:46:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rY9Pj-0004PQ-I1
 for grub-devel@gnu.org; Thu, 08 Feb 2024 13:46:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47746 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2219259AbkBHSqV (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 19:46:21 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 19:46:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Simon Rowe <simon.rowe@nutanix.com>
Cc: grub-devel@gnu.org
Subject: Re: Proposal: disaggregated kernel parameters for Linux
Message-ID: <20240208184619.fdxykz5wy4jlxbtj@tomti.i.net-space.pl>
References: <DM8PR02MB81213099379C2829D48782AB93422@DM8PR02MB8121.namprd02.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DM8PR02MB81213099379C2829D48782AB93422@DM8PR02MB8121.namprd02.prod.outlook.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01,
 URIBL_SBL_A=0.1 autolearn=ham autolearn_force=no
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

SGksCgpPbiBGcmksIEZlYiAwMiwgMjAyNCBhdCAwOTo1ODowNkFNICswMDAwLCBTaW1vbiBSb3dl
IHdyb3RlOgo+IEkgaGF2ZSBhIHN1Z2dlc3Rpb24gSeKAmWQgbGlrZSB0byBoYXZlIGZlZWRiYWNr
IG9uIHJlZ2FyZGluZyB0aGUgbWFuYWdlbWVudCBvZgo+IExpbnV4IGtlcm5lbCBwYXJhbWV0ZXJz
Lgo+IMKgCj4gVG9kYXkgdGhlIHBhcmFtZXRlcnMgZm9yIGEgTGludXggbWVudSBlbnRyeSBoYXZl
IHRvIGJlIHNwZWNpZmllZCBpbiB0aGUKPiBHUlVCX0NNRExJTkVfTElOVVggZW50cnkgb2YgL2V0
Yy9kZWZhdWx0L2dydWIuIFRoZXNlIHBhcmFtZXRlcnMgY292ZXIgYSBudW1iZXIKPiBvZiBwdXJw
b3Nlcywgbm90IGp1c3QgdGhlIGtlcm5lbCAoZS5nLiBpbml0cmQsIHN5c3RlbWQgZXRjKS4gQ2hh
bmdlcyBuZWVkIHRvIGJlCj4gbWFkZSBmb3IgYSB2YXJpZXR5IG9mIHJlYXNvbnMgYW5kIGF0IGRp
ZmZlcmVudCB0aW1lcywgZGVmaW5pbmcgYSBuZXcgcGFyYW1ldGVyCj4gKG9yIGNoYW5naW5nIGFu
IGV4aXN0aW5nIG9uZSkgcmVxdWlyZXMgdGhpcyBzaW5nbGUgbGluZSB0byBiZSB1cGRhdGVkLiBE
b2luZyBzbwo+IGlzIGF3a3dhcmQsIHRvIGJlIGlkZW1wb3RlbnQgeW91IGZpcnN0IGhhdmUgdG8g
Y2hlY2sgaWYgdGhlIHBhcmFtZXRlciBpcwo+IHByZXNlbnQsIHRoZW4geW91IGhhdmUgdG8gZmlu
ZCB0aGUgYXBwcm9wcmlhdGUgaW5zZXJ0aW9uIHBvaW50IChzb21lIHBhcmFtZXRlcnMKPiBhcmUg
c2Vuc2l0aXZlIHRvIG9yZGVyaW5nKS4KPiDCoAo+IE1hbnkgdXNlcnNwYWNlIHN1YnN5c3RlbXMg
dG9kYXkgdXNlIGEgY29sbGVjdGlvbiBvZiBkcm9waW4gZmlsZXMgaW4gb25lIG9yIG1vcmUKPiBk
aXJlY3RvcmllcyB3aGljaCBhcmUgdGhlbiByZWFkIGluIGEgd2VsbC1kZWZpbmVkIG9yZGVyIHRv
IGNyZWF0ZSBhIGZpbmFsCj4gY29uZmlndXJhdGlvbiBkZWZpbml0aW9uLiBUaGlzIGhhcyBhIG51
bWJlciBvZiBhZHZhbnRhZ2VzOgo+IMKgCj4gwqAgwqAgKiBwYXJhbWV0ZXJzIGNhbiBiZSBncm91
cGVkIGxvZ2ljYWxseSB0b2dldGhlcgo+IMKgIMKgICogcGFyYW1ldGVycyBjYW4gYmUgcGFja2Fn
ZWQgd2l0aCB0aGVpciBhcHByb3ByaWF0ZSBjb21wb25lbnQKPiDCoCDCoCAqIHBhcmFtZXRlcnMg
Y2FuIG1vZGlmaWVkIHNpbXBseSBieSB1cGRhdGluZyBhIGZpbGUgKHdoaWNoIGNhbiBiZSBkb25l
Cj4gYXRvbWljYWxseSkKPiDCoCDCoCAqIG9yZGVyaW5nIGNhbiBiZSBpbmRpY2F0ZWQgYnkgdGhl
IG5hbWUgb2YgdGhlIGZpbGUgKHVzdWFsbHkgd2l0aCBhIHR3bwo+IGRpZ2l0IG51bWJlciBwcmVm
aXgpCj4gwqAgwqAgKiBkaXN0aW5jdGlvbiBjYW4gYmUgbWFkZSBiZXR3ZWVuIGRpc3RybyBkZWZh
dWx0cyBhbmQgdmFsdWVzIGFuCj4gYWRtaW5pc3RyYXRvciBoYXMgY2hvc2VuIGFzIG92ZXJyaWRl
cwo+IMKgCj4gVGhpcyBjb25jZXB0IGNvdWxkIGJlIHVzZWQgYnkgR1JVQiB0byBidWlsZCB1cCB0
aGUgTGludXgga2VybmVsIHBhcmFtZXRlcnMKPiBkeW5hbWljYWxseSB3aGVuIHRoZSBjb25maWcg
aXMgZ2VuZXJhdGVkLgo+IMKgCj4gSGVyZeKAmXMgYW4gZXhhbXBsZToKPiDCoAo+IFRoZSBpbnN0
YWxsZXIgZGVwbG95cyB0aGUgZmlsZSAvdXNyL2xpYi9rZXJuZWwuZC81MC1jb25zb2xlLmNvbmYK
PiDCoAo+IMKgwqAgwqAgY29uc29sZT10dHkwCj4gwqAKPiBhcyBhIGRpc3RybyBkZWZhdWx0LiBB
biBhZG1pbiBjYW4gY2hvb3NlIHRvIGRlcGxveSAvZXRjL2tlcm5lbC5kLzU1LXNlcmlhbC0KPiBj
b25zb2xlLmNvbmYgd2l0aAo+IMKgCj4gwqAgwqAgY29uc29sZT10dHlTMSwxMTUyMDAKPiDCoAo+
IHRvIGFkZCBhIHNlcmlhbCBjb25zb2xlIHRoYXTigJlzIHRoZSBkZWZhdWx0IGluc3RlYWQuCj4g
wqAKPiBBbiBleGFtcGxlIG9mIHJlcGxhY2VtZW50IChyYXRoZXIgdGhhbiBleHRlbnNpb24pLCB0
aGUga2R1bXAgcGFja2FnZSBjb3VsZAo+IGluc3RhbGwgdGhlIGZpbGUgL3Vzci9saWIva2VybmVs
LmQvMTAtY3Jhc2hkdW1wLmNvbmYKPiDCoAo+IMKgIMKgIGNyYXNoa2VybmVsPWF1dG8KPiDCoAo+
IGJ1dCB0aGUgYWRtaW4gZmluZHMgaGUgbmVlZHMgbW9yZSBzcGVjaWZpYyBzZXR0aW5ncyBzbyBo
ZSBjcmVhdGVzIC9ldGMvCj4ga2VybmVsLmQvMTAtY3Jhc2hkdW1wLmNvbmYgd2l0aAo+IMKgCj4g
wqAgwqAgY3Jhc2hrZXJuZWw9MzJHLTk2RzoxMjhNLDk2Ry06MjU2TQo+IMKgCj4gaW4gdGhpcyBz
Y2VuYXJpbyB0aGUgZmlsZSB3aXRoaW4gL2V0Yy9rZXJuZWwuZC8gZW50aXJlbHkgcmVwbGFjZXMg
dGhlIGZpbGUgb2YKPiB0aGUgc2FtZSBuYW1lIGluIC91c3IvbGliL2tlcm5lbC5kLy4KPiDCoAo+
IEZpbGVzIGNvdWxkIGFsc28gY29udGFpbiBjb21tZW50cyB0byBleHBsYWluIHRoZWlyIHB1cnBv
c2UuCj4gwqAKPiBPZiBjb3Vyc2UgdGhpcyBjb3VsZCBhbHNvIGJlIHV0aWxpemVkIGJ5IG90aGVy
IGJvb3Rsb2FkZXJzIChhbmQgd291bGQgdGhlcmVmb3JlCj4gbWFrZSBtYW5hZ2VtZW50IG9mIHBh
cmFtZXRlcnMgY29uc2lzdGVudCBhY3Jvc3MgZGlmZmVyZW50IHBsYXRmb3JtcykuCj4gwqAKPiBJ
IGhhdmUgYSBwcm9vZiBvZiBjb25jZXB0IGZvciBhIHNwZWNpZmljIHVzZWNhc2UuIElmIHRoZXJl
4oCZcyBpbnRlcmVzdCBpbiB0aGlzCj4gYXBwcm9hY2ggSSBjYW4gdHJhbnNmb3JtIHRoaXMgaW50
byBzb21ldGhpbmcgbW9yZSBnZW5lcmljIGFuZCBzZW5kIG91dCBhIHNldCBvZgo+IHBhdGNoZXMu
CgpMb29rcyBpbnRlcmVzdGluZy4gVGhvdWdoIEkgdGhpbmsgdGhpcyBjb3VsZCBhbHNvIGJlIGFw
cGxpZWQgdG8gb3RoZXIKa2VybmVscy9YZW4vLi4uIERpZCB5b3UgdGhpbmsgaG93IHRoaXMgY291
bGQgaW50ZXJhY3Qgd2l0aCB0aGUgQm9vdApMb2FkZXIgU3BlY2lmaWNhdGlvbiAoQkxTKSBbMV0g
dG9vPyBJdCBpcyBub3QgeWV0IGltcGxlbWVudGVkIGluIHRoZQpHUlVCIGJ1dCBJIGhvcGUgd2Ug
d2lsbCBnZXQgaXQgaW4gdGhlIGZvbGxvd2luZyBtb250aHMuLi4KCkRhbmllbAoKWzFdIGh0dHBz
Oi8vdWFwaS1ncm91cC5vcmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvYm9vdF9sb2FkZXJfc3BlY2lm
aWNhdGlvbi8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
