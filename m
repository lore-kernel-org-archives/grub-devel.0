Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 74B5AEDEC01
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBV-0006kN-Rz; Tue, 03 Mar 2026 21:42:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBU-0006jx-SE
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:42:00 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBT-0003qQ-7L
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:42:00 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-5033387c80aso90936861cf.0
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592118; x=1773196918; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QyRBrsrcBpSXfhfo+nba/n6txg95tZTB4ibzSUn2Cns=;
 b=h6PDM3IY1E0cqbLSeDc8CYqvcjvmidPr5ejbvIwoUkOCBajelkbJqEaYC3T7u+8zCj
 3GA63DZdYk+JhMQcQBAvB7Gwk9PJZ2HKpnERIXcin02c658V0UeZJh5oSpu41F/4Gu7g
 yLpuJhXPG+99rsh5kfq1INKnYGJ6nrUSGgfdU+7mKVrt+1jawXGGKfG70ATgSECPjl60
 kF0zPWX0My+T/bV41Q0PHstfIXCeTYcu+KZ9kjc13fwXH7wohsGU5CO/EF9uOFnwFsRW
 JjM4CWILo7prTb0hg65FqksVB5gdA2C6LhPrx5zoz0ChWp1ZijMQjJX2+HfICnJ3QsY+
 niaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592118; x=1773196918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=QyRBrsrcBpSXfhfo+nba/n6txg95tZTB4ibzSUn2Cns=;
 b=P+soiRRopacOQN28RPmOEdDnWK0f66a/DRyEsSm5gHBHpVK+mt8DaA0dEy2Xxsio6z
 tnjLzqi05ccErVc5AVm+fcvVuN/aJkFHFNSlnbRQh19qmhlB77sqeFGCdF/M6nvYZel/
 8OITvLanL779/fWxsSLo+XC7W32sQKAGw9ix1iLAiYMR9bSd0MuU9cb/ZB4N4DTpBkg2
 /lhXQjY2DjWA0MrlaR4WGCb8qumdx1PInpyC86jVSDOXoMY5uifjHZc7F8OVd+V3i1g+
 DV5wpjn3LgcBwUUovGyZvHzmJzG3Vx/V3TwnbHdGfGY/pDHNx/5JGpYZg2DW6IFGkTQY
 1ZwA==
X-Gm-Message-State: AOJu0YwLbiP7oY2sAJTRQH8zlHUpgZDsQMuBou5Qsr5dwdxI4HomZ7U0
 M9/SB8wI5KWozQeTIVTbUQtX0vDM6NDYxjKllWeAr5MCRdFSZJdnCx9u0kp7nw==
X-Gm-Gg: ATEYQzyMrHrKHxe+KwxO7QssdmhTTO8fZQ3YFXCHdHShmtlboYE0AW9/qgICljOxEOS
 G2Cb0NNAVuO5PEuHs8FufPlVZ1RgpZKvgJZDIqjSuaK+s2nrZjBFN06RDwXXndRxrGgmuCp1hJb
 DVBZKEZjrVPuFLOENpWKqrQ//I1jDx58ArpW94gUkxZcoVpPvtwOnjPygWTnak24d+glBl86l6t
 r7WoYxx2O0KcX+ntwXbHdfAirvCfmEmBA89gg/RBOlOuiwcOxpL2xdJl+coRy56rt4mw+8vPfXC
 SonJaZwmFiAuci3cqUUnHDCXSTjJtJDmEMIgbvjASF4qDjwHeU6fQNvckGR//2l2BzKRrYY4Lus
 k02kLaAbiOXAjM/3hNbbEnrRCfIohChF6WuK9qMygUqRp+6dj7D50m0FR92HpP5R3xOKPPaKnr0
 AnZ7bT2ZwAhaTntvR09ssxtUIwMcIRykymvPA=
X-Received: by 2002:a05:622a:54d:b0:506:9a27:aea6 with SMTP id
 d75a77b69052e-508ceb564fcmr53305271cf.40.1772592118008; 
 Tue, 03 Mar 2026 18:41:58 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:57 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 8/9] i386-cygwin-img-ld.sc -> i386-cygwin-img.lds
Date: Tue,  3 Mar 2026 21:41:20 -0500
Message-ID: <d3de52e7622ba31550207d46f7cfb6a75e359a29.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82f.google.com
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
ZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDA2MTc2N2MzNC4uOTQyMThlMDE0IDEwMDY0
NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDU5LDkgKzE0NTks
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
LWN5Z3dpbi1pbWcubGRzIgogICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9CiAgIFRBUkdFVF9JTUdf
QkFTRV9MRE9QVF9BUkdfU0VQPSIsIgogICBUQVJHRVRfSU1HX0NGTEFHUz0KLS0gCjIuNTMuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
