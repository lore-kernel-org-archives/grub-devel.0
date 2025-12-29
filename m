Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6248EE92734
	for <grub-devel@archiver.kernel.org>; Mon, 29 Dec 2025 15:26:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vaF7n-00056a-Qt; Mon, 29 Dec 2025 10:25:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaF7k-00055H-Sd
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:25:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vaF7j-0005e7-86
 for grub-devel@gnu.org; Mon, 29 Dec 2025 10:25:32 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46636 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2278651AblL2PZZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Dec 2025 16:25:25 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Dec 2025 16:25:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2] grub-mkimage: Fix empty SBAT metadata file issue
Message-ID: <20251229152524.drglyienuy6aumwk@tomti.i.net-space.pl>
References: <20251224122859.27963-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251224122859.27963-1-sudhakar@linux.ibm.com>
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

T24gV2VkLCBEZWMgMjQsIDIwMjUgYXQgMDU6NTg6NTlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoZSBncnViLW1raW1hZ2UgZG9lcyBub3QgY2hlY2sgaWYgdGhlIFNCQVQg
bWV0YWRhdGEgZmlsZSBpcyBjb250YWlucyBhdCBsZWFzdAo+IHRoZSBTQkFUIGhlYWRlciBvciBu
b3Qgd2hlbiBjcmVhdGluZyBjb3JlLmVsZiB3aXRoIHRoZSBTQkFUIG1ldGFkYXRhIGZpbGUuIEl0
Cj4gbGVhZHMgdG8gYWRkaW5nIHRoZSBlbXB0eSBTQkFUIEVMRiBub3RlIGZvciBQb3dlclBDIGFu
ZCB0aGUgLnNiYXQgc2VjdGlvbiBmb3IgRUZJLgo+IEZpeGluZyB0aGlzIGJ5IGNoZWNraW5nIHRo
ZSBTQkFUIG1ldGFkYXRhIGZpbGUgc2l6ZSBhZ2FpbnN0IHRoZSBTQkFUIGhlYWRlciBzaXplCj4g
YmVmb3JlIGFkZGluZyBpdCB0byB0aGUgRUxGIG5vdGUgb3IgLnNiYXQgc2VjdGlvbi4KPgo+IFNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
PiAtLS0KPiAgdXRpbC9ta2ltYWdlLmMgfCAxMiArKysrKysrKysrLS0KPiAgMSBmaWxlIGNoYW5n
ZWQsIDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvdXRp
bC9ta2ltYWdlLmMgYi91dGlsL21raW1hZ2UuYwo+IGluZGV4IGYzNjRhNTcxOC4uYjNhODE1YmU1
IDEwMDY0NAo+IC0tLSBhL3V0aWwvbWtpbWFnZS5jCj4gKysrIGIvdXRpbC9ta2ltYWdlLmMKPiBA
QCAtNTYsNiArNTYsOSBAQAo+Cj4gICNwcmFnbWEgR0NDIGRpYWdub3N0aWMgaWdub3JlZCAiLVdj
YXN0LWFsaWduIgo+Cj4gKyNkZWZpbmUgU0JBVF9IRUFERVIgICAgICAic2JhdCwxLFNCQVQgVmVy
c2lvbixzYmF0LDEsaHR0cHM6Ly9naXRodWIuY29tL3JoYm9vdC9zaGltL2Jsb2IvbWFpbi9TQkFU
Lm1kIgoKWW91IGNvcHkgYW4gZXhhbXBsZSB3aGljaCBpcyBkaWZmZXJlbnQgZnJvbSByZWFsIFNC
QVQuIFBsZWFzZSB0YWtlCmEgbG9vayBhdCByZWFsIGZpbGUgYW5kIHVwZGF0ZSB0aGUgbGluZSBh
Y2NvcmRpbmdseS4KCj4gKyNkZWZpbmUgU0JBVF9IRUFERVJfU0laRSAoc2l6ZW9mKFNCQVRfSEVB
REVSKSkKCk1pc3Npbmcgc3BhY2UgYWZ0ZXIgInNpemVvZiIuCgpPdGhlcndpc2UgcGF0Y2ggTEdU
TS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
