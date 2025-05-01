Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11D94C369DC
	for <grub-devel@archiver.kernel.org>; Thu,  1 May 2025 22:51:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAckB-0004BD-6t; Thu, 01 May 2025 18:51:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uAck8-0004AU-FR
 for grub-devel@gnu.org; Thu, 01 May 2025 18:51:00 -0400
Received: from mail-yb1-xb2a.google.com ([2607:f8b0:4864:20::b2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uAck5-0007ip-Sk
 for grub-devel@gnu.org; Thu, 01 May 2025 18:51:00 -0400
Received: by mail-yb1-xb2a.google.com with SMTP id
 3f1490d57ef6-e743bffc234so1181568276.3
 for <grub-devel@gnu.org>; Thu, 01 May 2025 15:50:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1746139855;
 x=1746744655; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Ypk8xpnT91xw/1WcA8HgXkW5gsXSKtbYTEsqECqPTv0=;
 b=eC9KFoAPnJtkpfxpZZflBx9I8w40sFNwwZYkl00ngAwXec2cOOQ5jP/bcx8d+2XR0T
 elIGbxxwb0QYaKrCOLR4ffpz2UwV92KIQrj8I86P70PmfENVH5/cdkV9Sa92JWfnyjov
 hg8SEtbzr8hRa1Y4KPNPZqf3dRTgG0+PVlNkZr9zFoBgU2w3OSXypcUdNjxe5a5birhH
 vRwm1rHHes/TdBgq6p3AYsj/MbQjHyRGksTzIH3oq+dTMgRFW9FY7JwAEek3k6mjAZip
 z7jG3mVmFesrNKLmTRx2G6e6b2TxYg5YX0mIcVtut44C/eR9ECzdtkAaadcOJFoLzrcE
 Yk3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746139855; x=1746744655;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ypk8xpnT91xw/1WcA8HgXkW5gsXSKtbYTEsqECqPTv0=;
 b=my/jEoDdCzv0p1X+DHZUPRlwRahAbZIXUWWTKWVgZ7TMPoPZdd/Fk1ZPy4+d5YclQJ
 NlMgNSBGfyVSE6lfrnGlVEgxSLQwQ6LDW5laMhEU11EVR6U0sjFhomtY40S8QODpgRY4
 sPFwbuMxvNfcrmtXN+8GYi+A4Cpy0jbqThhAxD6xdQzQJvRln6kh7Zfh8WiSMcWWuCAu
 zO1N4UCus/iOlEmBMLqr80XayT9KTgPW0LyK6rDcs+EJFAg3zc3KCi0PKpxz+LD6E04X
 2NAyu98Jj3Sp+pOyt0wloiQ0oka4MWkd3Yy1sPb6zBDJwY4NbeEzt45BHwo7ObBdZlM8
 yvpA==
X-Gm-Message-State: AOJu0YwpxTTUZK7yN5+MMklILXdLlaxXSnAoud3zwsyocNgt70aL+R0k
 mte1/VoT9MOkMI3ms4oVJaRgDUsBFrecpn+plqDcmNNlU+yR1rqwlJb9A+KWmQ==
X-Gm-Gg: ASbGncvucxKlPXMyhEdKL7HoGd7fix1mnZ5d0UCbYyseZ4PZ9aYTZ6tz37xJUAFIZ+S
 dSws22V62zmb5LIJ1Ua0CNorikCBKLBrqU8my+eeKkif3YEivTY3T5wPEwwXkxX+ftlp2s6q4fz
 lN8+AKiTDCuv9tzPpRY8DZKDTfbhws8Sa+h/1qvurEro2AJrfora4vNoz9OIpMdky1Cus77K2Gf
 DZmJtaESXumJQJTuPR8yuOSjLngWFR4XKckcaQp9EhwtXXlpcQnGesvfndKro5Popy6A8ixjhcM
 YEf+KnZtmtY9vunuWSmkFF948KAyC784TvWm2rx6+iINdKe43MtF+iXPIfFh
X-Google-Smtp-Source: AGHT+IF2rrJdKn9Xq03YSt+SOpnMJgN/gARToLGFqcOHmh+M6aDjplEE4JNjllaXbcxg3rSTg2VcSQ==
X-Received: by 2002:a05:690c:6d09:b0:6ff:28b2:50bd with SMTP id
 00721157ae682-708ced10ff8mr17382057b3.2.1746139855440; 
 Thu, 01 May 2025 15:50:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-708c46cbcc0sm4080267b3.118.2025.05.01.15.50.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 15:50:54 -0700 (PDT)
Date: Thu, 1 May 2025 17:50:48 -0500
From: Glenn Washburn <development@efficientek.com>
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, b@horn.uk,
 dkiper@net-space.pl, phcoder@gmail.com, mlewando@redhat.com,
 andreas.klauer@metamorpher.de, eric.valette@gmail.com, fzielcke@z-51.de,
 mate.kukri@canonical.com
Subject: Re: [PATCH v3] fs/ntfs: Correct NULL Deref / Possible Infinite Loop
Message-ID: <20250501175048.736e7bff@crass-HP-ZBook-15-G2>
In-Reply-To: <20250320232800.4395-1-adhamilt@gmail.com>
References: <20250320232800.4395-1-adhamilt@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2a;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb2a.google.com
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

T24gVGh1LCAyMCBNYXIgMjAyNSAxODoyODowMCAtMDUwMApBbmRyZXcgSGFtaWx0b24gPGFkaGFt
aWx0QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEEgcmVncmVzc2lvbiB3YXMgaW50cm9kdWNlZCByZWNl
bnRseSBhcyBhIHBhcnQgb2YgdGhlIHNlcmllcyBvZgo+IGZpbGVzeXN0ZW0gcmVsYXRlZCBwYXRj
aGVzIHRvIGFkZHJlc3Mgc29tZSBDVkVzIGZvdW5kIGluIEdSVUIuCj4gCj4gVGhpcyBpc3N1ZSBt
YXkgY2F1c2UgZWl0aGVyIGFuIGluZmluaXRlIGxvb3AgYXQgc3RhcnR1cCB3aGVuCj4gYWNjZXNz
aW5nIGNlcnRhaW4gdmFsaWQgTlRGUyBmaWxlIHN5c3RlbXMsIG9yIG1heSBjYXVzZSBhIGNyYXNo
Cj4gZHVlIHRvIGEgTlVMTCBwb2ludGVyIGRlZmVyZW5jZSBvbiBzeXN0ZW1zIHdoZXJlICJOVUxM
IiBhZGRyZXNzCj4gaXMgaW52YWxpZCAoc3VjaCBhcyBtYXkgaGFwcGVuIHdoZW4gY2FsbGluZyBn
cnViLW1vdW50IGZyb20KPiB0aGUgb3BlcmF0aW5nIHN5c3RlbSBsZXZlbCkuCj4gCj4gQ29ycmVj
dCB0aGlzIGlzc3VlIGJ5IGNoZWNraW5nIHRoYXQgYXQtPmF0dHJfY3VyIGlzIHdpdGhpbiBib3Vu
ZHMKPiBpbnNpZGUgZmluZF9hdHRyLgo+IAo+IEZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5v
cmcvYnVncy8/NjY4NTUKClRoZSBOVEZTIGZpbGVzeXN0ZW0gdGVzdCBpcyBmYWlsaW5nIGV2ZW4g
dGhvdWdoIHRoaXMgY2hhbmdlIGlzCmluY2x1ZGVkLiBncnViLWZzdGVzdCBpcyBmYWlsaW5nIHRv
IGRldGVjdCB0aGUgZ2VuZXJhdGVkIE5URlMKZmlsZXN5c3RlbSBhcyBOVEZTLiBUaGUgZGVidWcg
bG9nIHNob3dzIHRoZXNlIGxpbmVzOgoKZ3J1Yi1jb3JlL2tlcm4vZnMuYzo1NjpmczogRGV0ZWN0
aW5nIG50ZnMuLi4KZ3J1Yi1jb3JlL2ZzL250ZnMuYzoyMTI6bnRmczogc3BhcmU9ODAwIG1pbl9z
aXplPTczIGF0dHJfc2l6ZT03MgpncnViLWNvcmUva2Vybi9mcy5jOjc5OmZzOiBlcnJvcjogbm8g
JElOREVYX1JPT1QuCmdydWItY29yZS9rZXJuL2ZzLmM6ODA6ZnM6IG50ZnMgZGV0ZWN0aW9uIGZh
aWxlZC4KCkJhc2VkIG9uIHdoZXJlIHRoaXMgZXJyb3IgbWVzc2FnZSBpcyBnZW5lcmF0ZWQsIGl0
IGxvb2tzIGxpa2UgdGhlIGlzc3VlCmlzIGluIGZpbmRfYXR0cigpLiBTbyB0aGlzIGNoYW5nZSBs
b29rcyBsaWtlIGEgcGFydGlhbCBmaXguCgpHbGVubgogCj4gQ28tYXV0aG9yZWQtYnk6IEIgSG9y
biA8YkBob3JuLnVrPgo+IENvLWF1dGhvcmVkLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0
QGdtYWlsLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdt
YWlsLmNvbT4KPiAtLS0KPiBWMiAtPiBWMzogQ2hhbmdlZCBOVUxMIGNoZWNrIHRvID49IGF0LT5t
ZnQtPmJ1Zgo+IAo+ICBncnViLWNvcmUvZnMvbnRmcy5jIHwgMyArKy0KPiAgMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwo+IGluZGV4IDk2MDgzM2EzNC4u
NzY3YjkzYzIxIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKPiArKysgYi9ncnVi
LWNvcmUvZnMvbnRmcy5jCj4gQEAgLTM4Nyw3ICszODcsOCBAQCBmaW5kX2F0dHIgKHN0cnVjdCBn
cnViX250ZnNfYXR0ciAqYXQsIGdydWJfdWludDhfdCBhdHRyKQo+ICAgICAgfQo+ICAgIGF0LT5h
dHRyX2N1ciA9IGF0LT5hdHRyX254dDsKPiAgICBtZnRfZW5kID0gYXQtPm1mdC0+YnVmICsgKGF0
LT5tZnQtPmRhdGEtPm1mdF9zaXplIDw8IEdSVUJfTlRGU19CTEtfU0hSKTsKPiAtICB3aGlsZSAo
YXQtPmF0dHJfY3VyIDwgbWZ0X2VuZCAmJiAqYXQtPmF0dHJfY3VyICE9IDB4RkYpCj4gKyAgd2hp
bGUgKGF0LT5hdHRyX2N1ciA+PSBhdC0+bWZ0LT5idWYgJiYgYXQtPmF0dHJfY3VyIDwgbWZ0X2Vu
ZAo+ICsgICAgICAgICAmJiAqYXQtPmF0dHJfY3VyICE9IDB4RkYpCj4gICAgICB7Cj4gICAgICAg
IGF0LT5hdHRyX254dCA9IG5leHRfYXR0cmlidXRlIChhdC0+YXR0cl9jdXIsIGF0LT5lbmQpOwo+
ICAgICAgICBpZiAoKmF0LT5hdHRyX2N1ciA9PSBHUlVCX05URlNfQVRfQVRUUklCVVRFX0xJU1Qp
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
