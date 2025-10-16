Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D8AACCD19E
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 18:47:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Szz-0003W9-Ly; Thu, 16 Oct 2025 14:46:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9Szq-0003Mh-Eh
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:46:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v9Szi-0002dT-5Q
 for grub-devel@gnu.org; Thu, 16 Oct 2025 14:46:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48670 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2223213AblJPSqW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Oct 2025 20:46:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Oct 2025 20:46:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Grimoire April <aprilgrimoire@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: Feature request: Option to only password-protect grub shell and
 editing.
Message-ID: <20251016184621.peasjord7kvw4fpt@tomti.i.net-space.pl>
References: <CAAhaqxoxRae=JPi7GwnfbwMPxSLP7AyCJSrn=sBDuVHE+yu0Cg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAhaqxoxRae=JPi7GwnfbwMPxSLP7AyCJSrn=sBDuVHE+yu0Cg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGV5LAoKT24gTW9uLCBPY3QgMDYsIDIwMjUgYXQgMDM6NTU6NTZBTSArMDgwMCwgR3JpbW9pcmUg
QXByaWwgd3JvdGU6Cj4gSGkhCj4KPiBJIHVzZSBncnViIHdpdGggc2VjdXJlLWJvb3QgZW5hYmxl
ZCwgYW5kIGdydWIgZW5mb3JjZXMgc2lnbmF0dXJlCj4gY2hlY2tzIGZvciBmaWxlcyBpdCBsb2Fk
cy4gSSBhY3R1YWxseSB3ZW50IHRocm91Z2ggYSBub3Qtc28tc2hvcnQKPiB0cmlhbC1hbmQtZXJy
b3IgcHJvY2VzcyBzaWduaW5nIGFsbCB0aGUgZmlsZXMgY29ycmVjdGx5LiBIb3dldmVyLCBpZiBJ
Cj4gZG9uJ3QgZW5hYmxlIHVzZXIgYXV0aGVudGljYXRpb24gZm9yIGdydWIsIHNvbWUgbWFsaWNp
b3VzIHVzZXIgY2FuCj4gc2ltcGx5IHByZXNzICdlJyBhbmQgYWRkICdzZXQgY2hlY2tfc2lnbmF0
dXJlcz1ubycuCj4gU28gSSB3ZW50IG9uIHRvIHNldHVwIGF1dGhlbnRpY2F0aW9uIG9mIGEgZ3J1
YiB1c2VyLiBIb3dldmVyLCB3aXRoCj4gdXNlcnMgcHJlc2VudCwgYW55IGFjdGlvbiBuZWVkcyBh
dXRoZW50aWNhdGlvbiwgZXZlbiBqdXN0IGJvb3Rpbmcgd2l0aAo+IGFuIGV4aXN0aW5nIGVudHJ5
LiBJIGJlbGlldmUgaXQgbWFrZXMgc2Vuc2UgdG8gaGF2ZSBhbiBvcHRpb24gdGhhdAo+IHNldHMg
ZXZlcnkgZW50cnkgdG8gdW5yZXN0cmljdGVkLCBzbyBzZWN1cmUtYm9vdCB1c2VycyB3b24ndCBu
ZWVkIHRvCj4gaGFjayBpbnRvIHNjcmlwdHMgc2hpcHBlZCBieSBkaXN0cmlidXRpb25zLgoKVGhl
IGNvbW1pdCBiYjY1ZDgxZmUgKGNsaV9sb2NrOiBBZGQgYnVpbGQgb3B0aW9uIHRvIGJsb2NrIGNv
bW1hbmQgbGluZQppbnRlcmZhY2UpIGlzIHByb2JhYmx5IHlvdXIgZnJpZW5kLi4uCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
