Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84F99C3ABCB
	for <grub-devel@archiver.kernel.org>; Mon, 16 Sep 2024 23:07:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sqKoW-0005ec-9k; Mon, 16 Sep 2024 19:07:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sqKoT-0005eN-0C
 for grub-devel@gnu.org; Mon, 16 Sep 2024 19:07:21 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1sqKoR-0006Zo-9M
 for grub-devel@gnu.org; Mon, 16 Sep 2024 19:07:20 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-42ca6ba750eso32102305e9.0
 for <grub-devel@gnu.org>; Mon, 16 Sep 2024 16:07:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726528037; x=1727132837; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GboRerC7nSwmw2tc4tQFKe5e5r1TeXsaKeg/XfKXQmM=;
 b=P+VTF+PvxWFe6L8cxsMl9NKuh1zFIqgAd2wqRv3xEuSAQUFVQqxti6JETFMqDpUBig
 1QP0uszqznQpsUyZhkNWj3VllUIKsEx7Ck4GiHgRzLh36+JmWHaeV51eov0Q0dv+6FOG
 LyARlwC0hgRCh/CWCqG5P4w4uyVCft2Wyc4jh0uL5rCTOgHaY9tG3LNeIHO8Bj3/I7ip
 +tG9IlqIp0h1x2xOi2p/cr9x5ekvM64Uw4b7a2uw6Nl9smVUtv7cEadUyvg/TLtqrMOH
 8cUd2wAD5L6NsXMTZNkSceCy1SfG04rKAPZ63v8t3I5H2Ua1WSbRdaKbc/shVyT0xZHG
 QhEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726528037; x=1727132837;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GboRerC7nSwmw2tc4tQFKe5e5r1TeXsaKeg/XfKXQmM=;
 b=hET0nDL3P8onwDcDuQGjk7YwwrXi22d2qQW/KyrHEZWEFqoZODOggRKP9GSZVQ3jnS
 +4pftuOvDkUG9Ok2Keu7v3fn1q0BziPpBrbOTk1JP29OA4tJHgMlUR69yEKwa8G4zCSs
 tbtLVVkkNOy+dR/IwuZ0CGTjbziLFSVI9XW3pvQTTJbFQPvFiwv3YhV+wa82WxpchxLj
 nRZ461OOP7U+jMASFeW4lVDU90gLLdfYstDGKWTu+Tr1LhsWCpzvl3gXqvidzG2cQwq4
 1Vax3jZECmjzbyAvcEe5s4q4LJ6xdJd+NrMYsdLiJ6glxKK3LjNh8hrp6+MaWbGGfNvS
 IBjg==
X-Gm-Message-State: AOJu0YylldGAvIb1loj8Q8EvTgJ1wLOZUNMoMVfn2+0z6ufn/RcuS8GV
 /LJ4v7Qr9KBXWLxRI+STwtc6NicDU6AsIE3RjFVHUWglcgyA6w0Ep+2vrMUFGFwgZsasZKqIZmu
 TYms4+VC3vnMFsM0cUzLjSImtpCgWfQ==
X-Google-Smtp-Source: AGHT+IGuvsrS8RiEl1FT2gTXuMe4hrKcmSPobM2JePSVH0QD9hGRZkpKae2TwdCZkvSVB0X0csrl9CxYoDqozPmNrVc=
X-Received: by 2002:a05:600c:1c16:b0:42c:b166:913 with SMTP id
 5b1f17b1804b1-42cdcabd371mr86975835e9.11.1726528036272; Mon, 16 Sep 2024
 16:07:16 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWeDv7_H5WEsqNf5x4gqGUXuLuApmbOigHGC0S56RRLH4A@mail.gmail.com>
In-Reply-To: <CAOCpoWeDv7_H5WEsqNf5x4gqGUXuLuApmbOigHGC0S56RRLH4A@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 16 Sep 2024 19:07:04 -0400
Message-ID: <CAOCpoWcyLiPUkPwZkTVCOQyrO3_VVQjq1X3VEK7mtfbjZR5qDg@mail.gmail.com>
Subject: Re: [PATCH 0/3 v8] LVM Cachevol and Integrity volumes break entire
 LVM VG
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x330.google.com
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

SGVsbG8sIEknZCBsb3ZlIHRvIGdldCB0aGlzIGxhdGVzdCB2ZXJzaW9uIHJldmlld2VkIGF0IHNv
bWUgcG9pbnQKClRoYW5rcywKUGF0cmljawoKCk9uIFR1ZSwgQXVnIDEzLCAyMDI0IGF0IDg6NTDi
gK9QTSBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4g
SW4gYW4gZWZmb3J0IHRvIHNvbHZlCj4gaHR0cHM6Ly9idWdzLmRlYmlhbi5vcmcvY2dpLWJpbi9i
dWdyZXBvcnQuY2dpP2J1Zz0xMDYxMTY4IGZvciBteXNlbGYsCj4gSSBpbXBsZW1lbnRlZCBiYXNp
YyBzdXBwb3J0IGZvciBjYWNoZXZvbCBhbmQgaW50ZWdyaXR5IHZvbHVtZXMgaW4gTFZNLgo+Cj4g
VGhpcyBpcyBqdXN0IGFuIGV4dGVuc2lvbiBvZiB0aGUgY2FjaGVwb29sIHN1cHBvcnQgdGhhdCBh
bHJlYWR5Cj4gZXhpc3RlZCwgYW5kIGp1c3QgbGlrZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFs
bCBvZiB0aGUgbWV0YWRhdGEgYW5kCj4ganVzdCBnbyBmb3IgdGhlIGRhdGEuIFRoaXMgb2J2aW91
c2x5IG1lYW5zIHRoYXQgd3JpdGluZyB0byAid3JpdGViYWNrIgo+IGNhY2hlcG9vbHMsIGFuZCBh
bnkgcmFpZGludGVncml0eSB2b2x1bWVzIHdpbGwgY2F1c2UgY29ycnVwdGlvbiBhcwo+IGJlZm9y
ZSwgYnV0IGFzIGdydWIgb25seSByZWFkcyBmaWxlcywgSSB0aGluayB0aGF0IHNob3VsZCBiZSBm
aW5lLgo+Cj4gV2l0aG91dCB0aGVzZSBwYXRjaGVzLCBhIHN5c3RlbSB3aXRoIC9ib290IG9uIGEg
TFYgd2l0aCBjYWNoZXZvbCBvcgo+IGludGVncml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0byBib290
Cj4KPiBUaGVzZSBwYXRjaGVzIGFyZSBhbHNvIGF2YWlsYWJsZSBhdHRhY2hlZCBhbmQgYXQKPiBo
dHRwczovL2dpdGh1Yi5jb20vYnl0ZWl0MTAxL2dydWIyL2NvbW1pdHMvZ3J1Yi1sdm1pbnRlZ3Jp
dHkvCj4KPiBQbGVhc2UgaWdub3JlIHRoZSBvbmVzIG5vdCBsYWJlbGVkICJ2OCIsIGFzIEkgaGFk
IGEgY2hlcnJ5IHBpY2tpbmcKPiBlcnJvci4gSG93IGRvIHlvdSBlZGl0IHBhdGNoZXMgc2FuZWx5
Pwo+Cj4gUGF0cmljayBQbGVuZWZpc2NoICgzKToKPiAgIGRpc2svbHZtOiBNYWtlIGNhY2hlX2x2
IG1vcmUgZ2VuZXJpYyBhcyBpZ25vcmVkX2ZlYXR1cmVfbHYKPiAgIGRpc2svbHZtOiBSZW1vdmUg
dW51c2VkIGNhY2hlX3Bvb2wKPiAgIGx2bTogQWRkIHN1cHBvcnQgZm9yIGNhY2hldm9sIGFuZCBp
bnRlZ3JpdHkgbHYKPgo+ICBncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgfCAgIDYgKy0KPiAg
Z3J1Yi1jb3JlL2Rpc2svbHZtLmMgICAgICAgIHwgMjY3ICsrKysrKysrKysrKysrKysrKy0tLS0t
LS0tLS0tLS0tLS0tLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDEzNiBpbnNlcnRpb25zKCspLCAxMzcg
ZGVsZXRpb25zKC0pCj4KPiAtLQo+IDIuMzkuMgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
