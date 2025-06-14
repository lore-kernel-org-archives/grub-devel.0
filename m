Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F06D4C71135
	for <grub-devel@archiver.kernel.org>; Sat, 14 Jun 2025 09:07:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uQMrK-0000OB-Gs; Sat, 14 Jun 2025 05:07:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMrI-0000O1-QH
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:07:28 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1uQMrH-0002hy-9v
 for grub-devel@gnu.org; Sat, 14 Jun 2025 05:07:28 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-606ddbda275so5678544a12.1
 for <grub-devel@gnu.org>; Sat, 14 Jun 2025 02:07:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749892045; x=1750496845; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rQx1J8OgFpRHl8F1+NSG7ono9/lTkCWSDSeywj+zOfQ=;
 b=nmjrHRPoMqGT2phmnVyHxTLS6Wza8Ma4g0x7ZvML0FuJ+6LKWnNvoJOWayN1ycy+3v
 L9HPziGG3I8YbDH6+lKoHR3L7jPQCiVqsOd1Rym1f65NC5w+Hb/mQhIaYUZvxuMWL2MH
 vfaElFWgLwSjIOvm7ItXpn+pp2GqweK2NmhOQyXmrB+S39mmHXpuw4UNNfmRUoxxIFH+
 4odOD+SX1UUF855iXULpPOLmculQdkKZ9pj9q6JydHTViQU2h0t+spl9uPw36CsKyjOw
 FK6W+KwqBeMOxTf9l6Drh9JEw42IfZgy4r4MgYth5VSG+TmeCf4va+yzoLxMuSOnchKh
 b1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749892045; x=1750496845;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=rQx1J8OgFpRHl8F1+NSG7ono9/lTkCWSDSeywj+zOfQ=;
 b=qRKvsBG5UEBR1OxNZ4pCd1s6M6XG/rrFV3uVv+yCDl5SEX/HwBAbp7fv3ejLDfE9s0
 6kgc+Nc54JcCw/1uWIiOUbHwHcgmurRHG3vxshjQZzX0olwmqAHs9wXAI11fSYFCWyZx
 kJbNenaTVz3Qy/VWoGxN4dTyJYsDsLekrNGFi9CKe0TlputmiJOwLuBu7dRf1TtCWQ76
 EfQY/VGJjPVobCmx1HlhTRlA342RtZ8mCx9wyLCEyVv53KNnNTKP9OLPSgOUMwrSsJsV
 oF3M5CIr+Xx9ki1R7YRPKLx2oheODvFVYrWZiMppgiFeGca8miPWDRkIAl4vsfefbJNg
 6f2Q==
X-Gm-Message-State: AOJu0Yz6owsjzy98N75T2h3IutfxYMf0kkbo6EJTGQVonC+ybuoYPGvC
 GU5c3ipp+N+1WZNnay6WnfRJYRl/IOVhYqVIpGm5QR2mcCFcUk/pgomFW/8Fv6t8UwOAHdAFa/o
 xesKv3EfiVCBkcDAPwsFZO+GKetCHt4pFCccNbuwLh0cq
X-Gm-Gg: ASbGnctGtGObDsFQjW6sMeFHKz8hW029NmOuNLGGEO2PjzKSnV+C/Kpji5AB3mnv35d
 sPElrjmMjhv4wTOoPJVla68eX5cCLhYMmCdUmQjuiZQaZcRbjSSJby77fgj2rJ7++ZCaSB441b7
 TS8m3ep7ODOPVwBZfjLcJcHeOg8nkpKxJUv6Mh7M5Ly6jj7TAWlHowGuHW
X-Google-Smtp-Source: AGHT+IGp1fOk16YQUXbRJ4beZBMjLYL17wdsd3adw8HiOgsShRbJ5oC/K2oayWYseKXJ3DPVNfuXwLZU+iE1DnOc5wY=
X-Received: by 2002:a05:6402:d0e:b0:5fc:4023:1fd2 with SMTP id
 4fb4d7f45d1cf-608d097e22emr1962934a12.28.1749892034038; Sat, 14 Jun 2025
 02:07:14 -0700 (PDT)
MIME-Version: 1.0
References: <20250609192047.2323257-1-lsandova@redhat.com>
In-Reply-To: <20250609192047.2323257-1-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sat, 14 Jun 2025 05:06:37 -0400
X-Gm-Features: AX0GCFs8Xwle1is-iAOP0cI7cP-o_7QwK0fA6JPB_72l8oy-WTbs_dJ_rM1Xotg
Message-ID: <CAEg-Je8dJi88O+cLLum_h+=3Wh9ZYa8j15hpD9r-1j4-VMVRow@mail.gmail.com>
Subject: Re: [PATCH] Create a Containerfile with required grub packages for
 development
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x534.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gTW9uLCBKdW4gOSwgMjAyNSBhdCAzOjIy4oCvUE0gTGVvIFNhbmRvdmFsIHZpYSBHcnViLWRl
dmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gQ29udGFpbmVycyBicmluZyB0aGUg
YWJpbGl0eSB0byBoYXZlIHJlYWR5LXRvLXVzZSBlbnZpcm9ubWVudHMgYW5kIGluCj4gdGhpcyBj
YXNlIGEgY29tcGxldGUgRmVkb3JhIGNvbnRhaW5lciBmaWxlIGlzIGRlc2NyaWJlZCBjb250YWlu
aW5nCj4gYWxsIHJlcXVpcmVkIHBhY2thZ2VzIGZvciBidWlsZGluZyBhbmQgdGVzdGluZyBncnVi
Mi4KPgo+IE9uY2UgdXNlcnMgbWFudWFsbHkgYnVpbGQgaXQsIHRoZXkgY2FuIHJ1biB0aGUgY29u
dGFpbmVyIGp1bXAgaW50byBhCj4gc2V0dXAgcmVhZHkgZm9yIGRldmVsb3BtZW50LiBPbiB0aGUg
b3RoZXIgaGFuZCwgaWYgdXNlcnMKPiBwcmVmZXIgdG8gdXNlIGJhcmUgbWV0YWwgaW5zdGVhZCBv
ZiBhIGNvbnRhaW5lcml6ZWQgZW52aXJvbm1lbnQsIGl0IGlzCj4gc3RpbGwgdXNlZnVsIHRvIGhh
dmUgYSBmaWxlIGV4cGxpY2l0bHkgaW5kaWNhdGluZyB0aGUgcmVxdWlyZWQgcGFja2FnZXMuCgpU
aGlzIGxvb2tzIGdyZWF0IHRvIG1lLgoKUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEz
QGdtYWlsLmNvbT4KCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk77yBLyBBbHdheXMsIHRo
ZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
