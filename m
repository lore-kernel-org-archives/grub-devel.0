Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28377E668AE
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 14:20:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWxom-0006iu-4M; Sat, 20 Dec 2025 09:20:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxoi-0006hd-KJ
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:20:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxog-0000Ka-3H
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:20:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47902 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998669AblLTOUP (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 15:20:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 15:20:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 stefanb@linux.ibm.com
Subject: Re: [PATCH] grub-mkimage: Add SBAT metadata check
Message-ID: <20251220142014.mzvk2luwuxn5emlh@tomti.i.net-space.pl>
References: <20251219100218.73961-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251219100218.73961-1-sudhakar@linux.ibm.com>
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

T24gRnJpLCBEZWMgMTksIDIwMjUgYXQgMDM6MzI6MThQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoZSBncnViLW1raW1hZ2UgZG9lcyBub3QgY2hlY2sgaWYgdGhlIFNCQVQg
bWV0YWRhdGEgZmlsZSBpcyBlbXB0eSBvciBub3Qgd2hlbgo+IGNyZWF0aW5nIGNvcmUgaW1hZ2Ug
d2l0aCB0aGUgU0JBVCBtZXRhZGF0YSBmaWxlLiBJdCBsZWFkcyB0byBhZGRpbmcgdGhlIGVtcHR5
IFNCQVQKPiBFTEYgbm90ZSBmb3IgUG93ZXJQQyBhbmQgdGhlIC5zYmF0IHNlY3Rpb24gZm9yIEVG
SS4gRml4aW5nIHRoaXMgYnkgY2hlY2tpbmcgdGhlCj4gU0JBVCBtZXRhZGF0YSBmaWxlIHNpemUg
YmVmb3JlIGFkZGluZyBpdCB0byB0aGUgRUxGIG5vdGUgb3IgLnNiYXQgc2VjdGlvbi4KPgo+IFNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
PiAtLS0KPiAgdXRpbC9ta2ltYWdlLmMgfCA5ICsrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3V0aWwvbWtp
bWFnZS5jIGIvdXRpbC9ta2ltYWdlLmMKPiBpbmRleCBmMzY0YTU3MTguLjdjYTU4MGU5OCAxMDA2
NDQKPiAtLS0gYS91dGlsL21raW1hZ2UuYwo+ICsrKyBiL3V0aWwvbWtpbWFnZS5jCj4gQEAgLTk2
Myw2ICs5NjMsMTIgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpk
aXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKPgo+ICAgIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiAo
aW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9FRkkgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFH
RV9QUEMpKQo+ICAgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJTQkFUIGRhdGEgY2FuIGJlIGFkZGVk
IG9ubHkgdG8gRUZJIG9yIHBvd2VycGMtaWVlZTEyNzUgaW1hZ2VzIikpOwo+ICsgIGVsc2UgaWYg
KHNiYXRfcGF0aCAhPSBOVUxMKQo+ICsgICAgewo+ICsgICAgICBzYmF0X3NpemUgPSBncnViX3V0
aWxfZ2V0X2ltYWdlX3NpemUgKHNiYXRfcGF0aCk7Cj4gKyAgICAgIGlmICghc2JhdF9zaXplKQoK
SSB0aGluayBpdCBpcyBub3QgZnVsbHkgY29ycmVjdC4gU0JBVCBzaG91bGQgY29udGFpbiBhdCBs
ZWFzdCBoZWFkZXIuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
