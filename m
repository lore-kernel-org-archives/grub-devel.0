Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E3A4C0218F
	for <grub-devel@archiver.kernel.org>; Sat, 14 Sep 2024 10:49:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1spQK1-0006Wr-5Q; Sat, 14 Sep 2024 06:48:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1spQJy-0006WC-Mf
 for grub-devel@gnu.org; Sat, 14 Sep 2024 06:48:06 -0400
Received: from sender4-pp-o94.zoho.com ([136.143.188.94])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1spQJu-0008Sr-Pp
 for grub-devel@gnu.org; Sat, 14 Sep 2024 06:48:05 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1726310876; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=PPnxeRspKMyyGHMViyoelTNMqh4eObsJ1+kWkJHeVBRF5RdW8jhvml31jGalEm5ADjXf9lpIDOpRzTZ0iPqniBoNwZkDfpNJwfl0JaoZ8jyBUTlRTjX5uVmkMEB9ZIaG1wZKXG42o+aouR3BMSoCtHF5PTmmBCjCQdbghcBihok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1726310876;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=IotnWb9YQDEqI7U8dOowUe+SEfkK9EPbL6F9Fiev18A=; 
 b=CIu8eOeK0vl4hUE3O4+XJYPp/8KxsiE+aJy3FDkUmIqoZAFSclD7hvih6nF/y2UGVbJpYWcTswH8kBs/HkC9nKoHZaA6zl/hT5i22PLJR7bnPHU2PfwHb+Lp2ie/A0Knsi9zMreua5o0lqWcYVurLLAbr9wTPNdQS8kja4C5fzE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1726310876; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=IotnWb9YQDEqI7U8dOowUe+SEfkK9EPbL6F9Fiev18A=;
 b=HPH4Ak3IIUFD39QB8Z/It0ZtR9iY+vM/V/UAefWucbgob9jPzZeQGlPtyr8+li0S
 myxIGeN0dvBwmQMaoVn/vQ+D7Fc85wvNTA0VpemlyxyF6XapxHbcpuze5+ympVk/1dl
 jpWdVzvlCmPzQmt1ye+LC+858gQ/LuLFrDdKOxx0=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1726310875210886.2044988799979;
 Sat, 14 Sep 2024 03:47:55 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Sat, 14 Sep 2024 03:47:55 -0700 (PDT)
Date: Sat, 14 Sep 2024 14:47:55 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Message-ID: <191f025803e.df02b1c283554.3953018943339711108@zohomail.com>
In-Reply-To: <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr08011227b15a01b1f8ffac2cd7e6e94500004128019df9edb2b5cfe750044d63ae9c4866d0cb87e77e8a70:zu08011227a9dc08d509b345212a854e4b0000f1d9f9100914cb6945972828b3067ae83e4ad9ae780eebf7a0:rf0801122c5351b7741262a4d0484e74ed00007c5089393a261d051b1d9671f7abbc85810cb2bb7e5eb2f79d56a5a1c083:ZohoMail
Received-SPF: pass client-ip=136.143.188.94;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o94.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>, adrian15sgd <adrian15sgd@gmail.com>,
 pete <pete@akeo.ie>, scdbackup <scdbackup@gmx.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

IC0tLS0gT24gV2VkLCAxMSBTZXAgMjAyNCAxNDoyMzowNSArMDQwMCAgYWRyaWFuMTVzZ2QgIHdy
b3RlIC0tLSAKID4gTm8sIEkgZGlkIG5vdCBkaXNhYmxlIHRoZSBTZWN1cmVCb290IHN1cHBvcnQg
aW4gU3VwZXIgR3J1YjIgRGlzayBiZWNhdXNlIAogPiBvZiB0aGlzICJlZmkiIHRvICJFRkkiIHN1
cHBvc2VkIHByb2JsZW0gdGhhdCB5b3UgZGVzY3JpYmUuCgpJJ20gbm90IHRhbGtpbmcgYWJvdXQg
c2VjdXJlIGJvb3Qgc3VwcG9ydCBpbiBzdXBlciBncnViIGRpc2suIEknbSB0YWxraW5nIGFib3V0
IHNlY3VyZSBib290IHN1cHBvcnQgb24gQ0QgKGFzIG9wcG9zZWQgdG8gVVNCIHN0aWNrKSBpbiBz
dXBlciBncnViIGRpc2suCgpDdXJyZW50bHkgaXQgc2VlbXMgZnJvbSByZWxlYXNlIHBhZ2UgKCBo
dHRwczovL3d3dy5zdXBlcmdydWJkaXNrLm9yZy8yMDI0LzA3LzMwL3N1cGVyLWdydWIyLWRpc2st
Mi0wNnM0LXJlbGVhc2VkLyApLCB0aGF0IHNlY3VyZSBib290IGRvd25sb2FkcyBjb21lIGFzIFVT
QiBzdGljayBpbWFnZXMgb25seSwgbm90IGFzIENELiBOb3RlOiBJIGRvbid0IEFTSyBmb3IgYWRk
aW5nIHN1cHBvcnQgZm9yIENEcywgSSdtIG5vdCBzdXBlciBncnViIGRpc2sgdXNlciwgaS4gZS4g
dGhpcyBpcyBub3QgZmVhdHVyZSByZXF1ZXN0LiBJJ20ganVzdCBwb2ludGluZyB0aGF0IENEcyBh
cmUgbm90IHN1cHBvcnRlZCwgYW5kIEkgc3RpbGwgc3VzcGVjdCB0aGF0IHRoYXQgIkVGSSB2cyBl
ZmkiIHByb2JsZW0gaXMgdGhlIHJlYXNvbi4KCkFueXdheSwgSSBrbm93IGhvdyB0byBjcmVhdGUg
Ym9vdGFibGUgR1JVQiBDRHMgd2l0aCBzZWN1cmUgYm9vdCBzdXBwb3J0LCBzbyBhc2sgbWUgaWYg
eW91IGhhdmUgYW55IHF1ZXN0aW9ucy4KCllvdSBjYW4gdXNlIHNjcmlwdCBpbiBteSBmaXJzdCBs
ZXR0ZXIgKCBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjQwOTA2MTMyOTE0
LjI3ODQyLTEtc2FmaW5hc2thckB6b2hvbWFpbC5jb20vICkgYXMgc3RhcnRpbmcgcG9pbnQuCgot
LQpBc2thciBTYWZpbgpodHRwczovL3R5cGVzLnBsL0BzYWZpbmFza2FyCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
