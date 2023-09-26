Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DF23E7E62B
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 18:15:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlCaG-0008U7-Rb; Tue, 26 Sep 2023 14:14:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qlCaE-0008SD-8y
 for grub-devel@gnu.org; Tue, 26 Sep 2023 14:14:54 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qlCaC-0007L6-CK
 for grub-devel@gnu.org; Tue, 26 Sep 2023 14:14:54 -0400
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-59f7cc71e2eso60941977b3.0
 for <grub-devel@gnu.org>; Tue, 26 Sep 2023 11:14:42 -0700 (PDT)
X-Gm-Message-State: AOJu0YyXZeKdW3n4Z4pzZI8NjBdRanHG0BXs8CKC7kFPR3CPCUFwCBI1
 XRpUKhTZk/ydhQIMyXf2qTB9C6pAsJ8pAH1O8D8=
X-Google-Smtp-Source: AGHT+IEAWwdmlmEtNJj20LgstBiUf1R4WoUAocv1nM/bO2Fhwybq7CSizCj+t4khdgC1yOmb3ATzbtjHzY97t3iTcBk=
X-Received: by 2002:a25:c092:0:b0:d53:f98f:8018 with SMTP id
 c140-20020a25c092000000b00d53f98f8018mr8955017ybf.65.1695752080414; Tue, 26
 Sep 2023 11:14:40 -0700 (PDT)
MIME-Version: 1.0
References: <tencent_81DD38595C658EB592052C6ED0DCC476A307@qq.com>
In-Reply-To: <tencent_81DD38595C658EB592052C6ED0DCC476A307@qq.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 26 Sep 2023 14:14:29 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41XbE2Qtvb100gxg_gjAYVqgiz0HgBz-zn3aAZMbaB+NQ@mail.gmail.com>
Message-ID: <CAJ0EP41XbE2Qtvb100gxg_gjAYVqgiz0HgBz-zn3aAZMbaB+NQ@mail.gmail.com>
Subject: Re: How Linus distro like Fedora named all utilities binary file
 prefixed with grub2-*
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: document <caoxingk@qq.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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

T24gVHVlLCBTZXAgMjYsIDIwMjMgYXQgMTI6NTbigK9QTSBkb2N1bWVudCB2aWEgR3J1Yi1kZXZl
bAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IEhpLAo+Cj4gQW55b25lIHRlYWNoIG1l
IGhvdyBncnViIDIgYnVpbGQgZnJvbSBzb3VyY2UgYnV0IGFsbCB1dGlsaXRpZXMgYmluYXJ5IGZp
bGUgd2lsbCBwcmVmaXhlZCB3aXRoIGdydWIyLSosCj4gZS5nIC91c3IvYmluL2dydWItbWtpbWFn
ZSB3aWxsIGluc3RhbGxlZCBhcyAvdXNyL2Jpbi9ncnViMi1ta2ltYWdlLCB5ZXMsIEZlZG9yYSBk
aWQgaXQuCj4KPiBJJ3ZlIGNoZWNrZWQgc29tZSB3ZWIgcGFnZXMgZXNwZWNpYWxseSAiaHR0cHM6
Ly9zcmMuZmVkb3JhcHJvamVjdC5vcmcvcnBtcy9ncnViMi90cmVlL3Jhd2hpZGUiCj4gYnV0IEkg
Y2FuIG5vdCBmaW5kIG91dCBob3cgUmVkaGF0IGxldCBHUlVCIDIgdXRpbGl0aWVzIGFsbCBwcmVm
aXhlZCB3aXRoICdncnViMicoc3VjaCBhcyBncnViLW1raW1hZ2UKPiBjaGFuZ2VkIHRvIGdydWIy
LW1raW1hZ2UgYXMgSSBzYWlkIGFib3ZlKSwgaXQgaXMgdG9vIG11Y2ggbm9pc2UgYW5kIGhhcmQg
Zm9yIG1lIHRvIGZpbmQgdGhlIGV4cGVjdGVkIGxpbmVzLgo+Cj4gT25lIG1vcmUgdGhpbmcsIEkg
YW0gbm90IHRhbGtpbmcgYWJvdXQgZ3J1YiBsZWFjeSBhbmQgc29ycnkgYWJvdXQgbXkgcG9vciBF
bmdsaXNoIDpQCgpJdCdzIGxpa2VseSBkb25lIGJ5IHBhc3NpbmcgLS1wcm9ncmFtLXRyYW5zZm9y
bS1uYW1lIHRvIGNvbmZpZ3VyZS4gRm9yIGV4YW1wbGU6CgouL2NvbmZpZ3VyZSAtLXByb2dyYW0t
dHJhbnNmb3JtLW5hbWU9InMsZ3J1YixncnViMiwiCgpXZSB1c2VkIHRvIGRvIHRoYXQgb24gR2Vu
dG9vLCBidXQgc3dpdGNoZWQgYmFjayB0byB0aGUgImdydWItIiBuYW1lcyBhCmZldyB5ZWFycyBh
Z28uCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
