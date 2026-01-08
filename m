Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA351CF6A8B
	for <grub-devel@archiver.kernel.org>; Thu,  8 Jan 2026 09:27:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vdmIR-0004w6-4N; Thu, 08 Jan 2026 04:27:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vdmIQ-0004vK-4H
 for grub-devel@gnu.org; Thu, 08 Jan 2026 04:27:10 -0500
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vdmIO-0004ua-Bs
 for grub-devel@gnu.org; Thu, 08 Jan 2026 04:27:09 -0500
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-382f4aa8dd1so15032701fa.3
 for <grub-devel@gnu.org>; Thu, 08 Jan 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1767864425; x=1768469225; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=v7ikkN1XuFC0ET2yWshMUzYBbT1TYK2YTPTOAJYmde4=;
 b=DFRsPJPAEFRruoa1wDR5CYHBnlcWolNPbYqN1kfDbzU/pjtAz5ZqVF0JHV7fgyV0mw
 9yLFgAaBd33m/I6/z1KcbU0HCKuBKfy4QfOnk+IZepdrlWxfonosH9pLmvJ81CSELEIu
 pP0eBaVvJ+Hw9gOGFYtLjEU5swYQVy/nq3V/BOxVckm5g+0psUVDgVPn/EtZnUhadfjk
 d8j1OJa7/HsODDls+fSshtF3yFqux1ydMVsoJSR36q+0i4PWs8zgf29eb/eRbnwL4I14
 SVnGXZha3WOMr88lD9tGWDNRnkJ5OGqM0r6up6bVu08hx4HBoqGKUjl6WGlw8PbxgTGQ
 BdwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1767864425; x=1768469225;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=v7ikkN1XuFC0ET2yWshMUzYBbT1TYK2YTPTOAJYmde4=;
 b=TmyuesY3g2q7cyRWOt9G0En73ElOgCfyXsfOn5VB8ERnsKNYaETVFkasl1+S3i80s+
 OTHiRhUPuAtH0pDMti9K+IxsSRocD9gEu9fYk6gT5CMrNG0j9risEuKgEO9zZHEeRyEd
 t6/bFmuLoUPDISNWYYkxri9OhI0CKYrJKyxVmJ/OCucRw8JZnX6HI5/F1hF8lX3TY6Fe
 Om9DnNGJLaCjHqp2T84Ybb3wnE2hW4TLQZOPeKsyRX0L0EQZXtD3NlUYUaX17Xbhhscx
 4KwBMIge1lrA+3t37uCQwtaplHr+blf/KAgtpj8dYVIm3j536R5jXtHI2ANmdTrGUQAz
 9sSA==
X-Gm-Message-State: AOJu0Yy+d9qh+XaZ4MFEu7YQMO/zWpa0URPLx8U1GuyUTtkw6BtH9V2H
 bPSOsGwZya456rjNS328YBvhAjv5WnvL4OTTM5GvgTeozMltlFC+P7PFkKRh4Zhwvy+0RjZ9Hdm
 +w8vbuqSxmyKVe7p13StA9Frzah9Z37by4+sgtQ4oaCcmDzQR1zC0zsk=
X-Gm-Gg: AY/fxX508kQg/sHB//fDcAzt2SHtue0WbSOo4vHGIHUbHNUEnS2K7Liu5/wjwAiebX8
 5NULMjkGtyHRneR3Ni/a2q0xtf7GEPOCYgCeX46/P25QEnLr+YnwucASQpWbz2U8vNHHBqGC694
 8aViLJKjlM+s9gZ3yB5zzGd6uVQqleupScJ8pAB7fwB8+U8ohiz+axpeyoLu/aQWL6tI6hqZldI
 vXIzaNkbQUlm7dqaqDgI3W+luBBjDtTO4ZCPKTxvSQrcu0GTb5tpB+0EGrWmKZEd2Jdc3L7
X-Google-Smtp-Source: AGHT+IGa/A/mqFhL7IWRFS5LnPyOVnDRUtggJuNp0HKUDqVN+biNAwmG5e/OjSZRZwmM/XXh6plCdDO9WV5gWCHz1K0=
X-Received: by 2002:a05:651c:50c:b0:37f:af92:1c03 with SMTP id
 38308e7fff4ca-382ff694880mr17018841fa.12.1767864424797; Thu, 08 Jan 2026
 01:27:04 -0800 (PST)
MIME-Version: 1.0
References: <20251221154335.145378-1-adhamilt@gmail.com>
 <20251221154335.145378-2-adhamilt@gmail.com>
 <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
In-Reply-To: <aUkNWOpkqhaDx6Er@tomti.i.net-space.pl>
Date: Thu, 8 Jan 2026 11:26:53 +0200
X-Gm-Features: AQt7F2o-XmBE2fWtBZoAZXCkqigQLglep38oFuNbi4gfi4gltHvlk1x2K_vz3UM
Message-ID: <CAPZ8gQvD5-+AB19dSWQn_0MjUCnX9+7kPAwdZrv4JXUxZLY7Ww@mail.gmail.com>
Subject: Re: [PATCH 1/1] INSTALL: Add new requirement for configure
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=radoslav.kolev@suse.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>,
 Andrew Hamilton <adhamilt@gmail.com>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWMgMjIsIDIwMjUgYXQgMTE6MjHigK9BTSBEYW5pZWwgS2lwZXIgdmlhIEdydWIt
ZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gU2ltaWxhciBwYXRjaCBmcm9tIEds
ZWVuIGlzIGluIG5vdy4gVGhvdWdoIHRoYW5rIHlvdSBmb3IgdGFraW5nIGEgc3RhYiBhdAo+IHRo
ZSBpc3N1ZS4KCkkgcnVuIGludG8gdGhlIHNhbWUgaXNzdWUgYW5kIEkgd2FzIHRoaW5raW5nIG9m
IHByb3Bvc2luZyBhZGRpbmcKc29tZXRoaW5nIGxpa2UgdGhpcyB0byBjb25maWd1cmUuYWM6Cgpt
NF9pZm5kZWYoW0FYX0NIRUNLX0xJTktfRkxBR10sIFttNF9mYXRhbChbYXV0b2NvbmYtYXJjaGl2
ZSBpcwptaXNzaW5nLiBwbGVhc2UgaW5zdGFsbCBpdCB2aWEgeW91ciBkaXN0cm8ncyBwYWNrYWdl
IG1hbmFnZXIuXSldKQoKV2hpbGUgaW4gYW4gaWRlYWwgd29ybGQgZXZlcnlvbmUga2VlcHMgdXAg
dG8gZGF0ZSB3aXRoIHRoZQpkb2N1bWVudGF0aW9uIHRoYXQgbWlnaHQgc2F2ZSBhIGJpdCBvZiB0
aW1lIGZvciBzb21lIHBlb3BJZS4KSWYgeW91IHRoaW5rIGl0J3MgYSBnb29kIGlkZWEgbGV0IG1l
IGtub3cgYW5kIEknbGwgcHJlcGFyZSBhIHBhdGNoLgoKQmVzdCByZWdhcmRzLApSYWRvc2xhdgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
