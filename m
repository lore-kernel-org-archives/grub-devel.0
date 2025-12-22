Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 973FEE674B5
	for <grub-devel@archiver.kernel.org>; Mon, 22 Dec 2025 15:24:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXhlv-0003ip-A5; Mon, 22 Dec 2025 10:24:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXhlt-0003iW-K6
 for grub-devel@gnu.org; Mon, 22 Dec 2025 10:24:29 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXhlr-0001Sk-Oy
 for grub-devel@gnu.org; Mon, 22 Dec 2025 10:24:29 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-b713c7096f9so666874566b.3
 for <grub-devel@gnu.org>; Mon, 22 Dec 2025 07:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1766417064; x=1767021864; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s8SuNp/IKBbVKxAiokKe71njRC+7FW8Kfs669bUk/j4=;
 b=iyTcIfa9uyh5wR6Vi1izGXnNcor9+j0r2+baHF3WwV+fsZVsua7adNFIMkKPP35VV3
 pLVyXZpoYzPWIlWHbzMvZ22cNc6OBQ6FfIuWTnGTe96Xb9NaRGvpZ62k98SuSEMwbuaB
 Jtos4QcejENQxZYh4qCn517Cpo5roFWmBYTqDnyva6A4caRo9LVm6aiIQ4qVhshpTEOO
 TszrY8EcWP4kNQGWU6NGcWsyFb97tzBfXy3JR3yFtZRdOuz6tHJX4kG1albgUQnuHfun
 N59zIbpsCfxJ1YNzx5MUkOjelK3xJGsMyNAM6FZdlkWz5xip/UzOGHQIf3Oy7+7RSFkw
 EM7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766417064; x=1767021864;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=s8SuNp/IKBbVKxAiokKe71njRC+7FW8Kfs669bUk/j4=;
 b=lOCyC8D1SQdOPaMf7RYi4FA9NtJUx4zAJyeRWTxyA3kYWFxCJ0ZmQJumHcAI9HCg3I
 uzbWiuZ7wsDvrWIgsGE4xdP+NrBU+UjzP58WNv1TtJDVHWrqxkZ7/c/KEu5CGyHiPCh4
 fZZazNZeuvFmIlFm8pGckYBg92f6Qi5rPDRi3+TPdCUxuqns8O7kDO34pbIYWLqp/G/O
 hMNvrqHgsYK6h2FjlJyYOK/ygw+oQG9Z9TOO7pQVaNVswTIXJZhxF4H9JxK4SwbEeUk6
 +Emc4VBMfZR5+kdzIo+OU2Ehvfsvpgeaqdi/CkPJG6oWn59w6eG5xPajDTkDL9neLYlY
 1Geg==
X-Gm-Message-State: AOJu0YxVNrb9Izr1p9KCAqiqj4MxN72IaqasTu8wyRd9hV6hKT1eq7Va
 Fi3NBZ+qGSXmPXvuwJz5OAxVzBJ98o+tiX4N092+BRt60H6xrOTcvXUfLr0xnlvJFm/gydVzrut
 coVwSg6bsiaAKmcPHneODt9qwCNboKu5vhA==
X-Gm-Gg: AY/fxX4T4BlqILDA2xiaTXUp2VVWmknyc4gA8wkzx2ACsjlaL6hxe6nxq38XGanos1y
 Cb/G/XIyEpJ+U7g+fcHOZGeDl0aQqA/WblzJ89qiUWRcZjUUgbvx6fRqZdAGy7lyv0/xfi13uYC
 LpvGyc8dGN+sKsm4qT2jZJyuAWczIDdCjwOw1mS1GPvkQPKBAHt9jqgUxiEltoBIPl4FyKgewLm
 JVTmGHFR7wNNyVn9iQmdHfk0wnvdnusuzASTLaai7NG2OyYVYUxmX2aEGjTvvJldPvJYgw20Q==
X-Google-Smtp-Source: AGHT+IE6b/aFtElAfhfzu737mE5mgPL9QUIwrlQpgokD5sIkqoQxmS7sPnnxXw4sz2yaRe/+voTFdIqGmqnG91mhE+4=
X-Received: by 2002:a17:907:94c6:b0:b73:853d:540e with SMTP id
 a640c23a62f3a-b8037155d90mr1200428966b.30.1766417064318; Mon, 22 Dec 2025
 07:24:24 -0800 (PST)
MIME-Version: 1.0
References: <20251221154335.145378-1-adhamilt@gmail.com>
 <20251221154335.145378-2-adhamilt@gmail.com>
 <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
In-Reply-To: <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 22 Dec 2025 09:24:12 -0600
X-Gm-Features: AQt7F2rkM7B_hl7T1aR2yX-HlKLjPyggoL26lb0-b-NiILM2pHys6cFKTDeW0C4
Message-ID: <CA+04=DaE6zpq1Pauw-DDpD4+GytdvF-yZPSptsGrpT2QAT1wqg@mail.gmail.com>
Subject: Re: [PATCH 1/1] INSTALL: Add new requirement for configure
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T2ggd29uZGVyZnVsLCB0aGFuayB5b3UhCgotIEFuZHJldwoKT24gTW9uLCBEZWMgMjIsIDIwMjUg
YXQgMzoyMOKAr0FNIERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+IHdyb3Rl
Ogo+Cj4gT24gU3VuLCBEZWMgMjEsIDIwMjUgYXQgMDk6NDM6MzVBTSAtMDYwMCwgQW5kcmV3IEhh
bWlsdG9uIHdyb3RlOgo+ID4gU2luY2UgY29tbWl0IDFhNTQxN2YzOSwgY29uZmlndXJlLmFjIHVz
ZXMgYSBtYWNybyBjYWxsZWQKPiA+IEFYX0NIRUNLX0xJTktfRkxBRyB3aGljaCBpcyBkZWZpbmVk
IGluIGEgbWFjcm8gcHJvdmlkZWQgYnkKPiA+IHRoZSBHTlUgQXV0b2NvbmYgQXJjaGl2ZSBwYWNr
YWdlIChhdXRvY29uZi1hcmNoaXZlKS4KPiA+Cj4gPiBBZGQgdGhlIG5ldyBkZXBlbmRlbmN5IHRv
IHRoZSBJTlNUQUxMIGluc3RydWN0aW9ucyB0byBhdm9pZAo+ID4gZXJyb3JzIHdoZW4gcnVubmlu
ZyBjb25maWd1cmUuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhh
bWlsdEBnbWFpbC5jb20+Cj4gPiAtLS0KPiA+ICBJTlNUQUxMIHwgMSArCj4gPiAgMSBmaWxlIGNo
YW5nZWQsIDEgaW5zZXJ0aW9uKCspCj4gPgo+ID4gZGlmZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNU
QUxMCj4gPiBpbmRleCA3ZTUzOTdmNTguLmJjZmE5NTEzZiAxMDA2NDQKPiA+IC0tLSBhL0lOU1RB
TEwKPiA+ICsrKyBiL0lOU1RBTEwKPiA+IEBAIC01Niw2ICs1Niw3IEBAIG5lZWQgdGhlIGZvbGxv
d2luZy4KPiA+ICAqIFB5dGhvbiAzIChOT1RFOiBweXRob24gMi42IHNob3VsZCBzdGlsbCB3b3Jr
LCBidXQgaXQncyBub3QgdGVzdGVkKQo+ID4gICogQXV0b2NvbmYgMi42NCBvciBsYXRlcgo+ID4g
ICogQXV0b21ha2UgMS4xNCBvciBsYXRlcgo+ID4gKyogQXV0b2NvbmYgQXJjaGl2ZSBtYWNyb3Mg
KGF1dG9jb25mLWFyY2hpdmUpCj4KPiBTaW1pbGFyIHBhdGNoIGZyb20gR2xlZW4gaXMgaW4gbm93
LiBUaG91Z2ggdGhhbmsgeW91IGZvciB0YWtpbmcgYSBzdGFiIGF0Cj4gdGhlIGlzc3VlLgo+Cj4g
RGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
