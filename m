Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4054FEDEC04
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBc-0006lm-D2; Tue, 03 Mar 2026 21:42:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBb-0006lY-17
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:42:07 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBZ-0003qo-G2
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:42:06 -0500
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-507373bffd9so56789591cf.2
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592124; x=1773196924; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1JrT+4U1Q82EBa+zzaDVmW6lSbBgJjZ6v/DKOAngsWA=;
 b=Go3NBKQLJy1LJzeyqv0kcfWtacuneNDIDTlrLSTgsfH80nCtI8nwx/mKE3aIHrZC9j
 R1ENdtLLcGLTw23Gz9F6PlceIkBDSnXUsdC76MZ6N8wkoXgcG9270Un2lwsVdIQ2yuam
 UOfMZodZpMDQz41X3pJuBWFLsHoHE3ou93u7SJSPiTc1dJjaX7SymFC+xYdVJTb2qwtS
 0dQF9lcc19jxvHU76m4YzYI5BDAND3wenG/546Is8AFw4RjmLi4QL0EETGJoVK1ug119
 KCUH6QzwVuA8OyMTi4eeeu0e2ajrqVEirwu6MvbWhjnhFjHkdC5JWg2QKgH2m/sK0OFo
 FFQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592124; x=1773196924;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=1JrT+4U1Q82EBa+zzaDVmW6lSbBgJjZ6v/DKOAngsWA=;
 b=Vaz0cR4UmrSxasQA45NDC8neeb25bscZ3YZ2PveTBYXlkE14UZxNhMTEnd7s2hPjR7
 es90cFUDVheoJlI3hhmo7sGqzSgNN9HFUUZ4Eahv7Q561Fvkxthh1ht5ZmjlGOLnU2z+
 nYdY2c8c+sHGR8WhghqG6yvis3K60GyRkBj61oR9OQfpxrXqgc3y+TO9NCm2KXjrAwcQ
 V1vWbw34AWjbS5Y6EnpwoZDs2hxLL9/4VAw0NRGWT1k7N7/tqx1cI4TubieQB4XV+eY6
 0LieySC4WHBebXkJI4bHA+wccmi3rsZKvZKJjVjZfhmculBoD6jWY3Hpci+spsMlg3Uc
 0qgQ==
X-Gm-Message-State: AOJu0YwTsqO5hJFHAOcI6c/0S3HwkyfddDFXn3YGazG52mr0qU1JT9nm
 WEWExRTq4AnhTmtYtHDWRxD738U6dmcJexDd7WTxWobcp5A4x5UbSkt84hSj1w==
X-Gm-Gg: ATEYQzzfjJHcMb6wxP29K59MuuKLupRkRBqtGd9mFEJzHs5wY+5Hdf+5OjBqbc7c5kS
 PbmEqMmErx6TLIdUSw7OkmLIu7i1jRe0yk+J1f7whPBzKUL6o6KvKcg5aFKppCgMI5yd7F16uAP
 hQj83Fe9qkArz4EkpiRurJPcVsTE/NHxjRKldWThi5on5urqxOGYicIiM4e0lBOtyBwsL9wpxSD
 VkntJ8mWVNt6tVlmwgYD8PDaEm1PqEXCd/WfOMILi8HAUmjGQW/LLzndxJ0snAgifiDn3FEnHVg
 by1em/3Ist4qCpjI9oPuV+JUwBA0IfeoDDRAbQwzerG6uw3eWAl4fMoAr4U8zEUBDIIClGwwFM5
 8rRRp8F2exD3Ir8vHJVkLhCclcqOAAd8j5o6K4iL2lFx24wEe6hMXAH5drucCsbnvUcbPoZ1iUc
 LiMTTiiaFnjtZ9R5ISPy6G1vuGE5svDCM4W/w=
X-Received: by 2002:ac8:7fca:0:b0:501:489d:f3f9 with SMTP id
 d75a77b69052e-508db35b352mr6624671cf.43.1772592124264; 
 Tue, 03 Mar 2026 18:42:04 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.42.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:42:03 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 9/9] conf/i386-cygwin-img.lds: Update to use
 _grub_text_base symbol
Date: Tue,  3 Mar 2026 21:41:21 -0500
Message-ID: <9a9f402bb67e8535281aa93aef6d2fa38d86ec6f.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x830.google.com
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

VGhpcyBwYXRjaCB1cGRhdGVzIGNvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyB0byB1c2UgdGhlIF9n
cnViX3RleHRfYmFzZQpzeW1ib2wganVzdCBsaWtlIGNvbmYvaTM4Ni1wYy1rZXJuZWwubGRzLiBJ
dCBhbHNvIHVwZGF0ZXMgY29uZmlndXJlLmFjCnRvIGFjY291bnQgZm9yIHRoaXMgY2hhbmdlLgoK
U2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KLS0t
CiBjb25mL2kzODYtY3lnd2luLWltZy5sZHMgfCAxICsKIGNvbmZpZ3VyZS5hYyAgICAgICAgICAg
ICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzIGIvY29uZi9pMzg2LWN5Z3dp
bi1pbWcubGRzCmluZGV4IDU3OGRhOTFiMC4uZTdlZDFjNTIzIDEwMDY0NAotLS0gYS9jb25mL2kz
ODYtY3lnd2luLWltZy5sZHMKKysrIGIvY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzCkBAIC0yLDYg
KzIsNyBAQAogCiBTRUNUSU9OUwogeworICAuID0gX2dydWJfdGV4dF9iYXNlOwogICAudGV4dCA6
CiAgIHsKICAgICBzdGFydCA9IC4gOwpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmln
dXJlLmFjCmluZGV4IDk0MjE4ZTAxNC4uNTYwYzhhMzIwIDEwMDY0NAotLS0gYS9jb25maWd1cmUu
YWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDYyLDcgKzE0NjIsNyBAQCBlbGlmIHRlc3QgeCRn
cnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkzODZwZSB8fCB0ZXN0IHgkZ3J1Yl9j
dl90YXJnZXRfYwogICBUQVJHRVRfSU1HX0xEU0NSSVBUPSckKHRvcF9zcmNkaXIpJyIvY29uZi9p
Mzg2LWN5Z3dpbi1pbWcubGRzIgogICBUQVJHRVRfSU1HX0xERkxBR1M9Ii1XbCwtVCR7VEFSR0VU
X0lNR19MRFNDUklQVH0iCiAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0iLVdsLC1UJHtzcmNkaXJ9
L2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyIKLSAgVEFSR0VUX0lNR19CQVNFX0xET1BUPQorICBU
QVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtLWRlZnN5bSxfZ3J1Yl90ZXh0X2Jhc2UiCiAgIFRB
UkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSIsIgogICBUQVJHRVRfSU1HX0NGTEFHUz0KIGVs
c2UKLS0gCjIuNTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
