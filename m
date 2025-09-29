Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16177CAC5B5
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 11:41:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3CFX-0007IY-Dz; Mon, 29 Sep 2025 07:40:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3CFT-0007IM-Ip
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:40:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3CFH-00053X-SU
 for grub-devel@gnu.org; Mon, 29 Sep 2025 07:40:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998043AblI2Lkf (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Sep 2025 13:40:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Sep 2025 13:40:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Subject: Re: [PATCH v12 22/22] docs/grub: Document appended signature
Message-ID: <20250929114034.gcesvclnybgxh65q@tomti.i.net-space.pl>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
 <20250922092814.39630-23-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250922092814.39630-23-sudhakar@linux.ibm.com>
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

T24gTW9uLCBTZXAgMjIsIDIwMjUgYXQgMDI6NTg6MDNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoaXMgZXhwbGFpbnMgaG93IGFwcGVuZGVkIHNpZ25hdHVyZXMgY2FuIGJl
IHVzZWQgdG8gZm9ybSBwYXJ0IG9mCj4gYSBzZWN1cmUgYm9vdCBjaGFpbiwgYW5kIGRvY3VtZW50
cyB0aGUgY29tbWFuZHMgYW5kIHZhcmlhYmxlcwo+IGludHJvZHVjZWQuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRo
YWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1
Yi50ZXhpIHwgMzI3ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDMyNyBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0
IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQo+IGluZGV4IDc0Nzc3YzA0MC4uNzg1
Y2ZiOTcwIDEwMDY0NAo+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRl
eGkKClsuLi5dCgo+ICtOb3RlIHRoYXQgd2hlbiB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgQGNv
ZGV7Y2hlY2tfYXBwZW5kZWRfc2lnbmF0dXJlc30gaXMgc2V0IHRvIEBjb2Rle2VuZm9yY2V9LAoK
cy9lbmZvcmNlL3llcy8gaGVyZSBhbmQgdGhlcmUgYW5kIGluIHRoZSBjb2RlLi4uCgo+ICt0aGUg
QGNvbW1hbmR7YXBwZW5kX2FkZF9kYl9jZXJ0fSBhbmQgQGNvbW1hbmR7YXBwZW5kX2FkZF9kYnhf
Y2VydH0gY29tbWFuZHMgb25seSBhY2NlcHQKPiArdGhlIGZpbGUgQHNhbXB7QHZhcntYNTA5X2Nl
cnRpZmljYXRlfX0gdGhhdCBpcyBzaWduZWQgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPiAr
KEBweHJlZntTaWduaW5nIGNlcnRpZmljYXRlIGFuZCBoYXNoIGZpbGV9KSwgYW5kIHRoZSBAY29t
bWFuZHthcHBlbmRfYWRkX2RiX2hhc2h9IGFuZAo+ICtAY29tbWFuZHthcHBlbmRfYWRkX2RieF9o
YXNofSBjb21tYW5kcyBvbmx5IGFjY2VwdCB0aGUgZmlsZSBAc2FtcHtAdmFye2hhc2hfZmlsZX19
IHRoYXQgaXMKPiArc2lnbmVkIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlIChAcHhyZWZ7U2ln
bmluZyBjZXJ0aWZpY2F0ZSBhbmQgaGFzaCBmaWxlfSkuCj4gK1RoZSBzaWduYXR1cmUgaXMgdmVy
aWZpZWQgYnkgYXBwZW5kZWRzaWcgbW9kdWxlLgo+ICtXaGVuIHRoZSBlbnZpcm9ubWVudCB2YXJp
YWJsZSBAY29kZXtjaGVja19hcHBlbmRlZF9zaWduYXR1cmVzfSBpcyBzZXQgdG8gQGNvZGV7bm99
LAo+ICt0aGVzZSBjb21tYW5kcyBhY2NlcHQgZmlsZXMgd2l0aG91dCBhbiBhcHBlbmRlZCBzaWdu
YXR1cmUuCj4gKwo+ICtBbHNvLCBub3RlIHRoYXQgQHNhbXB7QHZhcntYNTA5X2NlcnRpZmljYXRl
fX0gc2hvdWxkIGJlIGluIERFUi1mb3JtYXQgYW5kIEBzYW1we0B2YXJ7aGFzaF9maWxlfX0KPiAr
c2hvdWxkIGJlIGluIGJpbmFyeSBmb3JtYXQuIENlcnRpZmljYXRlcy9oYXNoZXMgb2YgY2VydGlm
aWNhdGVzL2JpbmFyaWVzIGFkZGVkIHRocm91Z2gKPiArQGNvbW1hbmR7YXBwZW5kX2FkZF9kYl9j
ZXJ0fSwgQGNvbW1hbmR7YXBwZW5kX2FkZF9kYnhfY2VydH0sIEBjb21tYW5ke2FwcGVuZF9hZGRf
ZGJfaGFzaH0sCj4gK2FuZCBAY29tbWFuZHthcHBlbmRfYWRkX2RieF9oYXNofSB3aWxsIG5vdCBi
ZSBwZXJzaXN0ZWQgYWNyb3NzIGJvb3RzLgo+ICsKPiArT25seSBzdXBwb3J0ZWQgc2lnbmF0dXJl
cyBnZW5lcmF0ZWQgdXNpbmcgdGhlIFNIQS0yNTYgb3IgU0hBLTUxMiBoYXNoIGFsZ29yaXRobXMs
Cj4gK1JTQSBzaWduYXR1cmVzIGdlbmVyYXRlZCB1c2luZyAyMDQ4LCAzMDc2LCBvciA0MDk2IGJp
dCBrZXlzLAo+ICthbmQgYmluYXJ5L2NlcnRpZmljYXRlIGhhc2ggZ2VuZXJhdGVkIHVzaW5nIFNI
QS0yNTYsIFNIQS0zODQsIG9yIFNIQS01MTIgYWxnb3JpdGhtcy4KClRoaXMgc2VudGVuY2UgZG9l
cyBub3QgcGFyc2UuIFBsZWFzZSByZXBocmFzZSBpdC4uLgoKT3RoZXJ3aXNlIHBhdGNoIExHVE0u
IFNvLCB5b3UgY2FuIGFkZCBteSBSQiBpZiB5b3UgZml4IHRoZXNlIG1pbm9yIGlzc3Vlcy4uLgoK
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
