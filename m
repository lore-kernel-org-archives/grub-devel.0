Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70C90FCE093
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 14:27:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvcL4-0007EZ-Na; Thu, 26 Feb 2026 09:27:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vvcKh-0007CL-Q4
 for grub-devel@gnu.org; Thu, 26 Feb 2026 09:27:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vvcKe-0003Vb-PQ
 for grub-devel@gnu.org; Thu, 26 Feb 2026 09:27:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59250 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2288157AbmBZO1I (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 Feb 2026 15:27:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 Feb 2026 15:27:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/4] C23 string func() handling updates
Message-ID: <20260226142706.x6txx7w2xuu6jki4@tomti.i.net-space.pl>
References: <cover.1771980262.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1771980262.git.nvinson234@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -8
X-Spam_score: -0.9
X-Spam_bar: /
X-Spam_report: (-0.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.306, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.668,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVHVlLCBGZWIgMjQsIDIwMjYgYXQgMDc6NDg6MzhQTSAtMDUwMCwgTmljaG9sYXMgVmluc29u
IHdyb3RlOgo+IFdpdGggQzIzLCB0aGUgZm9sbG93aW5nIDEyIGZ1bmN0aW9ucyB3ZXJlIHVwZGF0
ZWQgdG8gaGF2ZSAnY29uc3QtYXdhcmUnCj4gcmV0dXJuIHR5cGVzOgo+Cj4gYnNlYXJjaCgpLCBi
c2VhcmNoX3MoKSwgbWVtY2hyKCksIHN0cmNocigpLCBzdHJwYnJrKCksIHN0cnJjaHIoKSwKPiBz
dHJzdHIoKSwgd2NzY2hyKCksIHdjc3BicmsoKSwgd2NzcmNocigpLCB3Y3NzdHIoKSwgYW5kIHdt
ZW1jaHIoKS4KPgo+IE9mIHRoZXNlIGZ1bmN0aW9ucywgc3RyY2hyKCksIHN0cnBicmsoKSwgc3Ry
cmNocigpLCBhbmQgc3Ryc3RyKCksIGFyZQo+IHVzZWQgd2l0aGluIEdSVUIsIGFuZCBmb3IgMyBv
ZiB0aGVzZSBmdW5jdGlvbnMsIHN0cmNocigpLCBzdHJyY2hyKCksIGFuZAo+IHN0cnN0cigpLCBz
b21lIG9mIHRoZWlyIGNhbGxzIHdpdGhpbiBHUlVCIGFyZSBub3cgcmVzdWx0aW5nIGluCj4gY29t
cGlsZS10aW1lIGVycm9ycyBkdWUgdG8gdGhlIEMyMyBjaGFuZ2VzIGFuZCAnZGlzY2FyZGluZyBx
dWFsaWZpZXInCj4gZXJyb3JzLiBUaGUgZXJyb3JzIGFyZSBnZW5lcmF0ZWQgYnkgZWxldmF0aW5n
ICdkaXNjYXJkaW5nIHF1YWxpZmllcicKPiB3YXJuaW5ncyB0byBlcnJvci1sZXZlbC4gQSBwcm9t
b3Rpb24gR1JVQidzIGJ1aWxkIHN5c3RlbSBkZWZhdWx0cyB0bwo+IGRvaW5nLgo+Cj4gTW9zdCBv
ZiB0aGUgY2hhbmdlcyB0aGlzIHBhdGNoIHNlcmllcyBtYWtlcyB0byBmaXggdGhlc2UgZXJyb3Jz
IGFyZQo+IHNpbXBsZSBhbmQgb25seSByZXF1aXJpbmcgY2hhbmdpbmcgYSB2YXJpYWJsZSdzIHR5
cGUgZnJvbSAnY2hhciAqJyB0bwo+ICdjb25zdCBjaGFyIConLiAgSG93ZXZlciwgdGhlIGNoYW5n
ZXMgaW4gb2ZwYXRoLmMgYXJlIG1vcmUgaW52b2x2ZWQgYXMKPiB0aGV5IGFsc28gdXBkYXRlIHRo
ZSB3YXkgbGVuZ3RocyBhcmUgY2FsY3VsYXRlZCBhbmQgKnByaW50ZigpIGZ1bmN0aW9ucwo+IGFy
ZSBjYWxsZWQgYXMgYSByZXN1bHQgb2YgdGhlc2UgQzIzIGNoYW5nZXMuCj4KPiBGdXJ0aGVybW9y
ZSwgdGhlIGNoYW5nZXMgYXJlIG5lZWRlZCBhcyBDIHJ1bnRpbWUgbGlicmFyaWVzLCBub3RhYmx5
Cj4gZ2xiYyBzdGFydGluZyB3aXRoIHZlcnNpb24gMi40MywgYXJlIGltcGxlbWVudGluZyB0aGUg
Y2hhbmdlcyB0aGUgQzIzCj4gc3RhbmRhcmQgcmVxdWlyZXMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBO
aWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29tPgo+Cj4gTmljaG9sYXMgVmluc29u
ICg0KToKPiAgIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYzogVXBkYXRlIHN0cnN0cigp
IGNhbGxzCj4gICBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmM6IGNvcnJlY3QgcGF0aF9z
aXplIGNhbGN1bGF0aW9uCj4gICB1dGlsL3Byb2JlLmM6IHNhdmUgc3RycmNocigpIHJldCB2YWwg
dG8gY29uc3QgZGF0YSBwdHIuCj4gICB1dGlsL3Jlc29sdmUuYzogU2F2ZSBzdHJbcl1jaHIoKSBy
ZXQgdmFsIHRvIGNvbnN0IGRhdGEgcHRyCgpGb3IgYWxsIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpUaGFuayB5b3UgZm9yIGZp
eGluZyB0aGVzZSBpc3N1ZXMhCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
