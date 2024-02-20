Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 557A0C48BC3
	for <grub-devel@archiver.kernel.org>; Tue, 20 Feb 2024 16:57:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rcTQO-0005jA-3Z; Tue, 20 Feb 2024 11:56:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rcTQL-0005gX-Tv
 for grub-devel@gnu.org; Tue, 20 Feb 2024 11:56:53 -0500
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1rcTQK-0005dS-6q
 for grub-devel@gnu.org; Tue, 20 Feb 2024 11:56:53 -0500
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 1E44E604B;
 Tue, 20 Feb 2024 11:56:50 -0500 (EST)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 43157302DCA9; Tue, 20 Feb 2024 11:56:49 -0500 (EST)
Date: Tue, 20 Feb 2024 11:56:49 -0500
From: Jon DeVree <nuxi@vault24.org>
To: Nicolas Frayer <nfrayer@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: Grub-devel Digest, Vol 240, Issue 26
Message-ID: <ZdTZ0UFgvPOiP_Ny@feynman.vault24.org>
Mail-Followup-To: Nicolas Frayer <nfrayer@redhat.com>, grub-devel@gnu.org
References: <mailman.55.1708189229.31297.grub-devel@gnu.org>
 <CAFfXDkSfYmnCFRa+SS91WuF0PawFjTp-WggvLnvx6r3doF=w-g@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAFfXDkSfYmnCFRa+SS91WuF0PawFjTp-WggvLnvx6r3doF=w-g@mail.gmail.com>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

T24gVHVlLCBGZWIgMjAsIDIwMjQgYXQgMTc6MzY6MzUgKzAxMDAsIE5pY29sYXMgRnJheWVyIHdy
b3RlOgo+IEkgdGhpbmsgdGhlcmUgYXJlIG1vcmUgdGhhbiA0IG1hZ2ljIG51bWJlcnMgYWxzbyBh
cyBJIGhhZCB0byBwdXQgbXkKPiBjb2RlIGluIHRoZSBkaXJlbnRyeSBsb29wIGZvciBpdCB0byBm
aXggdGhlIGlzc3VlLiBJIHRoaW5rIGl0J3MKPiBiZWNhdXNlIG9mIHRoZSBmYWN0IHRoYXQgaWYg
dGhlIGRpcmVjdG9yeSBsaXN0IGZpdHMgaW4gYW4gaW5vZGUgaXQKPiB3b24ndCBjcmVhdGUgZXh0
ZW50IGhlbmNlIG5vIGV4dGVudCBtYWdpYyBudW1iZXJzLgoKTm8sIHNob3J0IGZvcm0gZGlyZWN0
b3JpZXMgYXJlIGhhbmRsZWQgYnkgYSBkaWZmZXJlbnQgY29kZSBwYXRoLgoKSWYgaGF2aW5nIHRo
ZSBjaGVja3Mgb3V0c2lkZSBvZiB0aGUgZGlyZW50cnkgbG9vcCBkaWRuJ3Qgd29yayBmb3IgeW91
CnRoYXQgc3VnZ2VzdHMgdGhlIHByZW1pc2Ugb2YgYm90aCBvdXIgcGF0Y2hlcyBtaWdodCBub3Qg
YmUgY29ycmVjdC4gRG8KeW91IGtub3cgd2hhdCBtYWdpYyBudW1iZXJzIHlvdSB3ZXJlIHNlZWlu
Zz8KCi0tIApKb24KRG9nZSBXcmFuZ2xlcgpYKDcpOiBBIHByb2dyYW0gZm9yIG1hbmFnaW5nIHRl
cm1pbmFsIHdpbmRvd3MuIFNlZSBhbHNvIHNjcmVlbigxKSBhbmQgdG11eCgxKS4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
