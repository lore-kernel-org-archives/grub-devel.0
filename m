Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29EC3CCF9E3
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 07:14:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIiZr-0000JT-9s; Tue, 11 Nov 2025 02:14:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZk-0000Bg-UV
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:01 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIiZi-0001Ud-TT
 for grub-devel@gnu.org; Tue, 11 Nov 2025 02:14:00 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4edade7d5baso6766241cf.0
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 23:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762845235;
 x=1763450035; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=4qo30vx4Tf2DwT31yyE+BBn/RrL8Hle+a6182eMzzmQ=;
 b=eyVIass/cIqsWbqk0F2CgGVl2JSoYbHKyGsTmyevNFkf3rlZy+dAbpkQhky517hm4B
 7nxnJg84IngaCs06fo/2+mRo2Lle2GNPbRcJdJJxsFEFq/kbczM2REY6HhiOFGHvpRla
 K7Y46+W1q9uF2KQt3bZ0wnGD4Tk59WpQ00XP3YGj/ZeEU2gT9hHuI8clBMAXvkjwliM5
 cEoo74N0ZkC6tPLMXyMGmOqbpsQmruGrrwZQKDFcohLRijZCjUFYrCEq7onRbhRYe4Vg
 sqINw9Pouc/YjfLeFIrexlmPZK9lO8fDCopCE7Rlav31fa18sxi4sYfWe5WTuijIxT0j
 ZwJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762845235; x=1763450035;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4qo30vx4Tf2DwT31yyE+BBn/RrL8Hle+a6182eMzzmQ=;
 b=A4YPcxvggkGuaPeDxzKysx0/Ul0LxCsQwhWKyq5dY0iqCbwmD9d3YYGSHKC9Pp9K0Z
 IZ6nHa6hE3BOVBkXgQLZqKit9mY9LAGW56/VB+ciINRUdkQT9MHN+OSuyL5c85LWdGVd
 aTg63QvJCO9KT78lS2fz05mD7buX7z8yJ+dafeNRbKoDUrTvmp7DYHG/ZLAT6UTqewWh
 h8NXZ9jpteLfc2QJ+j6UqxVCQitQFc2ixg2+yHog51An4A5lsgOsSepIai/5mHXHsJCB
 omzNuUSvKPQtA5y6qeQkZqYgZmd0F9PiCQkuOAFyN1jXCuzuD9AkSDWoiWSiTzaVfQu7
 ZRLQ==
X-Gm-Message-State: AOJu0Yy7F0mFfUCZO63g1f0wuzDAfNt1FPtS7QZbpt+IFe6N8rj8XYdQ
 IJ6u/WS8pisnwMZNLkjm6vfZIJPhfeg3Grri3RYFUbcJjZ4gPx/oqW/lBuCjJBv6dihCeh3Ap3j
 2rEmxkg==
X-Gm-Gg: ASbGncs+cVI84rDzR24Hw+zuqi5YGnT2LFL80I0bRz7VgTe9jmI/Zl+nKZpYGTnpmBe
 aQ69kuV6DZspnQ3remwQBBiOLT8Y8iiYw8mgedY0UxJnnCnAA1je/qH4OT9a1jrrIfYYiK76XjV
 ZKH+qb8gkt4UwibJlCK+miKKYJS7wtJG0kICDIzIRTf9ad3FXhMigUIA24CBfTUGPVS3oo+uLwt
 bxnbZg54F4L2KEgJbtrXDQawNOBtt2qSRp0ArWOHwBCVFDZzhgHD1PUAA3RzkcOgKrLVNQWbzlj
 QTDkv/uGi7n5LXXA5RT0QF702B3pDFWetpfkFrLBjB8K+mQn61SnAlG/oLU+HxsThU4NQo9j6s7
 WgvM5Ix3l6rIRIUnBrlpP5D5zHh0X3ut+lJwhFVksaf0ibOlhpYEd3idSZ6rqmWEDSupCnDx/jF
 gzDy0I/9UF45C8NchzxOtftnlPSOJ0r/eUVcY=
X-Google-Smtp-Source: AGHT+IGnPMdj2OZ9RQrxWbIcyM0e3K/kOO4YNeT80LFio+c7K3jfk6j/RHmMdJz/KJi4TWEmIlQUCg==
X-Received: by 2002:ac8:5803:0:b0:4e8:a090:abc1 with SMTP id
 d75a77b69052e-4edcaacc1f8mr27665091cf.15.1762845235427; 
 Mon, 10 Nov 2025 23:13:55 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4eda7116927sm58893401cf.13.2025.11.10.23.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 23:13:54 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mike Gilbert <floppym@gentoo.org>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/4] Improve generating of LINGUAS
Date: Tue, 11 Nov 2025 01:13:25 -0600
Message-Id: <cover.1762844371.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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

QXMgbWVudGlvbmVkIGluIHBhdGNoICMxLCBJJ3ZlIHNlZW4gc2V2ZXJhbCB0aW1lcyBhbmQgYmVs
aWV2ZSB0aGF0IHF1aXRlCm9mdGVuIHBlb3BsZSBidWlsZGluZyBHUlVCIGZvcmdldCB0byBydW4g
bGluZ3Vhcy5zaCB0byBkb3dubG9hZCBhbmQgc2V0dXAKdGhlIGJ1aWxkIGZvciB0aGUgZXh0ZXJu
YWwgdHJhbnNsYXRpb25zLiBTbyBtYWtlIHNldHRpbmcgdXAgTElOR1VBUyBoYXBwZW4KYnkgZGVm
YXVsdCB3aGVuIHJ1bm5pbmcgYm9vdHN0cmFwLiBJZiBhIHVzZXIgZG9lcyBub3Qgd2FudCB0byBz
ZXR1cCBMSU5HVUFTCml0IGNhbiBiZSBza2lwcGVkIGJ5IHJ1bm5pbmcgYm9vdHN0cmFwIHdpdGgg
dGhlIGV4aXN0aW5nIC0tc2tpcC1wbyBhcmd1bWVudC4KSW4gZmFjdCwgYm9vdHN0cmFwIGFscmVh
ZHkgaGFzIGZ1bmN0aW9uYWxpdHkgdGhhdCBhdXRvbWF0aWNhbGx5IGRvd25sb2FkcwphIHByb2pl
Y3RzIHRyYW5zbGF0aW9ucywgc28gc3dpdGNoIHRvIHVzaW5nIHRoYXQgaW4gcGF0Y2ggIzIuIEFs
c28gaXQgaXMKbmVlZGVkIHRvIHJ1biBzb21lIGV4dHJhIGNvZGUgYmVjYXVzZSBib290c3RyYXAg
d2lsbCBub3QgYWRkIEdSVUIncwphdXRvZ2VuZXJhdGVkIGxhbmd1YWdlcy4gSW4gcGF0Y2ggIzMg
c2ltcGxpZnkgdGhlIExJTkdVQVMgZ2VuZXJhdGlvbiBhbmQKcGF0Y2ggIzQgZml4ZXMgYSBjb3Vw
bGUgaXNzdWVzIGluIHRoZSBJTlNUQUxMIHRoYXQgaXMgZGVwZW5kZW50IG9uIHBhdGNoICMxLgoK
djEgdXBkYXRlOgogKiBUaGVyZSB3YXNuJ3QgaW50ZW50aW9uYWxseSBhIHYxLCBidXQgSSBhY2Np
ZGVudGFsbHkgY3JlYXRlZCBhIHBhdGNoCiAgIHNlcmllcywgYW5kIHRoZW4gSSByZWFsaXplZCB0
aGF0IHBhdGNoICMyIGRlcGVuZHMgb24gcGF0Y2ggIzEuCgpHbGVubgoKR2xlbm4gV2FzaGJ1cm4g
KDQpOgogIGJvb3RzdHJhcDogUnVuIGxpbmd1YXMuc2ggaW4gYm9vdHN0cmFwIGVwaWxvZ3VlCiAg
Ym9vdHN0cmFwOiBNaWdyYXRlIGxpbmd1YXMuc2ggaW50byBib290c3RyYXAuY29uZgogIGJvb3Rz
dHJhcDogQ29uZGVuc2UgYW5kIHNpbXBsaWZ5IExJTkdVQVMgZ2VuZXJhdGlvbgogIElOU1RBTEw6
IEZpeCBhIGdyYW1tYXRpY2FsIGVycm9yCgogSU5TVEFMTCAgICAgICAgfCAyNSArKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0tCiBib290c3RyYXAuY29uZiB8IDE3ICsrKysrKysrKysrKysrKy0tCiAy
IGZpbGVzIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
