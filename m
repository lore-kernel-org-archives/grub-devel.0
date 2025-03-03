Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75F57C282C5
	for <grub-devel@archiver.kernel.org>; Mon,  3 Mar 2025 08:17:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tp0zg-0001lv-GU; Mon, 03 Mar 2025 03:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0zY-0001kc-DA
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:17:36 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tp0zW-00071g-93
 for grub-devel@gnu.org; Mon, 03 Mar 2025 03:17:35 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-471f16f4b73so40361191cf.1
 for <grub-devel@gnu.org>; Mon, 03 Mar 2025 00:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740989852;
 x=1741594652; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=9c73hje5pGoNC8dcRIUDIWXK5jMezovkG6T43NvnyfM=;
 b=I4nFC+zK+aLY7l4kScRvekUIOT3J4Qo6tM6qm9K9IU87MW4+YUmGno4ZEArOUyj39n
 2rVn3We2SKXRP9CzCMQKOHy/BJqG1JViqqq3l47xjCQPKZ/Qj63Inv7v3ac84JAk+hNY
 9MYnSVZy9Ew0YOrGU+MmrA911OrmUP8L9fQ2vt7yf9KsbIqGzK62XDmXtfQplpMqKjLj
 f92TZRnptBsmZB3sI1F1UgadGbLl40ERuckFlbzk/FikpkVIHHNkv6Vf6VD+bwTeijFY
 lg68AsCMOWXefsLwenHOT5rOkkFKVEFfW1E3D/ctaEEp+nDiJpYtkA0PQ4rkNbBYVVqV
 sjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740989852; x=1741594652;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9c73hje5pGoNC8dcRIUDIWXK5jMezovkG6T43NvnyfM=;
 b=YpejOoWVdLr9aKUF05dOPpDnI0XPYWkcKmbqMNAsjlZdjVGuueuVTRo6qpNr1S8Yna
 JziTDkCzN2oyU6vCa9sBIGdsplGumShkdOZbP/34XVMy+yp+1KrGwreUl2t3bUPzkG47
 RkkuFzlHqg9Z9FwO9/ea40BcNHOtWxrI0RRGV/fWxN5kaO4kwz8wzD3dLngHLTaM3Txx
 VZK6S+T2A5BEFJyeWdIEVpMOAgpV6xak7/zt6oQcJap09DdXkR3Cvr84mgPSjoM/eoQP
 89WK6wgqatYBps2n4vRVMw00TqC/MdFJcp1r1Wb3cheSNobEVjvEglLgjzSb4bKFfOTe
 +BFQ==
X-Gm-Message-State: AOJu0Ywvx437JbATRrnKFHeyo0kBcwPl0cYINK76bTPNJ8uQ/5wLFeeR
 7IFvw3PrJgHVkxWaDhNNI0s7Z0a/TqD7loxO6tWUaEt39uU+WYbhIJlL6OTMJg==
X-Gm-Gg: ASbGncsL4ketYXeaw8sGQMxzKVriSHpn8LU8JNNWwpfF+fc+w8qEGVIGmAIjr/xpz+s
 coG6KmJVlh12N9uxWauamNOaFcG5MEc2kgIchZpTJErcAM9Y/mef3PyW820z7xA75jM9eeK1Th1
 D6gYzfjAq4FS3es4z6QmmVqGvfT0/26wMRjiRc1EXwkr5nN/eXbclQZu+wqGTg/+zRo5AIs2aVa
 1uEnC1UImTrd7sBQ+ZSznxKkMTdj7KtJq3lRFr7bwD4VRk4c8OG50vW1r5LXEAV/9DJnZOdZscw
 ieaympcHfgpOc3N9Y7vyXyd66ZgyZl4e0WbJDr6yYGdpqvmbHrkukrSWHrwt3IN2
X-Google-Smtp-Source: AGHT+IEZLgix54JMr9DtrhRB1FaOpkAAQ82cRqiSVCqI7xwx+Jl+yvjYqfUpnyK2NkXdUgA99pCGZg==
X-Received: by 2002:ac8:5fcd:0:b0:474:f35a:b305 with SMTP id
 d75a77b69052e-474f35ab4abmr9084161cf.36.1740989852017; 
 Mon, 03 Mar 2025 00:17:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-474d85fc510sm17552881cf.6.2025.03.03.00.17.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Mar 2025 00:17:31 -0800 (PST)
Date: Mon, 3 Mar 2025 02:17:25 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
Message-ID: <20250303021725.5d476848@crass-HP-ZBook-15-G2>
In-Reply-To: <6763325137028795388@scdbackup.webframe.org>
References: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
 <6763325137028795388@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gU3VuLCAwMiBNYXIgMjAyNSAwOTo0MToyOCArMDEwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IEdsZW5uIFdhc2hidXJuIHdyb3RlOgo+
ID4gU2VlbXMgbGlrZSBydW5uaW5nIHRoZW0gdGhlIHRlc3RzIGJlZm9yZQo+ID4gY29tbWl0dGlu
ZyBsYXJnZSBwYXRjaCBzZXJpZXMsIGxpa2UgdGhpcyBzZWN1cml0eSB1cGRhdGUsIG1pZ2h0IGJl
IGEKPiA+IGdvb2QgaWRlYS4KPiAKPiBJIHRoaW5rIHRoYXQgYW55IGNoYW5nZSBvZiB0aGUgZmls
ZXN5c3RlbSBjb2RlIHNob3VsZCBiZSB0ZXN0ZWQgYXMKPiBtdWNoIGFzIHBvc3NpYmxlLgo+IEJ1
dCBpdCBpcyBxdWl0ZSBzb21lIGh1cmRsZSB0aGF0IHNvbWUgb2YgdGhlIHRlc3RzIG5lZWQgdG8g
YmUgcnVuIGFzCj4gc3VwZXJ1c2VyLiBMZWFraW5nIHRlbXBvcmFyeSBmaWxlcyBmdXJ0aGVyIHJl
ZHVjZXMgdGhlIGFwcGVhbC4KClllcywgbm90IGlkZWFsLiBJIGhhdmUgc3BlbnQgYW4gZW1iYXJy
YXNzaW5nIGFtb3VudCBvZiB0aW1lIGRldmVsb3BpbmcKc2NyaXB0cyB0aGF0IGRvIGF3YXkgd2l0
aCB3aXRoIHJvb3QgcmVxdWlyZW1lbnQsIGFuZCBpdCB3b3Jrcy4gVGhlIHdheQp0aGV5IGFyZSBh
YmxlIHRvIHJ1biB0aGUgcm9vdCByZXF1aXJlZCB0ZXN0cyBhcyBhbiB1bnByaXZpbGVnZWQgdXNl
ciBpcwpieSBjb21waWxpbmcgYSB1c2VyIG1vZGUgbGludXgga2VybmVsIGFuZCBydW5uaW5nIHRo
ZSB0ZXN0cyBpbiB0aGUgVU1MCnByb2Nlc3MuIFdvdWxkIHlvdSBiZSBpbnRlcmVzdGVkIGluIHRy
eWluZyBvdXQgdGhlc2Ugc2NyaXB0cz8KClRoZSBsZWFraW5nIG9mIHRlbXBvcmFyeSBmaWxlcyBp
cyBhbHNvIGFubm95aW5nLCBidXQgcXVpdGUgZWFzeSB0bwpyZW1lZHkuIE9uZSBuZWVkIG9ubHkg
c2V0IHRoZSBUTVBESVIgdG8gYSBkaXJlY3RvcnkgYW5kIGRlbGV0ZSB0aGUKZGlyZWN0b3J5IHdo
ZW4gZG9uZS4gCgo+IAo+IEkgd29uZGVyIHdoYXQgaGFwcGVuZWQgdG8gdGhlIGZpeGVzIGZvciB0
aGUgZmlsZSBsZWFrcyBvZgo+IGdydWJfY21kX2NyeXB0b21vdW50IHdoaWNoIHdlIGRpc2N1c3Nl
ZCBpbgo+ICAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIw
MjQtMDkvbXNnMDAyMjIuaHRtbAo+IGFuZCBmb2xsb3ctdXBzLiBUaGUgZGlzY3Vzc2lvbiB3ZW50
IG9uIHVudGlsCj4gICBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAyNC0xMC9tc2cwMDA1NC5odG1sCj4gSSBmYWlsIHRvIHNlZSAiZ3J1Yl9jbWRfY3J5cHRv
bW91bnQiIGluIGdpdCBsb2cgc2luY2Ugb2N0b2JlciAyMDI0Cj4gb3IgYSBjb21taXQgYnkgR2xl
bm4gV2FzaGJ1cm4gd2hpY2ggd291bGQgYWRkcmVzcyB0aGlzIGlzc3VlLgo+IAo+IFdhcyB0aGVy
ZSBhIHByb2JsZW0gZm91bmQgb2Ygd2hpY2ggaSBhbSBub3QgYXdhcmUgPwoKVGhhbmsgeW91IGZv
ciB0aGUgcmVtaW5kZXIuIEkgc3VzcGVjdCB3aGF0IGhhcHBlbmVkIGlzIHRoYXQgRGFuaWVsIHJl
YWQKdGhlIHRocmVhZCBhbmQgZXhwZWN0ZWQgYSB2MiBiYXNlZCBvbiBzb21lIGNoYW5nZXMgZGlz
Y3Vzc2VkIGJ1dCBub3QKcmVmbGVjdGVkIGluIHRoZSBzZXJpZXMsIGFuZCBzbyBjaG9zZSBub3Qg
dG8gcmV2aWV3IHRoZSBwYXRjaCBzZXJpZXMuIEkKbWVhbnQgdG8gc2VuZCBhIHYyLCBidXQgaGFk
bid0IGdvdHRlbiBhcm91bmQgdG8gaXQuIEl0IGlzIG5vdyBzZW50IGFuZApub3cgdGhhdCB0aGUg
c2VjdXJpdHkgcGF0Y2hlcyBhcmUgb3V0LCBob3BlZnVsbHkgRGFuaWVsIHdpbGwgYmUgYWJsZSB0
bwpnZXQgdG8gdGhlbSBzb29uLgoKR2xlbm4KCj4gCj4gCj4gSGF2ZSBhIG5pY2UgZGF5IDopCj4g
Cj4gVGhvbWFzCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
