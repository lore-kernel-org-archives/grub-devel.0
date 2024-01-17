Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D5DBC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 03:11:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPwKK-0004Xk-Ie; Tue, 16 Jan 2024 22:10:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwKE-0004XW-Fq
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:10:48 -0500
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPwKB-0006mk-K0
 for grub-devel@gnu.org; Tue, 16 Jan 2024 22:10:46 -0500
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2cdeb80fdfdso4286581fa.2
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 19:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705461041; x=1706065841; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=88WfFHDbaffTYT/bu50Dua0le//zxq25ZO8WgMqnD3c=;
 b=HnEMpDnAJ8bpKNVgsoc3ZkTwnbEWoSSsCukPNFhKF6YhycV+v+PA8/OhHAliCyK9yZ
 8oG/nkcwhym2kdEEjAmaBXrq3RUcBYZdbRgk1mghf7sD2+dm1NqATZbDwyI8DRt1tE9/
 IjTEaajvBh0+Zs3iblob7ZON4s5GqVfeu6DcmBqA+PYsrgL/35wTcFYKv2422CMj1KLF
 ySD6+1flFVwysTDjFghXYZx0sdEfrorUDSEHM7rNqCOPDoAY3pdCI5QJ0BzYH6Z8rhd2
 mGirqIQbQ5YUbx+Z50cbrlMwgacuhFhcZnpzBTMgrVAXnxu165O/fA+/OwgNf6D1V8z4
 HSaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705461041; x=1706065841;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=88WfFHDbaffTYT/bu50Dua0le//zxq25ZO8WgMqnD3c=;
 b=eslGNuz9arOKpeuV8pjtsDG4Oc7ZJR5W8IGeeVH/ao6LouOX65D7rSre6YXzVNkXBW
 AgoU/VmiOap929UtX9qC8VlMeQIDKlFFMlvT9BLWdWB1gOqu0li8GuUjLHm7NfyfKBDl
 5ARL3yViR0mjRPsVULZbMfHOy77LLzuUDFcu/XWLKVmjdApAU/cQ+qqS61zqelgHYfBo
 AML080lTqGequiWkOXOtRqmiOsooPaDoMieyt+V0yT6CQ5CYh8zxmFNXSczA4GUOIpgD
 eK5hQTNcloocliOWGxy7OAA3inTeiyaNNYH8gdB6kTP2tvo5U5YLf0cIPkdBGE7BqMqU
 7hJA==
X-Gm-Message-State: AOJu0Yz7jVNhf6Q8MN1A/vXR93Zz4TCFS0ta+wfv4l9hQ3QIxo33By2n
 MxM3PsQailEkshD9HqqxHTfZO8TX4y9yVXi7lfJb4QyLOSexeQ==
X-Google-Smtp-Source: AGHT+IEaJ3zurMLyUBPxivUSz3xJnhhNy+pdfHLHZorMPZlY5KmMdbNvfTgu1x1UI2RXv63r0OE15SJrfF17F+2HKo4=
X-Received: by 2002:a2e:a23a:0:b0:2cc:d4ae:cfc3 with SMTP id
 i26-20020a2ea23a000000b002ccd4aecfc3mr1853047ljm.21.1705461041310; Tue, 16
 Jan 2024 19:10:41 -0800 (PST)
MIME-Version: 1.0
References: <20240112174218.1076052-2-ardb+git@google.com>
In-Reply-To: <20240112174218.1076052-2-ardb+git@google.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 06:10:29 +0300
Message-ID: <CAEaD8JNxBZXw+reQUCatLRbRdtY6GdGB4bKfd1AS=MJdXi4U0w@mail.gmail.com>
Subject: Re: [PATCH v2] efi: Fix stack protector issues
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22e;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

TG9va3MgZ29vZC4gQSBzbWFsbCBjb21tZW50IGlubGluZQoKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2tlcm4vbWFpbi5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gaW5kZXggNzMxYzA3YzI5
Li41ZGI1MDRlNmUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gQEAgLTI2NSw2ICsyNjUsMTEgQEAgcmVjbGFpbV9tb2R1
bGVfc3BhY2UgKHZvaWQpCj4gIHZvaWQgX19hdHRyaWJ1dGVfXyAoKG5vcmV0dXJuKSkKPiAgZ3J1
Yl9tYWluICh2b2lkKQo+ICB7Cj4gKyNpZmRlZiBHUlVCX1NUQUNLX1BST1RFQ1RPUgo+ICsgIC8q
IFRoaXMgY2FsbCBjYW4gb25seSBiZSBtYWRlIGZyb20gYSBmdW5jdGlvbiB0aGF0IGRvZXMgbm90
IHJldHVybi4gKi8KUGxlYXNlIGFkZCBhIGJpdCBvZiByZWFzb25pbmcgaGVyZSBub3QganVzdCBp
biB0aGUgY29tbWl0IG1lc3NhZ2UKCgotLSAKUmVnYXJkcwpWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
