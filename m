Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD2A4CAC5B0
	for <grub-devel@archiver.kernel.org>; Sat, 27 Sep 2025 22:32:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v2dRZ-00048A-6U; Sat, 27 Sep 2025 18:31:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v2dR2-00047l-OZ; Sat, 27 Sep 2025 18:30:34 -0400
Received: from sender4-pp-o94.zoho.com ([136.143.188.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1v2dQl-0002EZ-W6; Sat, 27 Sep 2025 18:30:29 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1759012194; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=mrcKAQLxpiQNO8+eoIDzvjlz6Xns2dCthJ98coz3Ng3kMqsCynXHsDIXE97DyoX9JXOH3ZpI3+fx6LSqpfXYkmeUhA5pnby5up9w1ohTjzIbTSzCiI3QJiqbUnPOGxiHaBgQDA10SMdCNrewvqgZ2fH42b/EHf4WHlTrxs2Xbpw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1759012194;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=k/CcF9JEEzU4igUjyJQeuCHyVYk8O+tqhL2Yj6QyXlg=; 
 b=Hczc9GNR87TWrOkk64zD2bV4f+KxrQadKwrKeKQjceqs/oI54StOp5MuIGRkx0L4llFzXFlE9g2IsCjh3Da7S3Zr/Nlxy7lE1lKd9HHHrKcFU28nOVL56PeX5xCQwU3zwwF2W1NnSQjBRI/5yhBsvh0vZmtvPMylULpl9eiC1MI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1759012194; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=k/CcF9JEEzU4igUjyJQeuCHyVYk8O+tqhL2Yj6QyXlg=;
 b=cbhMgvS1b/HIm40TU8AX/YDrGbukoPJHupKtKTn5Iixavm6QmNBb8jNe6wG3NqhT
 0PPVK3qPmfOCdOtSUM8b2jSklrL7HYhgdC/SoA8KJwmYcSiQ8GxfTxe/3sg9o4T9JDO
 678cu9smZ0dtOi96UVJlsSbp4Dm8Ye5/mxqnItTY=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1759012193415275.74692606696374;
 Sat, 27 Sep 2025 15:29:53 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Sat, 27 Sep 2025 15:29:53 -0700 (PDT)
Date: Sun, 28 Sep 2025 02:29:53 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Message-ID: <1998d4c0471.10b3d5d0613483.8988218641525807302@zohomail.com>
In-Reply-To: <CA+04=DanA8CLdcOLduyswY3G1BfGuJAbQtkTdOnotq6AueQwww@mail.gmail.com>
References: <199836120a6.b1d3450915249.7581598761505860708@zohomail.com>
 <CA+04=DanA8CLdcOLduyswY3G1BfGuJAbQtkTdOnotq6AueQwww@mail.gmail.com>
Subject: Re: Bug: "insmod all_video" should be equivalent to "insmod
 efi_gop" on UEFI
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr080112272bea45a33702d45a5bace7610000828a6756896a6b3347bd873bf0477fb028e5ddce72e7aa3a62:zu08011227067abc967404d67a776d17350000968e38a0f95d192ad12f0a27dfe5160c967807d0784a270d9e:rf0801122bc2683bf54264ac44965030c600001599452491321d363a09e25a8d72558ef4912d5ae6042ae95a03403187:ZohoMail
Received-SPF: pass client-ip=136.143.188.94;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o94.zoho.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, bug-grub <bug-grub@gnu.org>,
 debian-kernel <debian-kernel@lists.debian.org>,
 Ben Hutchings <benh@debian.org>, bluca <bluca@debian.org>,
 Cyril Brulebois <kibi@debian.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LS0tLSBPbiBTYXQsIDI3IFNlcCAyMDI1IDE4OjI3OjI5ICswNDAwIEFuZHJldyBIYW1pbHRvbiA8
YWRoYW1pbHRAZ21haWwuY29tPiB3cm90ZSAtLS0KID4gSSB3b25kZXIsIGlzIHRoZXJlIGFueSB2
YWxpZCB1c2UgY2FzZSBmb3IgdGhlIGJvY2hzIGRyaXZlciB0byBiZSBidWlsdCBpbiBlZmkgY29u
ZmlndXJhdGlvbj8gSSBhc3N1bWUgZWZpIG11c3QgcHJvdmlkZSB0aGF0IGdvcCBpbnRlcmZhY2U/
CiA+IAogPiAgVGhhdCBzZWVtcyBsaWtlIGEgcG9zc2libHkgc2ltcGxlIGZpeOKApiB0byByZW1v
dmUgYm9jaHMgZm9yIGVmaSBzbyBpdCBpc27igJl0IGxvYWRlZCBieSBhbGwgdmlkZW8uCgpZZXMs
IEkgdG90YWxseSBhZ3JlZS4KCkkgZG9uJ3Qgd2FudCB0byB3cml0ZSBzdWNoIHBhdGNoIG15c2Vs
ZiwgYmVjYXVzZSBJJ20gbm90IGZhbWlsYXIgd2l0aCBHUlVCIGNvZGViYXNlLgoKQWxzbzogSSBk
aWQgYmlzZWN0IGFuZCBJIGRpc2NvdmVyZWQsIHRoYXQgdGhpcyBidWcgYWxzbyBhZmZlY3RzIExp
bnV4IGtlcm5lbApzdGFydGluZyBmcm9tIEdSVUIgY29tbWl0IGNmYmZhZTFhZWYwNjk0YjQxICgi
ZWZpOiBVc2UgZ2VuZXJpYyBFRkkgbG9hZGVyIGZvciB4ODZfNjQgYW5kIGkzODYiKS4KClJlcHJv
ZHVjdGlvbiBzdGVwcyBhcmUgc2FtZSwgeW91IGp1c3QgbmVlZCB0byBlbnN1cmUgdGhhdCB5b3Vy
IEdSVUIgdmVyc2lvbgpoYXMgY2ZiZmFlMWFlZjA2OTRiNDEgYW5kIHJlcGxhY2UgImNoYWlubG9h
ZGVyIC9ib290L3NoZWxseDY0LmVmaSIgd2l0aAoibGludXggdm1saW51eiIsIHdoZXJlICJ2bWxp
bnV6IiBpcyBzb21lIExpbnV4IGtlcm5lbCB3aXRoIEVGSSBzdHViLgoKWW91IHdpbGwgc2VlIGFy
dGlmYWN0cywgYW5kIExpbnV4IHdpbGwgYmUgdW5zYWJsZSB1bnRpbCBuYXRpdmUgTGludXggYm9j
aHMgZHJpdmVyCndpbGwgYmUgbG9hZGVkLgoKVGhpcyBidWcgaXMgZml4ZWQgYnkgZHJvcHBpbmcg
dmlkZW9fYm9jaHMsIHRvby4KCi0tIApBc2thciBTYWZpbgpodHRwczovL3R5cGVzLnBsL0BzYWZp
bmFza2FyCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
