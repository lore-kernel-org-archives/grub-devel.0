Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F12D7C4167B
	for <grub-devel@archiver.kernel.org>; Fri,  1 Dec 2023 17:04:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r96w8-0007TG-Gu; Fri, 01 Dec 2023 12:04:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r96w6-0007T1-0O
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:04:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r96w4-00022F-G9
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:04:17 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58618 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2209179AbjLAREN (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 1 Dec 2023 18:04:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 1 Dec 2023 18:04:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
Subject: Re: [PATCH v8 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Message-ID: <20231201170412.cbhvvn5yqjjjpzuu@tomti.i.net-space.pl>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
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

T24gVGh1LCBOb3YgMzAsIDIwMjMgYXQgMDk6MTc6MTRBTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBDIGllZWUx
Mjc1IG1lbW9yeSBhbGxvY2F0b3IKPiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAo
UG93ZXJQQykgcmVnaW9uc19jbGFpbSBtZW1vcnkgYWxsb2NhdG9yCj4gdGhhdCB0YWtlcyBpbnRv
IGFjY291bnQgbWVtb3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwK
PiBzdWNoIGFzIHRoZSBnYXAgYmV0d2VlbiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1v
cnkgcmVnaW9ucyBiZXlvbmQKPiBhbiBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNl
bnQuIE90aGVyd2lzZSB0aG9zZSB0d28gY291bGQgYmUKPiBsb2FkZWQgaW50byByZXN0cmljdGVk
IG1lbW9yeSByZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+IGNvcnJ1cHRpb24g
b2YgdGhlIGZhZHVtcC4KPgo+IEkgYWRqdXN0ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQg
aW4gbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUgdG8gdXNlCj4gdGhlIG5ldyBtZW1vcnkgYWxsb2Nh
dG9yIG9ubHkgb24gUG93ZXJWTSBhbmQgUG93ZXJLVk0gc2luY2UgdGhpcyBjb2RlIGlzCj4gc2hh
cmVkIHdpdGggb3RoZXIgcGxhdGZvcm1zLCBzdWNoIGFzIG9sZCBQb3dlck1BQ3MgYW5kIGkzODYu
CgpGb3IgdGhlIHBhdGNoZXMgd2hpY2ggZG8gbm90IGhhdmUgbXkgUkIgUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpJIHdpbGwgbWVyZ2UgdGhl
c2UgcGF0Y2hlcyBuZXh0IHdlZWsuCgpUaGFua3MsCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
