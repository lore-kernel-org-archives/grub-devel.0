Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE601CF65E5
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 12:01:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkLGv-0008T0-SZ; Mon, 26 Jan 2026 07:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGS-00080i-IL
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:27 -0500
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGR-0003f6-0G
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:16 -0500
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-50150bc7731so71079971cf.1
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 04:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769428813; x=1770033613; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oFwav8HLEuquU3VpCClB0emx5wrHdH0REMt4GPhi+Uo=;
 b=MH65/UfLayOD2txfUex58FDjwG/tUlCYLHTW6Q8m6gspNaMms0z+aRQr9l4518ZJBc
 eu0ARGX23od1wQ9ucC9IhyE4hb/RPJ6MVRF0arAZx/PybYuDSbklGPdrifkyLiywDP+/
 kXrXTc/lpkgaD+XQU1N16jtVqI8vtLKrrdBAFm6Rg6LkNuIgvlGgsNZYyya6J/l/kVIH
 7XiU50gCGoBO+Ym+fRaH2KzXWSlRktTQHX95YoxxmntJnAv5KyGoKsqa1X+sr12km1Fb
 It6e4APThQ5hbQTNKGGOSYTxXLfcXGhrC3V3RbRGmWYffBu8Ch4rmf2pVM25h0S6iyNy
 JK9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769428813; x=1770033613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=oFwav8HLEuquU3VpCClB0emx5wrHdH0REMt4GPhi+Uo=;
 b=iEeFeDB5gVIhBRG7G2BPwAS7sL2URpMy+b/Ry6gpYTDNzMfs/vTOSMzBBSesLg8ju7
 54DkmHlAHgQrY3cs86MMA+cF1xHkYyJOxfb9BpqW8hFFvjcts85IxM2aJs27A/stSlVB
 N5FUgYZMVpuVvb8o16XhGTf69paD2EjNiY5CIr8jFFa/4IVKgRJ7u00niYBHeQmt52bh
 ydueUAj++1l/wZl44kJKTaxiRFOWTdCmZwAaYQ+pjP6QzVev4al2y+Xj9Xfx2nPTx5l4
 NETi1c2cXKRhtXc77xjAulPR84tAR0chr8a3wW6PjtFUNBbU06yXgaudjEorqkd9t7ah
 upFg==
X-Gm-Message-State: AOJu0YyEXS+mV6XLaVDDPRHfzUhManEH11l5VA+BJ88Mb3Q8tgam8AsN
 ka8EwbpbRWKZACdlv9LJJ0eeS1BK9D36SohcshCWsJ0aiSeiPnYtaunO3MMcyw==
X-Gm-Gg: AZuq6aJV5KnGzX/IEAgyz7kjwUnr9KR4E1sKBzmPM/gQOuzq3yaDHB0oXZUuOk6of8G
 f6KqRwkSiuOklp+qbOrZbwv4rvhZWeiFc+yNObB7kynf6TTfCnqJy9H9gVI+Rm9I+4v3MKyb44P
 oFouE0kwq+3q0uPUMAiih2E4ANZp9WP7Qpv5aK7fpTxERw10acf2I9F7LTAQtBc9ZYPthTghlxQ
 qifkRjvLvqHAA9D/e1zqRED6SYKMZleDOiF6yQCZc3mdJgInJwpbc2eCaYoWrfdh2lZKKVKUAOm
 SSXJd+NY6M3BMtpxP54d26QV/VOWPdEQfzAZB57zRLIVtvPNWPU+C/YXSVDnKhYanzS87Qz0RLG
 q4l68FTV+SMoZBlG7t1zTggV220LrWagJb7uVuRRyq1enSSriQHppz/hrEMuJW0AfDvPy4NtLBd
 N5McrGORzVbA9d92x6jFugYI8=
X-Received: by 2002:a05:622a:1987:b0:501:17a9:5ff5 with SMTP id
 d75a77b69052e-50314bbd119mr55218631cf.21.1769428812639; 
 Mon, 26 Jan 2026 04:00:12 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8949196e497sm92988126d6.55.2026.01.26.04.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 04:00:12 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH 5/5] configure: drop -Ttext checks for i386-pc
Date: Mon, 26 Jan 2026 06:59:36 -0500
Message-ID: <bb475c26c750b1a433ffc81523cf598da7aa45af.1769419912.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769419912.git.nvinson234@gmail.com>
References: <cover.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82a.google.com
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

VGhlIGkzODYtcGMgdGFyZ2V0IG5vdyB1c2VzIGEgbGlua2VyIHNjcmlwdCwgc28gLVR0ZXh0IGlz
IG5vIGxvbmdlcgpyZXF1aXJlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZp
bnNvbjIzNEBnbWFpbC5jb20+Ci0tLQogYWNpbmNsdWRlLm00IHwgMTMgKysrKysrKysrKysrLQog
Y29uZmlndXJlLmFjIHwgMjEgKysrKysrKysrKysrKysrKysrKy0tCiAyIGZpbGVzIGNoYW5nZWQs
IDMxIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYWNpbmNsdWRl
Lm00IGIvYWNpbmNsdWRlLm00CmluZGV4IGZhNzg0MGYwOS4uNDc4YWFiNmQzIDEwMDY0NAotLS0g
YS9hY2luY2x1ZGUubTQKKysrIGIvYWNpbmNsdWRlLm00CkBAIC05Myw3ICs5MywxOCBAQCBlbHNl
CiBmaQogZ3J1Yl9jdl9wcm9nX29iamNvcHlfYWJzb2x1dGU9eWVzCiBmb3IgbGlua19hZGRyIGlu
IDB4MjAwMCAweDgwMDAgMHg3QzAwOyBkbwotICBpZiBBQ19UUllfQ09NTUFORChbJHtDQy1jY30g
JHtUQVJHRVRfQ0ZMQUdTfSAke1RBUkdFVF9MREZMQUdTfSAtbm9zdGRsaWIgJHtUQVJHRVRfSU1H
X0xERkxBR1NfQUN9ICR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSwkbGlua19hZGRyIGNvbmZ0ZXN0
Lm8gLW8gY29uZnRlc3QuZXhlY10pOyB0aGVuIDoKKworICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7
VEFSR0VUX0lNR19CQVNFX0xET1BUfSIKKyAgY2FzZSAiJHRhcmdldF9pbWdfYmFzZV9sZCIgaW4K
KyAgICAqX2dydWJfdGV4dF9iYXNlKQorICAgICAgdGFyZ2V0X2ltZ19iYXNlX2xkPSIke3Rhcmdl
dF9pbWdfYmFzZV9sZH09JGxpbmtfYWRkciIKKyAgICA7OworICAgICopCisgICAgICB0YXJnZXRf
aW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfSwkbGlua19hZGRyIgorICAgIDs7Cisg
IGVzYWMKKworICBpZiBBQ19UUllfQ09NTUFORChbJHtDQy1jY30gJHtUQVJHRVRfQ0ZMQUdTfSAk
e1RBUkdFVF9MREZMQUdTfSAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1NfQUN9ICR7dGFy
Z2V0X2ltZ19iYXNlX2xkfSBjb25mdGVzdC5vIC1vIGNvbmZ0ZXN0LmV4ZWNdKTsgdGhlbiA6CiAg
IGVsc2UKICAgICBBQ19NU0dfRVJST1IoWyR7Q0MtY2N9IGNhbm5vdCBsaW5rIGF0IGFkZHJlc3Mg
JGxpbmtfYWRkcl0pCiAgIGZpCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUu
YWMKaW5kZXggMjA5YzBmYjExLi41MjA3YThhMzUgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYwor
KysgYi9jb25maWd1cmUuYWMKQEAgLTE0NjksNyArMTQ2OSwxMyBAQCBlbHNlCiAgIFRBUkdFVF9J
TUdfTERTQ1JJUFQ9CiAgIFRBUkdFVF9JTUdfTERGTEFHUz0nLVdsLC1OJwogICBUQVJHRVRfSU1H
X0xERkxBR1NfQUM9Jy1XbCwtTicKLSAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0
IgorICBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUtJHBsYXRmb3JtIiAhPSAieGkzODYtcGMiOyB0aGVu
CisgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0IgorICBlbHNlCisgICAgVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW0sX2dydWJfdGV4dF9iYXNlIgorICAgIFRB
UkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtcGMta2VybmVsLmxk
IgorICAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0iLVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1w
Yy1rZXJuZWwubGQiCisgIGZpCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZmkKIApAQCAtMTgwMiw3
ICsxODA4LDE4IEBAIGlmIHRlc3QgIngkdGFyZ2V0X2NwdSIgPSB4aTM4NjsgdGhlbgogICBpZiB0
ZXN0ICIkcGxhdGZvcm0iICE9IGVtdSAmJiB0ZXN0ICJ4JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9
IHgxIDsgdGhlbgogICAgIGlmIHRlc3QgISAteiAiJFRBUkdFVF9JTUdfTERTQ1JJUFQiOyB0aGVu
CiAgICAgICAjIENoZWNrIHN5bWJvbHMgcHJvdmlkZWQgYnkgbGlua2VyIHNjcmlwdC4KLSAgICAg
IENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW5vc3RkbGliICR7VEFSR0VUX0lNR19MREZMQUdTX0FD
fSAke1RBUkdFVF9JTUdfQkFTRV9MRE9QVH0sMHg4MDAwIgorICAgICAgdGFyZ2V0X2ltZ19iYXNl
X2xkPSIke1RBUkdFVF9JTUdfQkFTRV9MRE9QVH0iCisgICAgICBjYXNlICIkdGFyZ2V0X2ltZ19i
YXNlX2xkIiBpbgorICAgICAgICAqX2dydWJfdGV4dF9iYXNlKQorICAgICAgICAgIHRhcmdldF9p
bWdfYmFzZV9sZD0iJHt0YXJnZXRfaW1nX2Jhc2VfbGR9PSIKKyAgICAgICAgOzsKKyAgICAgICAg
KikKKyAgICAgICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfSwi
CisgICAgICAgIDs7CisgICAgICBlc2FjCisgICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7dGFy
Z2V0X2ltZ19iYXNlX2xkfTB4ODAwMCIKKyAgICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW5v
c3RkbGliICR7VEFSR0VUX0lNR19MREZMQUdTX0FDfSAke3RhcmdldF9pbWdfYmFzZV9sZH0iCisg
ICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiIKICAgICBmaQogICAgIGdydWJfQ0hFQ0tfQlNTX1NU
QVJUX1NZTUJPTAogICAgIGdydWJfQ0hFQ0tfRU5EX1NZTUJPTAotLSAKMi41Mi4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
