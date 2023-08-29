Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5D9BC6FA8F
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 13:49:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qaz5d-0000vQ-AB; Tue, 29 Aug 2023 09:49:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qaz5V-0000ou-MI
 for grub-devel@gnu.org; Tue, 29 Aug 2023 09:48:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qaz5R-00066D-3S
 for grub-devel@gnu.org; Tue, 29 Aug 2023 09:48:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43878 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183245AbjH2Nsl (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Aug 2023 15:48:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Aug 2023 15:48:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB development mailing list <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] efi/gop: require shadow if PixelBltOnly
Message-ID: <20230829134840.uy5xyfyeufguaq6r@tomti.i.net-space.pl>
References: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBBdWcgMjgsIDIwMjMgYXQgMTE6NTA6MDlQTSArMDIwMCwgSGVpbnJpY2ggU2NodWNo
YXJkdCB3cm90ZToKPiBJZiB0aGUgRUZJIGdyYXBoaWNzIHBpeGVsIGZvcm1hdCBpcyBQaXhlbEJs
dE9ubHksIHdlIGNhbm5vdCB3cml0ZSBkaXJlY3RseQo+IHRvIHRoZSBmcmFtZSBidWZmZXIuIFdl
IG5lZWQgdGhlIHNoYWRvdyBmcmFtZSBidWZmZXIgd2hpY2ggd2UgY29weSB2aWEKPiB0aGUgQml0
Qmx0IG9wZXJhdGlvbiB0byB0aGUgaGFyZHdhcmUuCj4KPiBJZiB0aGUgcGl4ZWwgZm9ybWF0IGlz
IFBpeGVsQmx0T25seSBhbmQgYWxsb2NhdGlvbiBvZiB0aGUgc2hhZG93IGZyYW1lCj4gYnVmZmVy
IGZhaWxzLCB3ZSBtdXN0IHJhaXNlIGFuIGVycm9yIHRvIHNpZ25hbCB0aGF0IHRoZSBFRkkgR09Q
IHByb3RvY29sIGlzCj4gbm90IHVzYWJsZS4KPgo+IFNpZ25lZC1vZmYtYnk6IEhlaW5yaWNoIFNj
aHVjaGFyZHQgPGhlaW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
