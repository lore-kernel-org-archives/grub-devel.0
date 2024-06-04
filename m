Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5E3BC25B78
	for <grub-devel@archiver.kernel.org>; Tue,  4 Jun 2024 17:32:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEY1N-0002RD-Hk; Tue, 04 Jun 2024 13:32:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1sEY1L-0002Qy-MW
 for grub-devel@gnu.org; Tue, 04 Jun 2024 13:32:28 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1sEY1J-0000iR-OB
 for grub-devel@gnu.org; Tue, 04 Jun 2024 13:32:27 -0400
Received: by mail-ed1-f49.google.com with SMTP id
 4fb4d7f45d1cf-57a85cc2d96so1075926a12.2
 for <grub-devel@gnu.org>; Tue, 04 Jun 2024 10:32:17 -0700 (PDT)
X-Gm-Message-State: AOJu0YzKmiK+XSLubHFxK+Mv4V2PlsQtdMQ/YXj80Wofed2HSQ7XpeRe
 3U/nDP+1KIcNFangkVysbw2FC74TdRNYNf08zuMMEzhcY713+xT4+sKq7ogcG9b5xdwEZe1NmrI
 dGp7g8c3X3idQnpVbXA9ZD6QoViw=
X-Google-Smtp-Source: AGHT+IHzVG15F7fmeA1AWI1PIekKG5pMDnE/2p5z4kgt/TCyah5pSeBcGnge6lEr9ImnzpCaPv12sF1LELkgEjDs2No=
X-Received: by 2002:a50:cc88:0:b0:578:6865:3227 with SMTP id
 4fb4d7f45d1cf-57a8bca20f6mr166791a12.30.1717522334405; Tue, 04 Jun 2024
 10:32:14 -0700 (PDT)
MIME-Version: 1.0
References: <20240516190712.3565-1-phcoder@gmail.com>
In-Reply-To: <20240516190712.3565-1-phcoder@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 4 Jun 2024 13:32:02 -0400
X-Gmail-Original-Message-ID: <CAJ0EP418kssYmoS1U58FxoSS6jLb94K+9kC5mkfwoaZqOv2v9Q@mail.gmail.com>
Message-ID: <CAJ0EP418kssYmoS1U58FxoSS6jLb94K+9kC5mkfwoaZqOv2v9Q@mail.gmail.com>
Subject: Re: [PATCH] Add convenience TARGET_CROSS
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVGh1LCBNYXkgMTYsIDIwMjQgYXQgMzowN+KAr1BNIFZsYWRpbWlyIFNlcmJpbmVua28gPHBo
Y29kZXJAZ21haWwuY29tPiB3cm90ZToKPgo+IFRoaXMgYWxsb3dzIHRvIHNldCB1cCBjcm9zcyBl
bnZpcm9ubWVudCB3aXRoIGp1c3QgMyBwYXJhbWV0ZXJzOiB0YXJnZXQsCj4gcGxhdGZvcm0gYW5k
IFRBUkdFVF9DUk9TUwoKSSB3b25kZXIgaWYgaXQgd291bGQgbWFrZSBzZW5zZSB0byB1c2UgdGhl
IEFDX0NIRUNLX1RBUkdFVF9UT09MW1NdCm1hY3JvcyBpbnN0ZWFkIG9mIEFDX0NIRUNLX1RPT0xb
U10/CgpodHRwczovL3d3dy5nbnUub3JnL3NhdmFubmFoLWNoZWNrb3V0cy9nbnUvYXV0b2NvbmYv
bWFudWFsL2F1dG9jb25mLTIuNzIvaHRtbF9ub2RlL0dlbmVyaWMtUHJvZ3JhbXMuaHRtbCNpbmRl
eC1BQ18wMDVmQ0hFQ0tfMDA1ZlRBUkdFVF8wMDVmVE9PTC0xCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
