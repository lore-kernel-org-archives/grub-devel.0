Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA916C35FFA
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 00:33:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tv3qB-0001g7-Fb; Wed, 19 Mar 2025 20:32:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tv3q9-0001fN-D3
 for grub-devel@gnu.org; Wed, 19 Mar 2025 20:32:53 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tv3q7-0007wS-Pe
 for grub-devel@gnu.org; Wed, 19 Mar 2025 20:32:53 -0400
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-ac2ed007aacso62236066b.0
 for <grub-devel@gnu.org>; Wed, 19 Mar 2025 17:32:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742430769; x=1743035569; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2Zv7vvhUtYdmQ4UgH1LHnns4KiiimSsiSvMauzL8Nww=;
 b=l6tjBBBYFNxMgp3IHiy1Bhvdes0YkmZLdMLbbhZ+3iuYB+Y6sB0wXT8IA+YCUmNPs+
 tJgIAUMfjV+w8jmEVa0CvSPJ38V+GrcyrqEzS39QnUz71pNFdTPQaQeiyMmEC8YS4sWA
 o81dyA7681kxvp5JCLwro1yr3rLHFVEFwU+3V+/jr/p/eSrQ0BNBUoBPyq9U46BM63Aq
 ZdhDmRoBPI2siV6rTYsVHboGnGFyqZc21YI1IWZ2uVpDqOQi3vNvwtUOyPXw0zQ84XD4
 6/RyaZHBB8Co50JUrCAgFg/tTUwbwYR85OCWDJXpRL4HWsp2l5USZIEGdvlCKvPbkQhN
 fDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742430769; x=1743035569;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2Zv7vvhUtYdmQ4UgH1LHnns4KiiimSsiSvMauzL8Nww=;
 b=LM7VAhTkstHWdkN6QlbUM/bdMfraZsH7NFoKUYKNAH7PlBQiRbvmKrac7/fakibfdX
 oUP6UNpGSht3ajEWJ4abZrUDtI5HMh7OcWHsH/10qrjzrZ7Wi0mdQJKoTW/pGquut7eF
 zdqAIO7YvOxtRtdBoE6o4ZPJNdGDTRsfeeeEA8IsAuxpk9AzCz0b/Ly0aMgq7ezWPzBD
 9YeAr9zpmsgWEff4nE0knYmUwPIGbrLiexyhVkDePV7DzA9HFUSpRgmsgD+VZW3GwcQL
 uAEftrInwqAFSIsis7/Cx/JsfmYo2lBp5DvYjgEvKJqxFkdLF2Zi7nePDMMy55U44hUX
 FOLg==
X-Gm-Message-State: AOJu0Yz1YRapu/KIzfdX4JM7YhN20oy3go+6cpeZvjaXgKQmvuIiq1xz
 AM7iXiRE+Ohr/g4cyiP96k7Y0VxaeraUe/j/IszphvNrkBnKyHLIO07Fk1ss5sv81cR9J4oK9HS
 LwekoaW1PofB0BQ5fbjLkVhqfQGvE9a0F99s=
X-Gm-Gg: ASbGncuz1ci1DkOufNMr4/skJ4t1OIWMhYlfRWTuVv2weaOmfj0d5IQBIpBEB+XLxt0
 yLWRqRAyNBEDZi4zObBNKOnR7BDf1ZLyHXS3SEhYkFFQIl1L8OCEj4ID+13bPyo3WD0qFr9H+CT
 qpTq32Qa7S5FcJXKtbfXMFrvfW9szZ
X-Google-Smtp-Source: AGHT+IFE8BZTd0HFVZbeStx6tvQ0616EeKWgx9oD0jfj+dGnSBxh20OgLdqjR8ZTOUycrwtzF5WTAwjN9mYaf861ZNE=
X-Received: by 2002:a17:907:60c9:b0:abf:5fa3:cf96 with SMTP id
 a640c23a62f3a-ac3b7c38f43mr514417166b.14.1742430768942; Wed, 19 Mar 2025
 17:32:48 -0700 (PDT)
MIME-Version: 1.0
References: <20250319124757.1805528-1-rmetrich@redhat.com>
In-Reply-To: <20250319124757.1805528-1-rmetrich@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 19 Mar 2025 19:32:37 -0500
X-Gm-Features: AQ5f1JpJgcJqGx0jDvQzh28Il7ruq6-xQq9DNqL6gXUl_f3kv_7KUC7xaBLDlmk
Message-ID: <CA+04=DYu9=xCmK7MaT7gbB1soC8m-iR_qmP0b_jHO3+RGbuqEg@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] lsefi: fixed memory leaks
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, dkiper@net-space.pl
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

SGVsbG8sCgpMb29rcyBnb29kIHRvIG1lLCB0aGFua3MhCgpSZXZpZXdlZC1ieTogQW5kcmV3IEhh
bWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+CgotIEFuZHJldwoKT24gV2VkLCBNYXIgMTksIDIw
MjUgYXQgNzo1NOKAr0FNIFJlbmF1ZCBNw6l0cmljaCB2aWEgR3J1Yi1kZXZlbAo8Z3J1Yi1kZXZl
bEBnbnUub3JnPiB3cm90ZToKPgo+IFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8cm1l
dHJpY2hAcmVkaGF0LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5j
IHwgNCArKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMv
ZWZpL2xzZWZpLmMKPiBpbmRleCA3YjgzMTZkNDEuLmJkYTI1YTNhOSAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMv
ZWZpL2xzZWZpLmMKPiBAQCAtMTI3LDggKzEyNywxMiBAQCBncnViX2NtZF9sc2VmaSAoZ3J1Yl9j
b21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAgICAgICAgICAgICBncnVi
X3ByaW50ZiAoIiAgJXBHXG4iLCBwcm90b2NvbHNbal0pOwo+ICAgICAgICAgfQo+Cj4gKyAgICAg
IGlmIChwcm90b2NvbHMpCj4gKyAgICAgICBncnViX2VmaV9mcmVlX3Bvb2wgKHByb3RvY29scyk7
Cj4gICAgICB9Cj4KPiArICBncnViX2ZyZWUgKGhhbmRsZXMpOwo+ICsKPiAgICByZXR1cm4gMDsK
PiAgfQo+Cj4gLS0KPiAyLjQ4LjEKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxA
Z251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
