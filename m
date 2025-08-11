Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 382D2C87FD2
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 14:30:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulTWT-0002AY-2s; Mon, 11 Aug 2025 10:29:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulSVv-0002EQ-1Z
 for grub-devel@gnu.org; Mon, 11 Aug 2025 09:24:35 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulSVq-0002WR-0t
 for grub-devel@gnu.org; Mon, 11 Aug 2025 09:24:33 -0400
Received: by mail-ed1-x52d.google.com with SMTP id
 4fb4d7f45d1cf-61557997574so6157162a12.3
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 06:24:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754918664; x=1755523464; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=y3CU0Yi88+9+Io6baHor6pkhmeH23bHO13Geo0pjr6M=;
 b=jLVzdVQDCsK6b5qSHHI9/NJMitFghsg8BvNt5Im19WU28+PMNBEuvU21iaDx4PDfLd
 AG/ZEGlZyeQbivTFTjY8WhmokryZ1mst7OQuh1Y2jjf2cdi1sRQJkolrh9slZWHtC0Fg
 nm89eqQroEWs/FEF1AI7FMzTRTbqTGR58vh8U/TNF2LznKFfDGRtVONTjhsp1PXO//xl
 uFpWspSm8L5kNfnWmK+jNjtL37/PS7IIqT4jJJDJ3fWzDQZcKlHZoXYyY+QEKL6bwQD3
 G6AxxiQl8d5Fbfv/3V2lre0ex/K0olpdboiKqevF/EYPhKiUJZ6mOpzW0yNY7schr1xX
 h2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754918664; x=1755523464;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=y3CU0Yi88+9+Io6baHor6pkhmeH23bHO13Geo0pjr6M=;
 b=r3fOocFNC3QbCg40/2oyJR2npYBJdVVK4sw0v//aWm5uvUUM9cSrz5veYFo0jL8uoF
 +CX9Jn5hEOgAQROPDyq2ou+euD+rtlsIjp7xtw5WgtB8TYvUsjDVzdaPcJtrqj8rGrte
 xNZs8i+q3MFK9xg2J+iR9RGZmC7+OCLYuqKbgcGgtgrlDGqR8+HlIo51sKq9hkf9iuz/
 oWRbjSVplOUmfut9IuzwotrVLL8rj17FcqNgAdyEGqhl8HT1mrIbJ7gLm2LAZbIN5GmT
 NicAg2+lg2UHcHJjN7ybNnv6ZaI+p8rjQASSnEKPbbiw7tXhGzGKcgbEJ1dJbLfRzgG6
 XVEQ==
X-Gm-Message-State: AOJu0YxYmhg09m8sOAFc79YlQGKYckx+Nb/c1cg2LD44lW4ugmbBmGGi
 r2+XX8R/xJYot0vWCZ9qzzKTa8iOB/BByN+1t7fdexFXdrSenqn0MhJ4LKFEM3DkBXdi+iWXe3H
 t86JHr0ql8ERDZj5tFKTH/oC8qd8S1g0mNaH5TOANTbRW
X-Gm-Gg: ASbGncutgRqQIydT0lNRBDDaDBtp6MV+IZYgvvfP04T4/fZu/UIn/MHg43TBNieka91
 7TRoT2TBp7h2ULbIuO7sqBEdjiMb2RWrGE1iFCaYKPpmC6epyoxc7s/hIMVEaIlaO5yWDrJi2VK
 IPIJYIBiG/TcWHqdM45XQDHi7F3JDBOZ0XmZiXh9vzzj+j5tyzFcXwkjWyb6LcnJbAhuz5KFIau
 YX40YfP6A==
X-Google-Smtp-Source: AGHT+IEqYe4GFBRnINpHYDREucqokbBxg9Yyn5Y/TFxblEQIdrfX4B1BYFhb1Nd+RxMCmYlc+avLEU2rtlXLhAIH8uM=
X-Received: by 2002:a05:6402:3510:b0:618:87:bb02 with SMTP id
 4fb4d7f45d1cf-6180087bf86mr7693535a12.14.1754918664053; Mon, 11 Aug 2025
 06:24:24 -0700 (PDT)
MIME-Version: 1.0
References: <20250801143052.251913-1-phcoder@gmail.com>
In-Reply-To: <20250801143052.251913-1-phcoder@gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Mon, 11 Aug 2025 06:23:47 -0700
X-Gm-Features: Ac12FXx5KbVRON_xfD2Ut52Cmb8SyAAUXT8bTdZdzxGwlbiDoo1OWsBruNEQuz8
Message-ID: <CAEg-Je9ib8LQi7F5xeB5jF3499Gg8xZd5VpWB3nALn0H6EZhfw@mail.gmail.com>
Subject: Re: [PATCH 0/2] zfs: Support datto encryption and fix endianness
 handling
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 11 Aug 2025 10:29:06 -0400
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

T24gRnJpLCBBdWcgMSwgMjAyNSBhdCA3OjM34oCvQU0gVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gV2l0aCB0aGVzZSBwYXRjaGVzIEknbSBhYmxlIHRv
IHJlYWQgbXkgWkZTIHBhcnRpdGlvbiB3aXRoIGVuY3J5cHRlZCBkYXRhc2V0cwo+IGFuZCBhIGJp
Zy1lbmRpYW4gdm9sdW1lIGV2ZW4gd2l0aCBtaXhlZCBlbmRpYW5uZXNzIGNvbnRlbnRzCj4KCldl
bGwsIEkgY2VydGFpbmx5IGRpZG4ndCBleHBlY3QgdG8gc2VlIHRoaXMgY3JvcCB1cCBhbGwgdGhl
c2UgeWVhcnMgbGF0ZXIuIDopCgooSSB1c2VkIHRvIHdvcmsgYXQgRGF0dG8uKQoKCgotLSAK55yf
5a6f44Gv44GE44Gk44KC5LiA44Gk77yBLyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGgh
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
