Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0F96EF99ED
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46n-0007Cy-4n; Fri, 13 Feb 2026 20:06:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46h-0007C2-7D
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:05:59 -0500
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46f-0004NN-0F
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:05:58 -0500
Received: by mail-qv1-xf34.google.com with SMTP id
 6a1803df08f44-896f9397ecdso16438106d6.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031155; x=1771635955; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZkFxqQJCft1ehtFcclZdQKk+dxLwake7lEJY1e5379c=;
 b=JRJrAaelJOqVakVT0bmQlGEirwyL8kvy9Mt/67hUEv38SqSJyPYsFLOIF+cGbKVMW8
 uwft0aQV6ljGP70+fZ/S23/Vu/AYIlugg3xGJJOsv8t4YaIPHlCwFMg0qSs8mZTJaYag
 bfOiotw3YgyN7YBPvYeXLLsu/27WdddvpP+DgCD/qL8gw4Ai20PFxPvfOQOBkeGa/a4T
 NH8Go+HfMBxGPw3pghcDsA2QxiCNWKf19x9IQaCvBBOBRM/s21sirHuGAcStsXr2vREY
 FCjxTpYm+k2u8jJChoqusBHqcsizBt9Y9rdXLLraqth6cFT+9WQyt3029VWeMdE+bdTd
 O3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031155; x=1771635955;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=ZkFxqQJCft1ehtFcclZdQKk+dxLwake7lEJY1e5379c=;
 b=OezH7AwOY9bu2pMt2w6f0Ngkziz8WsY8IMsjrsKAMQQlLIV15VeIDleT9+BxO0M9n9
 SdR2Z2SbXhIGn5y+0IHOCJ1hqwKs3yaO9hkCtnPOAIHtE5LH0KkVZpcK89ZBAf/E65Y7
 SmTkiCANTpbFu550k16jYz1ERO04ASpOsE0/uWKnHsKQk5skBR5NKr95FqEzCXHs/WG8
 WOn1BCcTSBGhL5gVonhrleMgqTf9WwUIvBNRhzdWthvRTNy9sdCt41vh91gdqOjbg6VV
 UFXi1SAbyb4nqbb+3QcP2v9d44YOxtP0tOa5i5UH0lxdAdfTao3C7S64n2jS4vioVD16
 Ee4Q==
X-Gm-Message-State: AOJu0YzvMptXaII9ZRW3ZQqQfKAfgIjRkyaB5/4c6yn7Vn/keunbAEFh
 O+wl4y1DrQO+5ltNYwXEfRp7WJzgn3KotecoEi9oFC2ck18zZhl2L7pMz5bJxw==
X-Gm-Gg: AZuq6aLORc73jT9MoFTdWPhP9o8RecIX+5bPdlLSr7xqk0AuA+0lils/fD7abXXRq0i
 T7OzH9F10b2gaP/fOOufiscqd8DETgiqCKkvAEMQTb5HPD7pJuT/UWImewyIM9ObquF1zFwXGsC
 9t1Ne2w4mVuRXo0ggzfrSlOBqNoyffS9chHSgSKOtR9HvnVVj2UjNIJ06Wn9D8944XP6JoGwoEP
 napnIDPi+z8Jrr+juJj3mX960Z8ie3YUPTael2+/BmnQRoKwwHyNSm+w1WGZiFr1vsjCyuOaaGv
 tgUauE3g1xuNn/xE4MdHPQcpQR+RamnEWO3mTsdtenZ2t26U+Gk9ED0nJe4yLWnKT6zaIycuck4
 uoP9XlBDmZmSf5km9tQJq624Ajoi+YMlOV1qFx7mRXyzmfcA6hXFNCxyhMkWIEa62H0AodQMbQv
 4IezI+L2VgOibwO7OpZ5h4uBMc51sQKWCGOxA=
X-Received: by 2002:a05:6214:4104:b0:896:f588:b2de with SMTP id
 6a1803df08f44-897361ae1ccmr56656616d6.32.1771031155443; 
 Fri, 13 Feb 2026 17:05:55 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cc959e0sm76296976d6.16.2026.02.13.17.05.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:05:55 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 3/9] i386-cygwin-img-ld.sc -> i386-cygwin-img.lds
Date: Fri, 13 Feb 2026 20:05:03 -0500
Message-ID: <5159a5ed22fbd861c833499a230004faca8073fc.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf34.google.com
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

UmVuYW1lIGkzODYtY3lnd2luLWltZy1sZC5zYyB0byBpMzg2LWN5Z3dpbi1pbWcubGRzIGFzICds
ZHMnIGlzIHRoZQpwcmVmZXJyZWQgZXh0ZW5zaW9uIGZvciBsaW5rZXIgc2NyaXB0cy4KClNpZ25l
ZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Ci0tLQogY29u
Zi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgMiArLQog
Y29uZi97aTM4Ni1jeWd3aW4taW1nLWxkLnNjID0+IGkzODYtY3lnd2luLWltZy5sZHN9IHwgMAog
Y29uZmlndXJlLmFjICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgNCAr
Ky0tCiAzIGZpbGVzIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKIHJl
bmFtZSBjb25mL3tpMzg2LWN5Z3dpbi1pbWctbGQuc2MgPT4gaTM4Ni1jeWd3aW4taW1nLmxkc30g
KDEwMCUpCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtl
ZmlsZS5leHRyYS1kaXN0CmluZGV4IDg5MmRmODIwOC4uMzkzNjkzZmZjIDEwMDY0NAotLS0gYS9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBA
IC0xNiw3ICsxNiw3IEBAIEVYVFJBX0RJU1QgKz0gZG9jcy9hdXRvaXNvLmNmZwogRVhUUkFfRElT
VCArPSBkb2NzL2dydWIuY2ZnCiBFWFRSQV9ESVNUICs9IGRvY3Mvb3NkZXRlY3QuY2ZnCiAKLUVY
VFJBX0RJU1QgKz0gY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MKK0VYVFJBX0RJU1QgKz0gY29u
Zi9pMzg2LWN5Z3dpbi1pbWcubGRzCiBFWFRSQV9ESVNUICs9IGNvbmYvaTM4Ni1wYy1rZXJuZWwu
bGRzCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmRpZmYgLS1n
aXQgYS9jb25mL2kzODYtY3lnd2luLWltZy1sZC5zYyBiL2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxk
cwpzaW1pbGFyaXR5IGluZGV4IDEwMCUKcmVuYW1lIGZyb20gY29uZi9pMzg2LWN5Z3dpbi1pbWct
bGQuc2MKcmVuYW1lIHRvIGNvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcwpkaWZmIC0tZ2l0IGEvY29u
ZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGQ4Y2ExYjdjMS4uMjgyN2FlMmMxIDEwMDY0
NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDU4LDkgKzE0NTgs
OSBAQCBpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LWFyY2gsaTM4
NiB8fCB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfYwogZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRf
Y2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUgfHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xp
bmtfZm9ybWF0ID0geC1taTM4NnBlcCA7IHRoZW4KICAgVEFSR0VUX0FQUExFX0xJTktFUj0wCiAg
IFRBUkdFVF9MREZMQUdTX09MRE1BR0lDPSItV2wsLU4iCi0gIFRBUkdFVF9JTUdfTERTQ1JJUFQ9
JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtY3lnd2luLWltZy1sZC5zYyIKKyAgVEFSR0VUX0lN
R19MRFNDUklQVD0nJCh0b3Bfc3JjZGlyKSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyIKICAg
VEFSR0VUX0lNR19MREZMQUdTPSItV2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9IgotICBUQVJH
RVRfSU1HX0xERkxBR1NfQUM9Ii1XbCwtVCR7c3JjZGlyfS9jb25mL2kzODYtY3lnd2luLWltZy1s
ZC5zYyIKKyAgVEFSR0VUX0lNR19MREZMQUdTX0FDPSItV2wsLVQke3NyY2Rpcn0vY29uZi9pMzg2
LWN5Z3dpbi1pbWcubGRzIgogICBUQVJHRVRfSU1HX0NGTEFHUz0KIGVsc2UKICAgVEFSR0VUX0FQ
UExFX0xJTktFUj0wCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
