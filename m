Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 74A6BCCD184
	for <grub-devel@archiver.kernel.org>; Tue, 14 Oct 2025 04:25:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8Wav-0007py-1Q; Tue, 14 Oct 2025 00:25:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8Was-0007oX-IQ
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:25:02 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8Wap-0006ga-Hv
 for grub-devel@gnu.org; Tue, 14 Oct 2025 00:25:02 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3ee1381b835so3019174f8f.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 21:24:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760415897; x=1761020697; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=fubuOgolLqn2Xct9hinxvWHAltFAJfdUFhz/QMgm5DU=;
 b=Iw412t8b2ScFFAAU4K858en4YOdd69Q7GP4pcb9z3+BKONKaG/FgaDLYfJ5VcXXKNx
 UfkmOXWbS90UFWKh94HT9liyNA9SRp0+VOxKpYPNILUeaj+kfDPH3vT8nLrhKYlZYO1l
 4Bbzue42b0t1Let+XgSxXtCYjqLQqWTOYQpX9lBdLuNSKfmHeowKqv0QKlFc8CloEDHb
 OJ++KgtuzcNGUiWZQDMZTakjMrL34WHl+LfKHIZiVV//dNwkP7OyyAc7ZOGKHEzW69wC
 DerWZOF+mnuAhdeU95xqxqV7QGPy+Y4hJSR6eJjBNCJIo2iSIrqRc7Gfta54SLWtFSPP
 GzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760415897; x=1761020697;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=fubuOgolLqn2Xct9hinxvWHAltFAJfdUFhz/QMgm5DU=;
 b=gYM2Y2LYnX89PnhqUfbUm0Kh2RRSaNS5d3kNttxiK4LByYxwzfhQX0Byif49UBpxLS
 Z0e2UxFEutIGOqQFSZ/5nCV9nR3M7jWCLzYOov9+tO7QtnPd+CaTdvKtlpxjN3l8Swbw
 ANHk4a4vWwR8e5OG+xUB96ZT6uZdrMtaU2Ygxh8Y1Bzh2xpUPAyvmhWmM/ZuRTWFefFO
 Ne/6u0aROHWQYbTeNAN4jVdCBNoTEkfTZxlcOa5o63BLvTrlIP79wi9eGAUuAmGvH6Pr
 +JOZLtaOprH4Lwctfo9zL27Ap6+B9UzKxgMegcufWFyBKZGoEjzMz8fHX20LCRqRGfuL
 78hQ==
X-Gm-Message-State: AOJu0YyU447PIUSE+si0mdTlDehlD9Iuhct3KlaPn/7ew5xxy5DlZumL
 4DV59+YmwQdPTFXxvXtyE6oFC9LESZjmJk8BxoAkv+i8Bs+ZW/a8juSD4P4I9BiIquo=
X-Gm-Gg: ASbGnctlZmv/HSIP0vYNS3GKU1ww975xb7ne11xJrasQOtP++EcUV6icoi7Oc2shxA4
 kEr65VkYvcIvwyj5RG5X2L095PQFlzrsybeW8Zj73d74j1gb6sb1/5xPoL+hNMY6jXFJVG/mSdr
 UIF7MPAzEzxZthJrUxmoQv9aAtM3dX7d7iy9GOIkRtsAMFUCxI+LRWYt3WOH9dCZ/OMaktGyelA
 XIqTQAIywJshOrQM4OqrYLmoCZ03npjfO/OjXnUPOeM7Iwp4ZsjBObHlkod/JnjrJSCMAuSmVd9
 NFdPmyKK/rfmH8g02fX6aHP0y7ee+Agdm8yfyGHf4b/JKs70G5aVPU+qcIxCNboZ6nnnqMfMkd5
 DdD0gerAsUASFV8aBbL86yXiRX3EFMP8PCkYNSFaXPg3LrhfNVivWS3MY9gyXlpKGiHqZQS1bh3
 C8bbSzJ+iMFaNLRGC8tnj2TEJC+A70fyJpGtKD/ReYxpL/
X-Google-Smtp-Source: AGHT+IEj5SUrttPd0veVxW+tgGOGdv/uNFyVEHcAgUalbj3SCSrKUPz043SbZvqJ4IIgKz2eLTZVBg==
X-Received: by 2002:a05:6000:240d:b0:425:7c3c:82cf with SMTP id
 ffacd0b85a97d-4266e7cdc8fmr16441490f8f.11.1760415896667; 
 Mon, 13 Oct 2025 21:24:56 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b678df66ab0sm10549437a12.35.2025.10.13.21.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Oct 2025 21:24:56 -0700 (PDT)
Date: Tue, 14 Oct 2025 12:24:53 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 01/12] misc: add z length modifier support
Message-ID: <zbyhmongqslzh6ehpxvmtj5dbkguhxoq6nzlt4ku4n3hlpdhcb@6inf2uca5yor>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251009071845.318828-1-mchang@suse.com>
 <20251009071845.318828-2-mchang@suse.com>
 <20251013112913.ndymsmgtj4hg2hze@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013112913.ndymsmgtj4hg2hze@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=mchang@suse.com; helo=mail-wr1-x432.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDE6Mjk6MTNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDA5LCAyMDI1IGF0IDAzOjE4OjM0UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBBZGQgc3VwcG9ydCBmb3IgdGhlICd6JyBs
ZW5ndGggbW9kaWZpZXIgaW4gdGhlIHByaW50ZiBjb2RlLiBUaGlzIGFsbG93cwo+ID4gcHJpbnRp
bmcgb2Ygc2l6ZV90IGFuZCBzc2l6ZV90IHZhbHVlcyB1c2luZyAlenUsICV6ZCBhbmQgcmVsYXRl
ZAo+ID4gZm9ybWF0cy4gVGhlIHBhcnNlciBtYXBzICd6JyB0byB0aGUgY29ycmVjdCBpbnRlZ2Vy
IHdpZHRoIGJhc2VkIG9uCj4gPiBzaXplb2YgKHNpemVfdCkuCj4gPgo+ID4gU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+IAo+IFJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IEJ1dC4uLgo+IAo+ID4gLS0t
Cj4gPiAgZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgMjAgKysrKysrKysrKysrKysrKysrKysKPiA+
ICAxIGZpbGUgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKQo+ID4KPiA+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiA+IGluZGV4IDJi
NzkyMjM5My4uZmY2MTRhZGQ1IDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5j
Cj4gPiArKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKPiA+IEBAIC0yNiw2ICsyNiw3IEBACj4g
PiAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+ID4gICNpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4g
PiAgI2luY2x1ZGUgPGdydWIvY2hhcnNldC5oPgo+ID4gKyNpbmNsdWRlIDxzdGRkZWYuaD4KPiAK
PiBJcyB0aGlzIGNoYW5nZSByZWFsbHkgbmVlZGVkPwoKWWVzLCBpdCBpcyBuZWNlc3NhcnkgZm9y
IHRoZSAic2l6ZV90IiB0eXBlLgoKVGhhbmtzLApNaWNoYWVsCgo+IAo+IERhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
