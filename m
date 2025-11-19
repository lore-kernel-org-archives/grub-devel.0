Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59847CF58C9
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 19:12:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLnbI-0004iA-Es; Wed, 19 Nov 2025 14:12:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLnb2-0004a3-5I
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:12:05 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vLnaz-0003Wu-PD
 for grub-devel@gnu.org; Wed, 19 Nov 2025 14:12:03 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-64165cd689eso1881182a12.0
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 11:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763579519;
 x=1764184319; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=4sqb+EUFC1FES2nutAaPuD13AV3JtsLFpuRbdjECycc=;
 b=yIlfm7pIxE+/gAhZL5pHCzGxXMZFHf56ZeT7MmHAjq8H44DhXHVoaRvEVLqGQ8nq1S
 /sNFvCHmVrupo/fRG2K5t4TmC8e1LsYeGSIkDctK5Xq69iLfpwSmtWlmUdF2+wcyV1YP
 /XUhrLuxCqQe6IrgmtylGRjbNxq0gfCRgDX5ANrMB37Xb1yrH/Zi570f6bSiAhmWHvoM
 whABUe1IBVvcSw8/UoEt03d2Xogcl8UVdsrq0gb/oQ2nCIiw955D+nmV/D6TUMxwMp3I
 Xm/WmfkcieYxsxs1D7FuKr45wc8xb4vLu7O5be4P4QoCbsKtQixuXOxTvGZyU9eP6LZM
 mi2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763579519; x=1764184319;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=4sqb+EUFC1FES2nutAaPuD13AV3JtsLFpuRbdjECycc=;
 b=FPcsIxcMJazMinwajym0qUiTtAYTquIZJtT2uW3wK7qeCz/WW+Eyg2suuoX2UN36KI
 n/Tmqc7Dc2DLnLHvZ+YroZOkGOx108GsWlNLcqjCo/jv8LlU+25REmDucPRx7Pupos/I
 x9htsmDUI//P7S/YadFUld+1XZH2j5wRUA/OyiQOagyNxNY+/o0cmhVI54zc1wklODh+
 3fQog/pFLc/R3cb3yaOYPaikWWdMsoimJm8Dx5qFXpy/hAECnbvYOYx/UU5o+QdASNEv
 xsTg6rcFrXAYoUFV4zU4oXJVo3Fp+sKiz7dNG2QwFVui6yV8lMKMiRTMG/rxlipLj22L
 2/3Q==
X-Gm-Message-State: AOJu0YyliIBE4JJwZ4pyD4kzACD8F4qGWS4S0bVd/0b6EiNbr7plURjR
 SULO0a4jTnk+gRn6KgdCbpZLTVJTW0ZN7w/PQNMKH/cMem6tWGmKgc1Q2X3UeDLP8sVQAvPsS8G
 xMaO6BA==
X-Gm-Gg: ASbGncvgKnHKQRUoXaRQTdLasHIUHJ4hO4kDiwcgYZfOQg4UIgMNAVRiphKPfZiErt0
 /pzFAoSWVAfBcvRQ34AL7OhBNKWgAunOwc4E4021fCu61YJ/76J0p+Dzc10aQFYWTQKlHXxoq3g
 1WI9YrBt8Defzm8cNuIAEH+OSAYDfJ+itflS6ZPSk5qBTYeo5BSTsuqsco23oaROYeE1Lk4wH2r
 /oZGnCq8HjQ7yrTpCDINrQrrQkuSU5qf3+diM9Xt0jCPh9kKWMwa4MLMwEFONS3FPXyahiULJGW
 F3i5g9hnSxNFm8FmHQEOwoP4mAAZs6LRdk3ShqmTcxIZVpnluIJNJRvJmDozWfUz3k8X+ApgW0K
 Cc3Lu3MYQtQfsWhrJHdmahkRiGNe/VGMCIV5eRfSTt/r2w8iXRLNk822QgYPWm2n9774GMkaaP4
 7NGQ/DFWZOBlY23WihvPYnn7ks0yYQlEZS6GITd8SaomhIow==
X-Google-Smtp-Source: AGHT+IF/bXAq5sqcUTUXEAe+nq8rGqwa0pf74DlirmjYfmfGCOEtTHYYJ0xG29MA6OQ160iLm/aP6A==
X-Received: by 2002:aa7:cfce:0:b0:640:931e:ccac with SMTP id
 4fb4d7f45d1cf-6451ee1d26bmr2463709a12.7.1763579518907; 
 Wed, 19 Nov 2025 11:11:58 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-645363b5fe9sm253247a12.11.2025.11.19.11.11.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Nov 2025 11:11:58 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Revert imprudent test changes
Date: Wed, 19 Nov 2025 13:11:33 -0600
Message-Id: <cover.1763574369.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=development@efficientek.com; helo=mail-ed1-x536.google.com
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

VGhlIHR3byBjb21taXQgcmV2ZXJ0ZWQgaW4gdGhpcyBzZXJpZXMgZGVncmFkZSB0aGUgR1JVQiB0
ZXN0cyBhbmQgbXVzdCBiZQpyZXZlcnRlZC4gVGhlIGdvYWwgb2YgYW55IHRlc3Rpbmcgc3lzdGVt
IGZvciBhIHByb2plY3Qgc2hvdWxkIGJlIHRvIGZpbmQKYnVncy4gVGhhdCBnb2FsIGlzIG5vdCBz
ZXJ2ZWQgYnkgcmVkdWNpbmcgdGVzdCBjb3ZlcmFnZSwgd2hpY2ggaXMgd2hhdApib3RoIG9mIHRo
b3NlIGNvbW1pdHMgZGlkLiBKdXN0IGJlY2F1c2Ugc29tZSAoaW5mbHVlbnRpYWwpIHVzZXJzIGhh
dmUgYQpkaWZmZXJlbnQgb2JqZWN0aXZlLCBzdWNoIGFzIG1ha2luZyB0aGUgdGVzdCBoYXJuZXNz
IG5vdCBlcnJvciBzbyB0aGV5CmNhbiBjaGVjayB0aGUgIkdSVUIgdGVzdHMgcGFzcyIgYm94IGFm
dGVyIGJ1aWxkaW5nLCBkb2VzIG5vdCBtZWFuIHRoYXQKR1JVQiBzaG91bGQgb3ZlcnJpZGUgdGhl
IHRlc3RpbmcgZ29hbCBvZiB0aGUgcHJvamVjdC4gSXQgc2hvdWxkIGJlIGZhaXJseQpvYnZpb3Vz
IHdoZW4gcmVhZGluZyB0aGUgcmVzdWx0cyBvZiB0aGUgdGVzdHMgdGhhdCB0aGVyZSB3ZXJlIGlz
c3VlcyBpbgpydW5uaW5nIHNvbWUgdGVzdHMgYW5kIHdoeSB0aGUgaXNzdWUgb2NjdXJyZWQuIFRo
ZSBzb2x1dGlvbiB0byB0aGlzIGlzCm5vdCB0byBwcmV0ZW5kIHRoZXJlIHdhcyBubyBpc3N1ZSwg
YW5kIHRoZSB0ZXN0aW5nIHN5c3RlbSBzaG91bGQgbm90IGhlbHAKdGhlIHVzZXIgaW4gcHJldGVu
ZGluZyB0aGVyZSB3YXMgbm8gaXNzdWUgKG5vIG1hdHRlciBob3cgbXVjaCB0aGUgdXNlcgp3b3Vs
ZCBsaWtlIGl0KS4gVGhlc2UgdHdvIHJldmVydGVkIGNvbW1pdHMgZG8ganVzdCB0aGF0LCBhbW9u
ZyBvdGhlciBpc3N1ZXMuCk9mIGNvdXJzZSwgaWYgdGhlIHRlc3QgcmVxdWlyZW1lbnRzIGFyZSBz
byBvbmVyb3VzIHRoYXQgbm8gb25lIHJ1bnMgdGhlCnRlc3RzLCB0aGF0J3MgYWxzbyBhbiBpc3N1
ZSwgYW5kIHBhdGNoZXMgYXJlIHdlbGNvbWUgdG8gaW1wcm92ZSB0aGlzLgpIb3dldmVyLCBkdWUg
dG8gdGhlIG5hdHVyZSBvZiB0aGUgR1JVQiBwcm9qZWN0IGFuZCB0aHVzIHRoZSBraW5kIG9mIHRl
c3RpbmcKaXQgbmVlZHMsIEdSVUIgd2lsbCBhbHdheXMgcmVxdWlyZSBhIGNvbXBsZXggdGVzdGlu
ZyBlbnZpcm9ubWVudC4gQW5kCnRlc3QgY292ZXJhZ2Ugc2hvdWxkIG5vdCBiZSBzYWNyaWZpY2Vk
IHRvIHNpbXBsaWZ5IHRoaXMgZW52aXJvbm1lbnQuCgpJIHdvdWxkIGFsc28gbGlrZSB0byBhZGQg
dGhhdCB0aGVyZSBpcyBhIGhpc3Rvcnkgb2YgY2VydGFpbiBsYXJnZSBkaXN0cm9zCnN1Ym1pdHRp
bmcgcGF0Y2hlcyB0aGF0IGFyZSBpbiB0aGUgKHBlcmNpZXZlZCkgaW50ZXJlc3RzIG9mIHRob3Nl
IGRpc3Ryb3MKYW5kIG5vdCBpbiB0aGUgaW50ZXJlc3RzIG9mIHRoZSBHUlVCIHByb2plY3Qgb3Ig
Y29tbXVuaXR5IGFzIGEgd2hvbGUuCkluIG15IGVzdGltYXRpb24sIG1vc3RseSB0aGlzIGhhcyBi
ZWVuIGR1ZSB0byBpZ25vcmFuY2UgYXMgb3Bwb3NlZCB0byBpbnRlbnQuClJlZ2FyZGxlc3MsIEkg
aG9wZSBpbiB0aGUgZnV0dXJlLCBwZW9wbGUgd29ya2luZyBmb3IgdGhlc2UgZGlzdHJvcyBjYW4g
dGFrZQpvZmYgdGhlaXIgZGlzdHJvIGhhdCBhbmQgcHV0IG9uIGEgR1JVQiBoYXQgYmVmb3JlIHNl
bmRpbmcgcGF0Y2hlcy4gRGlzdHJvcwpjb250cmlidXRlIGEgbG90IG9mIHZhbHVlYWJsZSB3b3Jr
IHRvIEdSVUIgYW5kIEkgd291bGQgbGlrZSB0byBjb250aW51ZSB0bwpzZWUgaGlnaC1xdWFsaXR5
IHBhdGNoZXMgdGhhdCBhcmUgaW4gdGhlIGludGVyZXN0IG9mIHRoZSBwcm9qZWN0IGFzIGEgd2hv
bGUuCgpHbGVubgoKR2xlbm4gV2FzaGJ1cm4gKDIpOgogIFJldmVydCAidGVzdHM6IFNraXAgdGVz
dHMgaWYgcmVxdWlyZWQgdG9vbHMgYXJlIG5vdCBhdmFpbGFibGUiCiAgUmV2ZXJ0ICJ0ZXN0czog
UmVtb3ZlIC13IHBhcmFtIGZyb20gbWtmcy5oZnNwbHVzIGNvbW1hbmQiCgogdGVzdHMvYnRyZnNf
dGVzdC5pbiAgICAgICAgICAgICAgfCAyICstCiB0ZXN0cy9jcGlvX3Rlc3QuaW4gICAgICAgICAg
ICAgICB8IDIgKy0KIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gICAgICAgICAgICAgIHwgMiArLQogdGVz
dHMvZXhmYXRfdGVzdC5pbiAgICAgICAgICAgICAgfCAyICstCiB0ZXN0cy9leHQyMzRfdGVzdC5p
biAgICAgICAgICAgICB8IDYgKysrLS0tCiB0ZXN0cy9mMmZzX3Rlc3QuaW4gICAgICAgICAgICAg
ICB8IDIgKy0KIHRlc3RzL2ZhdF90ZXN0LmluICAgICAgICAgICAgICAgIHwgMiArLQogdGVzdHMv
Z3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gICAgfCA0ICsrLS0KIHRlc3RzL2d6Y29tcHJlc3NfdGVz
dC5pbiAgICAgICAgIHwgMiArLQogdGVzdHMvaGZzX3Rlc3QuaW4gICAgICAgICAgICAgICAgfCAy
ICstCiB0ZXN0cy9oZnNwbHVzX3Rlc3QuaW4gICAgICAgICAgICB8IDIgKy0KIHRlc3RzL2lzbzk2
NjBfdGVzdC5pbiAgICAgICAgICAgIHwgMiArLQogdGVzdHMvamZzX3Rlc3QuaW4gICAgICAgICAg
ICAgICAgfCAyICstCiB0ZXN0cy9sdWtzMV90ZXN0LmluICAgICAgICAgICAgICB8IDQgKystLQog
dGVzdHMvbHVrczJfdGVzdC5pbiAgICAgICAgICAgICAgfCA0ICsrLS0KIHRlc3RzL2x6b2NvbXBy
ZXNzX3Rlc3QuaW4gICAgICAgIHwgMiArLQogdGVzdHMvbWluaXhmc190ZXN0LmluICAgICAgICAg
ICAgfCAyICstCiB0ZXN0cy9uaWxmczJfdGVzdC5pbiAgICAgICAgICAgICB8IDIgKy0KIHRlc3Rz
L250ZnNfdGVzdC5pbiAgICAgICAgICAgICAgIHwgNCArKy0tCiB0ZXN0cy9wYXJ0bWFwX3Rlc3Qu
aW4gICAgICAgICAgICB8IDIgKy0KIHRlc3RzL3JlaXNlcmZzX3Rlc3QuaW4gICAgICAgICAgIHwg
MiArLQogdGVzdHMvcm9tZnNfdGVzdC5pbiAgICAgICAgICAgICAgfCAyICstCiB0ZXN0cy9zcXVh
c2hmc190ZXN0LmluICAgICAgICAgICB8IDIgKy0KIHRlc3RzL3Rhcl90ZXN0LmluICAgICAgICAg
ICAgICAgIHwgMiArLQogdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gfCA0ICsrLS0K
IHRlc3RzL3VkZl90ZXN0LmluICAgICAgICAgICAgICAgIHwgMiArLQogdGVzdHMvdXRpbC9ncnVi
LWZzLXRlc3Rlci5pbiAgICAgfCAyICstCiB0ZXN0cy94ZnNfdGVzdC5pbiAgICAgICAgICAgICAg
ICB8IDIgKy0KIHRlc3RzL3h6Y29tcHJlc3NfdGVzdC5pbiAgICAgICAgIHwgMiArLQogdGVzdHMv
emZzX3Rlc3QuaW4gICAgICAgICAgICAgICAgfCAyICstCiAzMCBmaWxlcyBjaGFuZ2VkLCAzNyBp
bnNlcnRpb25zKCspLCAzNyBkZWxldGlvbnMoLSkKCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
