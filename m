Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 049DCC7EE30
	for <grub-devel@archiver.kernel.org>; Thu, 26 Jun 2025 13:30:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUmfc-0005Hy-BO; Thu, 26 Jun 2025 09:29:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUmfa-0005HZ-Je
 for grub-devel@gnu.org; Thu, 26 Jun 2025 09:29:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uUmfY-0001BO-Q1
 for grub-devel@gnu.org; Thu, 26 Jun 2025 09:29:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54990 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1920305AblFZN3b (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 26 Jun 2025 15:29:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 26 Jun 2025 15:29:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 0/6] Adjustments for EFI "linux" command and
Message-ID: <20250626132928.uicb3ihsnurffgbs@tomti.i.net-space.pl>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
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

T24gV2VkLCBKdW4gMjUsIDIwMjUgYXQgMDI6NDI6MzdQTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFRoZSBzZXJpZXMgc3RhcnRlZCBmcm9tIHRoZSBpc3N1
ZSB0aGF0IExvYWRPcHRpb25zLCBpZiBwcm92aWRpbmcganVzdAo+IGNvbW1hbmQgbGluZSBhcmd1
bWVudHMgc2hvdWxkIGJlIE5VTC10ZXJtaW5hdGVkLgo+IEJ1dCB0aGlzIGNhcnJpZWQgc29tZSB1
cGRhdGVzIHRvIGFkanVzdCB0aGUgY29kZSBwcm9wZXJseS4KPgo+IENoYW5nZXMgc2luY2UgdjM6
Cj4gLSB1c2UgcHJvcGVyIGxlbmd0aCBjb252ZXJ0aW5nIGFyZ3Mgc3RyaW5nOwo+IC0gYWRkZWQg
UmV2aWV3ZWQtYnkgY29tbWVudHMuCj4KPiBGcmVkaWFubyBaaWdsaW8gKDYpOgo+ICAgbG9hZGVy
L2VmaS9saW51eDogUmVtb3ZlIHVzZWxlc3MgYXNzaWdubWVudAo+ICAgaW5jbHVkZS9ncnViL2No
YXJzZXQuaDogVXBkYXRlIGRvY3VtZW50YXRpb24KPiAgIGxvYWRlci9lZmkvbGludXg6IERvIG5v
dCBwYXNzIGV4Y2Vzc2l2ZSBzaXplIGZvciBzb3VyY2Ugc3RyaW5nCj4gICBsb2FkZXIvZWZpL2xp
bnV4OiBVc2UgcHJvcGVyIHR5cGUgZm9yICJsZW4iIHZhcmlhYmxlCj4gICBsb2FkZXIvZWZpL2xp
bnV4OiBVc2Ugc2l6ZW9mIGluc3RlYWQgb2YgY29uc3RhbnQKPiAgIGxvYWRlci9lZmkvbGludXg6
IENvcnJlY3RseSB0ZXJtaW5hdGUgTG9hZE9wdGlvbnMgZmllbGQKCkZvciBhbGwgcGF0Y2hlcyBS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
