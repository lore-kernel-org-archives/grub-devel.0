Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49980EDEC06
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBI-0006ac-N1; Tue, 03 Mar 2026 21:41:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBH-0006aU-QW
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:47 -0500
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBG-0003FX-Ga
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:47 -0500
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-8cb38e6d164so829339285a.3
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592105; x=1773196905; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=iJqYtL+P3ZH0rQ71hw1Cz+zIiqh65OmGJSDRNSJeThh3AxB5VnxneGwGye9tcKHg8R
 nq8BFHON34YKI7KKGZYmnFqTND/M4WTaiXNDeCImiqetAgOlQ/cn3vZtkj49zgetlO74
 U0UnpfDvwWB6CbXjrF4eV8/PvvnvK7mgbh3moC4lrivZwMdnXZtGfU6rqzdeb+0TjReL
 R/oXRXZiluZD9zvxJTxUYzc7FV6AS45/2/7kt4ciMH5A4hPUOTh2tCQRERnAabIyoUac
 QtP6cnF3QOmQBpdLDZo2EelfoSObhNvCuSif6aDxyAr7TcAO3vWosWm6PzO41Vr2NU9Y
 M3Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592105; x=1773196905;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=sAJ8cZiy5CVZqOSwzPeNDMWNs2fhxNoOBFAtzs7Zyzk=;
 b=a+9GYwv2jJ/xoIJNCDdVNW88+UztpdM6ZViHecZB/lt+2Q+ieZUpJgXFMtM/08HauL
 mQomLFFwEMpe3rNYxP1VXKiRqZkV3YikSwV4IetW2V1img0c0tuiRovJ/oea34gEKfON
 OqeloDtekbd+6YVT/lt9MvXrJFpTnhOcenRzE2x9w4xr5xqF3lmwwiq2HTQR0paBXOZD
 vSnRgGDweVOlJe+muGtsHQigGJqGf9NzO8HJC6z+MCjbVF8wpprZ5kz509Oa8/hgF1gT
 hvR3PIW+462rpcQNnq0DHLc63+6YFdu7/csS9fjBfUTi4lKp40gtO+WXDEhtzv5mtXms
 dfIQ==
X-Gm-Message-State: AOJu0YwqmSFblHIVIA7CV2w5geCsxMsVQsyfdBlSRhRubeNiQ8oPt8oF
 0AgXYvM0b0aEMT9Rj04RJC3YLZg0NzGHb2G9GhN2SD3LVOubieApdUyOWPS7fg==
X-Gm-Gg: ATEYQzwZ8J4Gxp7TQQDcMPxiZmfDM9CWCKxkhSwYPY3SdW0phgcU1iEv4YYgR3544/K
 BcgL2LQ3GT0x+h8+iGiDUo6kyEZP8T4GHRzMAuZ5WTSSseulDDuzIxuwOBUD60WnxdmanMg8Tc4
 3PlwGY59G++qD1YxwOp+Dxd6vb/0NmgEPd9XOv2C2DIx0X5xhaDiKo+7si/gfrajkAYv6B7akEC
 0X2HLgYNZA+l9AP1jFXVStQpS06mMgAm83gslU/793q+rvxmHFJiEQCbPOMSQaCyuQZ4UpVFYxY
 rB9eQ4LQBQO8fGlFtj2biyIhc/A510WH1ekXvRWZqPFIi0JueDX6xq7J1xEk0t2F2nqOACCPiIx
 bSvPRdg7jKlD8F9xaK4U+eMM/IdfHBeRU/kAVpiJgVb/h4jRmus22bFG1EZfSorNkaddSCxPoBS
 iKwg07uhI5DdIRORtXeHzvIs7LXAEUV3Vt1r0=
X-Received: by 2002:a05:622a:1813:b0:506:1edb:2cef with SMTP id
 d75a77b69052e-508db241b3emr8675551cf.2.1772592105249; 
 Tue, 03 Mar 2026 18:41:45 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:44 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 5/9] Revert "INSTALL: Add note that the GNU Autoconf
 Archive may be needed"
Date: Tue,  3 Mar 2026 21:41:17 -0500
Message-ID: <ae8ab648ddfeb698b6ba5cb3644d1429816cec0e.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x729.google.com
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

VGhpcyByZXZlcnRzIGNvbW1pdCBhOTBjY2JhYzY3N2RiNjJmYzBjMTk0MGNkYTQzODgzNzBhYzhh
MDRiLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBJTlNUQUxMIHwgMSAtCiAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmluZGV4IDdhYzFjN2NjOC4uN2U1Mzk3ZjU4IDEw
MDY0NAotLS0gYS9JTlNUQUxMCisrKyBiL0lOU1RBTEwKQEAgLTU2LDcgKzU2LDYgQEAgbmVlZCB0
aGUgZm9sbG93aW5nLgogKiBQeXRob24gMyAoTk9URTogcHl0aG9uIDIuNiBzaG91bGQgc3RpbGwg
d29yaywgYnV0IGl0J3Mgbm90IHRlc3RlZCkKICogQXV0b2NvbmYgMi42NCBvciBsYXRlcgogKiBB
dXRvbWFrZSAxLjE0IG9yIGxhdGVyCi0qIEdOVSBBdXRvY29uZiBBcmNoaXZlIChhdXRvY29uZi1h
cmNoaXZlIG9uIERlYmlhbikKIAogWW91ciBkaXN0cm8gbWF5IHBhY2thZ2UgY3Jvc3MtY29tcGls
aW5nIHRvb2xjaGFpbnMgc3VjaCBhcyB0aGUgZm9sbG93aW5nCiBpbmNvbXBsZXRlIGxpc3Qgb24g
RGViaWFuOiBnY2MtYWFyY2g2NC1saW51eC1nbnUsIGdjYy1hcm0tbGludXgtZ251ZWFiaWhmLAot
LSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
