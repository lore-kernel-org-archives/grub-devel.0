Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE71BC4828F
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 20:06:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYAey-0004Xe-7y; Thu, 08 Feb 2024 15:06:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rYAeu-0004XG-Ix
 for grub-devel@gnu.org; Thu, 08 Feb 2024 15:06:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rYAep-000267-PJ
 for grub-devel@gnu.org; Thu, 08 Feb 2024 15:06:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47968 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1817660AbkBHUGA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 8 Feb 2024 21:06:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 8 Feb 2024 21:05:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
Message-ID: <20240208200555.cjzwq2fgg4xkkaws@tomti.i.net-space.pl>
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
 <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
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

T24gVGh1LCBGZWIgMDgsIDIwMjQgYXQgMDI6NTI6MzdQTSAtMDUwMCwgUGF0cmljayBQbGVuZWZp
c2NoIHdyb3RlOgo+IEhtbSwgd2hhdCB3b3VsZCB0aGUgbG9naWNhbCBwYXJ0cyBiZT8gVGhlIHNv
bHV0aW9uIGZvciBib3RoIGNhY2hldm9sIGFuZAo+IGludGVncml0eSBpcyB0aGUgc2FtZS4KCkl0
IHNlZW1zIHRvIG1lIGF0IGxlYXN0IGNvZGUgcmVmYWN0b3Jpbmcgd2hpY2ggeW91IGFyZSBkb2lu
ZyBjb3VsZCBiZQp0YWtlbiBvdXQgdG8gYSBzZXBhcmF0ZSBwYXRjaC4gTWF5YmUgc29tZXRoaW5n
IGVsc2UuLi4gQW55d2F5LCBpbiBnZW5lcmFsCnNtYWxsZXIgcGF0Y2hlcyBlYXNlIHJldmlld2lu
Zy4uLgoKPiBJIGRvIGtub3cgYW5vdGhlciBwYXJ0IG5lZWRzIHRvIGJlIGFkZGVkIGFzIEkgc3Rp
bGwgbmVlZCB0byBpbnZlc3RpZ2F0ZSBzb21lCj4gd2FybmluZ3MsIGJ1dCBJJ2xsIGxpa2VseSBu
ZWVkIHRvIGRvIHRoYXQgdGhpcyB3ZWVrZW5kIHdoZW4gSSBoYXZlIHNvbWUgbW9yZQo+IHRpbWUu
CgpDb29sISBUaGFua3MhCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
