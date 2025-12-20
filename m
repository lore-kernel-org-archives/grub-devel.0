Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8B8CD78797
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 13:35:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWx6l-0005sa-Ol; Sat, 20 Dec 2025 08:34:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWx6j-0005sS-Ea
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:34:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWx6h-0005J1-8a
 for grub-devel@gnu.org; Sat, 20 Dec 2025 08:34:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47708 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279974AblLTNes (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 14:34:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 14:34:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com
Subject: Re: [PATCH v2] ieee1275 : Add a check for invalid partition number
Message-ID: <20251220133447.2xfvrzfvujksmd6j@tomti.i.net-space.pl>
References: <20251202125944.74874-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251202125944.74874-1-avnish@linux.ibm.com>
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

T24gVHVlLCBEZWMgMDIsIDIwMjUgYXQgMDY6Mjk6NDRQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQWRkaW5nIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1
Yl9zdHJ0b3VsKCkgY2FuIGZhaWwKPiBpbiBzZXZlcmFsIHNjZW5hcmlvcyBsaWtlIGludmFsaWQg
aW5wdXQsIG92ZXJmbG93LCBldGMgd2lsbCByZXN1bHQgaW4KPiBhbiBpbnZhbGlkIHBhcnRpdGlv
biBudW1iZXIgd2hpY2ggY291bGQgbGVhZCB0byBhbiB1bmRlZmluZWQgYmVoYXZpb3IuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0t
Cj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIHwgMTMgKysrKysrKysrKysrLQo+
ICAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIGIvZ3J1Yi1jb3JlL2tl
cm4vaWVlZTEyNzUvb3BlbmZ3LmMKPiBpbmRleCAzYjQ5MmRkLi5lODJkYzM0IDEwMDY0NAo+IC0t
LSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tl
cm4vaWVlZTEyNzUvb3BlbmZ3LmMKPiBAQCAtNTEyLDcgKzUxMiwxOCBAQCBncnViX2llZWUxMjc1
X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQo+ICAgICAgfQo+ICAgIGlmIChwYXJ0
aXRpb24gJiYgcGFydGl0aW9uWzBdKQo+ICAgICAgewo+IC0gICAgICB1bnNpZ25lZCBpbnQgcGFy
dG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0aXRpb24sIDAsIDApOwo+ICsgICAgICBjaGFyICplbmRw
dHI7Cj4gKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwoKWW91IHNob3VsZCBkbyB0
aGlzIHJlc2V0IGFmdGVyIGdydWJfc3RydG91bCgpIGNhbGwuIFRoZSBjb21taXQgNTMzY2Q0ZDY4
CihibHN1a2k6IEZpeCBncnViX2Vycm5vIGxlYWthZ2UgaW4gYmxzdWtpX2lzX2RlZmF1bHRfZW50
cnkoKSkgZXhwbGFpbnMgd2h5LgoKPiArICAgICAgdW5zaWduZWQgaW50IHBhcnRubyA9IGdydWJf
c3RydG91bCAocGFydGl0aW9uLCAmZW5kcHRyLCAwKTsKCkRvIG5vdCBjYXN0IHJlc3VsdCBpbW1l
ZGlhdGVseSB0byBzaG9ydGVyIHR5cGUuIFlvdSBhcmUgbm90IGFibGUgdG8KZGV0ZWN0IG92ZXJm
bG93IHRoZW4uIEZpcnN0IGFzc2lnbiByZXN1bHQgdG8gdHlwZSBzaXplIGVxdWFsIHRvIHR5cGUK
cmV0dXJuZWQgYnkgdGhlIGdydWJfc3RydG91bCgpIGZ1bmN0aW9uIGFuZCB0aGVuIGNoZWNrIGZv
ciBvdmVyZmxvd3MKcHJvcGVybHkuCgo+ICsgICAgICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VS
Ul9OT05FIHx8ICplbmRwdHIgIT0gJ1wwJykKClRoaXMgY2hlY2sgaXMgbm90IHJlbGlhYmxlLiBQ
bGVhc2UgdGFrZSBhIGxvb2sgYXQgdGhlIGNvbW1pdCBhYzhhMzdkZGEKKG5ldC9odHRwOiBBbGxv
dyB1c2Ugb2Ygbm9uLXN0YW5kYXJkIFRDUC9JUCBwb3J0cykuIEl0IHNob3dzIGhvdyBpdApzaG91
bGQgYmUgZG9uZSBjb3JyZWN0bHkuIEV2ZW4gaXQgaXMgcmV2ZXJ0ZWQgbm93LgoKQnkgdGhlIHdh
eSwgaXQgd291bGQgYmUgbmljZSBpZiB5b3UgY291bGQgdmVyaWZ5IGNvcnJlY3RuZXNzIG9mCnN0
cnRvdWwoKS9ncnViX3N0cnRvdWwoKS8uLi4gY2FsbHMvY2hlY2tzIGluIHRoZSBHUlVCIGNvZGUg
YWZ0ZXIKdGhlIHJlbGVhc2UuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
