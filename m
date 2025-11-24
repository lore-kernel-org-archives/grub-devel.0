Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C709DCFA466
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 13:14:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNWOa-0004At-K2; Mon, 24 Nov 2025 08:14:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNWOY-00044r-LQ
 for grub-devel@gnu.org; Mon, 24 Nov 2025 08:14:18 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNWOW-0005eC-Q0
 for grub-devel@gnu.org; Mon, 24 Nov 2025 08:14:18 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-37b95f87d4eso32776521fa.1
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 05:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763990054; x=1764594854; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=armdcwhfGlgPwEV/AQpFU+zSMvq9WTDC2m6FTGXaWcY=;
 b=P4QyUH+l5FIdqnqrSFzKL8avqH4+S3tm5jWHNtQn//fgCBPbl4ycM7CovgO9GFS71V
 wyIud7L5Kg+nsy1v9FV6ChaTuGECJyd8X5PaNyjbd/D9XX3GxBRBz1blDq1XDjIS/qWB
 rUMuPyT0nBvMw3ulBtBZuF1XHdAtvXZOb/PZdezRWpNiImCGvR3MXW/OgkdYPEo4AUcP
 wjrD5REXLViTaH5jhDlHIz/B29WZQinlLivJx0R37l/FS3980TcLA1hVO800yUxTT/m2
 5015+XJjR5aSX6M2v0iv3Tmlw105yfc5NpF8IOal69JF5peXxl8Jp5rFW6JTUn93rNRK
 6Eyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763990054; x=1764594854;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=armdcwhfGlgPwEV/AQpFU+zSMvq9WTDC2m6FTGXaWcY=;
 b=l2JmN9BnD0ylgC6loIuWT3kA7gqRju542j81lNBI0DPctuaRBuC+jpFSeOiDqLQp1X
 vQRY2D/w/2niJCiLoKuquOsxgrlZ0MdMtMrWnOzTmrlsjCAToZHYsHAoNbemLcpPlRaK
 iouEe4KvBjTD98pu2w9XCGGdfYTqT9nWAmVcyA3b8ovAJXtzHeLOJKjl2XA+nOTE6gf2
 5KqiOyRHp4t2ffF7oo8A9kJ79f9lxzIW/c0CAVkF0U8JcNTN1A7UaUxnXIUu4COccUFS
 WPr28e2uI47xa1l3Lk0Ff9libeJzVK5iTpYlBkNdUnSlzIL6LGmgpTo+oxBScwBUomct
 LrQA==
X-Gm-Message-State: AOJu0Yx6l+MWwvTQ6b9NQd/CKxKGpgWGBeUf3oNakNWVbOaFtvp6UoOe
 v3fTqdamkXcLq2NXUzAB9IThi3stM3xHvzekl4qFT6W4BU1zhIwuPUlWByOs1deHhTyGbQlIIAb
 OQT0tY9GiEYH1p+kBxlNts5HPgLhBKiSeLsAPmc0plQ==
X-Gm-Gg: ASbGnctRgtu2GLdp+QBLmfLfGx9em6qHQodH1rVcN2/QB99H3CjAG+11jjar6QxX2ei
 w8MLMzGsWNZpAFUvgoT1dHlhZiphKFXeYNG2iRwbdvYunlkXCQOny3hUKXi48hc1uGkelxhZPmz
 OGiHx5EkxCUUfOWRGPI8UT/dINe/u4oGoDZvZlPq7cqojgwQdoG8V3Y0f9hM8wBwHIUgmumvD9S
 uB7KOneHPC4aFQo2I2mLJfmUMA9FvsXED74yWxeWneC7PuJpb+cpJyOLZqa0fyGmOKhE42x
X-Google-Smtp-Source: AGHT+IGaHakeuwWBJBFEr0sz3iTS6Geis7L9Sm3Go9/vBRUOjyAg2O3ESif0dy8BbyjeCG5rqKx9jpiGVPGg4TGSlBU=
X-Received: by 2002:a2e:a01c:0:b0:37b:9110:21c4 with SMTP id
 38308e7fff4ca-37cd92b4c12mr19042221fa.31.1763990053595; Mon, 24 Nov 2025
 05:14:13 -0800 (PST)
MIME-Version: 1.0
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
 <20251124093947.4040532-6-radoslav.kolev@suse.com>
 <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
In-Reply-To: <20251124114906.of75fv5r33s4usz6@tomti.i.net-space.pl>
Date: Mon, 24 Nov 2025 15:14:02 +0200
X-Gm-Features: AWmQ_bnitwykUnFiTi2U8uux7U4b2Tyxb4DsqUZIoYVdPbrmnPehBaGRqmDZubg
Message-ID: <CAPZ8gQvqz6YmTf_Cb_1Ee5UcZOz4E3=VTVuKkEi95DxSxkO=jg@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] blsuki: error out if unexpected arguments are
 supplied
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=radoslav.kolev@suse.com; helo=mail-lj1-x233.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, grub-devel@gnu.org,
 alec.r.brown@oracle.com, pjones@redhat.com, 93sam@debian.org,
 mlewando@redhat.com, lsandova@redhat.com, bluca@debian.org,
 mate.kukri@canonical.com, julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMjQsIDIwMjUgYXQgMTo0OeKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gSSBhbSBub3QgY29udmluY2VkIHdlIGhhdmUgdG8gaGF2ZSB0
aGlzLiBJIHdhbnQgdG8gaGVhciBvdGhlciBmb2xrcwo+IG9waW5pb24gaGVyZS4gSWYgeW91IGNv
bnZpbmNlIG1lIHRvIGhhdmUgdGhpcyBiZWhhdmlvciBmb3IgdGhlc2UKPiBjb21tYW5kcyBJIHRo
aW5rIHRoaXMgZXhjZXB0aW9uIGhhdmUgdG8gYmUgZG9jdW1lbnRlZCBpbiB0aGUgR1JVQgo+IGRv
Y3VtZW50YXRpb24uCgpJIGhhdmUgZm91bmQgbXlzZWxmIHNvbWV0aW1lcyBmb3JnZXR0aW5nIHRv
IGFkZCB0aGUgLXAsIHNvIGZvciBleGFtcGxlIGhhdmluZwpzb21ldGhpbmcgbGlrZSAiYmxzY2Zn
IChoZDAsZ3B0MikvLi4uIiBpbnN0ZWFkIG9mICJibHNjZmcgLXAgKGhkMCxncHQyKS8uLi4iIGFu
ZAp0YWtpbmcgbWUgYSB3aGlsZSB0byBmaWd1cmUgb3V0IHdoeSB0aGluZ3MgZGlkbid0IHdvcmsg
YXMgSSBleHBlY3RlZCB0aGVtIHRvLgoKQ29pbmNpZGVudGFsbHksIHRoaXMgd2FzIHRoZSB3YXkg
YSBwYXRoIHdhcyBzdXBwb3NlZCB0byBiZSBwYXNzZWQgdG8gdGhlCmltcGxlbWVudGF0aW9uIG9m
IHRoZSBzYW1lIGNvbW1hbmQgaW4gdGhlIGVhcmxpZXIgdmVyc2lvbnMgb2YgdGhlc2UgcGF0Y2hl
cy4KTXkgbG9naWMgd2FzIHRoYXQgaXQncyBiZXR0ZXIgdG8gZXJyb3Igb3V0IGV4cGxpY2l0bHkg
d2hlbiBhbgp1bnN1cHBvcnRlZCBhcmd1bWVudAppcyBwYXNzZWQgaW5zdGVhZCBvZiBqdXN0IGln
bm9yaW5nIGl0IHNpbGVudGx5LCBidXQgbGV0J3Mgc2VlIHdoYXQgb3RoZXJzIHRoaW5rLgoKVGhh
bmsgeW91IGZvciB0aGUgcXVpY2sgcmVzcG9uc2UgYW5kIEknbGwgcHJlcGFyZSBhIG5ldyByZXZp
c2lvbiB3aGVuCmEgZGVjaXNpb24gaXMKbWFkZSB0byBrZWVwIHRoaXMgZnVuY3Rpb25hbGl0eSBv
ciBub3QuCgpCZXN0IHJlZ2FyZHMsClJhZG9zbGF2CgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
