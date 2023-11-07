Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5E8DC4332F
	for <grub-devel@archiver.kernel.org>; Tue,  7 Nov 2023 18:32:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0QsD-0002aS-Ub; Tue, 07 Nov 2023 13:32:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0QsB-0002Ym-OP
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:32:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0Qs9-0007Ln-Ox
 for grub-devel@gnu.org; Tue, 07 Nov 2023 13:32:23 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39182 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjKGScT (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 7 Nov 2023 19:32:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 7 Nov 2023 19:32:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH 3/4] types: Split aligned and packed guids
Message-ID: <20231107183217.hcj6gx5dmlt3httm@tomti.i.net-space.pl>
References: <CAEaD8JP5GAcjvk7g+sWOr+gRwZH16Mmd0Ar2wk=JvLtKczFozw@mail.gmail.com>
 <20231106174924.erii4stwkjaio5fa@tomti.i.net-space.pl>
 <CAEaD8JMr2OWbD6JWHVDtYuvv3KPXpP=LK4AvUfe9M1vjy0eKbA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMr2OWbD6JWHVDtYuvv3KPXpP=LK4AvUfe9M1vjy0eKbA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gTW9uLCBOb3YgMDYsIDIwMjMgYXQgMTA6NTk6MDhQTSArMDEwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gPiBUaGVzZSBjYXN0cyBsb29rcyBzdHJhbmdlIGZvciBt
ZS4gQ291bGQgbm90IHdlIGNoYW5nZSB0aGUgZnVuY3Rpb25zCj4gPiBkZWNsYXJhdGlvbnMgaW4g
dGhlIGdydWJfZWZpX3J1bnRpbWVfc2VydmljZXM/IElmIG5vdCBJIHRoaW5rIHRoaXMKPiA+IGNo
YW5nZSBzaG91bGQgYmUgZXhwbGFpbmVkIGluIHRoZSBjb21taXQgbWVzc2FnZS4KPgo+IE5ldyBj
b21taXQgbWVzc2FnZToKPgo+ICAgICB0eXBlczogU3BsaXQgYWxpZ25lZCBhbmQgcGFja2VkIGd1
aWRzCj4KPiAgICAgT24gaWE2NCBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzIGFyZSBzdHJpY3QuIFdo
ZW4gd2UgcGFzcyBhIHBvaW50ZXIgdG8KPiAgICAgVVVJRCBpdCBuZWVkcyB0byBiZSBhdCBsZWFz
dCA0LWJ5dGUgYWxpZ25lZCBvciBFRkkgd2lsbCBjcmFzaC4KPiAgICAgT24gdGhlIG90aGVyIGhh
bmQgaW4gZGV2aWNlIHBhdGggdGhlcmUgaXMgbm8gcGFkZGluZyBmb3IgVVVJRCwgc28gd2UKPiAg
ICAgbmVlZCAyIHR5cGVzIGluIG9uZSBmb3Jtb3IgYW5vdGhlci4gTWFrZSA0LWJ5dGUgYWxpZ25l
ZCBhbmQgdW5hbGlnbmVkIHR5cGVzCj4KPiAgICAgVGhlIGNvZGUgaXMgc3RydWN0dXJlZCBpbiBh
IHdheSB0byBhY2NlcHQgdW5hbGlnbmVkIGlucHV0cwo+ICAgICBpbiBtb3N0IGNhc2VzIGFuZCBz
dXBwbHkgNC1ieXRlIGFsaWduZWQgb3V0cHV0cy4KPgo+ICAgICBFZmllbXUgY2FzZSBpcyBhIGJp
dCB1Z2x5IGJlY2F1c2UgdGhlcmUgaW5wdXRzIGFuZCBvdXRwdXRzIGFyZQo+ICAgICByZXZlcnNl
ZCBhbmQgc28gd2UgbmVlZCBjYXJlZnVsIGNhc3RzIHRvIGFjY291bnQgZm9yIHRoaXMKPiAgICAg
aW52ZXJzaW9uLgoKTEdUTSB0aG91Z2ggYWZ0ZXIgbW9yZSB0aGlua2luZyBJIHdvdWxkIGFkZCBz
b21ldGhpbmcgc2ltaWxhcgphcyBhIGNvbW1lbnQgYmVmb3JlIHRoZSBjYXN0cyBpbiB0aGUgZWZp
ZW11IGNvZGUuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
