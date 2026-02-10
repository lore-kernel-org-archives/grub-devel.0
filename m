Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A847E94628
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbrz-0000wg-L1; Mon, 09 Feb 2026 19:44:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrs-0000vA-Da
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrd-00015u-Ar
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:39 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-503354cb21aso33907261cf.2
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684262; x=1771289062; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZkFxqQJCft1ehtFcclZdQKk+dxLwake7lEJY1e5379c=;
 b=LN35rtmJ9bnGOQUW9Q0da1XBq7LpKJA5DVxGOpiFXYJ2U6wCESlsCl7kI/Ui1NbaIw
 77lLoctKbWokKXFdbrGeZaS0OEIsnJ9r+jzUMpaVNaFcobdy7aQh1iNKw6dc+7NRaKor
 g9vc6SODZDm09rOYfwPZYJpwjM7DmgLqxgvOjGJHHlgFxNRYhPK1n4DcE9ttOL1jZi9c
 r1NEFUzZQLl2SkvmW7cw0US2XBlg/Et2ydosO+shO1JhqlXe+1Eb6RJWzr7ewMmo4VpX
 EmZ+/L/TZef+9GDiQ90trvfWlAm195itpKwLb3IATZKXcUr9StfYGJ9y40ZWZv4V0We2
 IuKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684262; x=1771289062;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=ZkFxqQJCft1ehtFcclZdQKk+dxLwake7lEJY1e5379c=;
 b=ZUvGx9EFlNIAUwHmyR4yFnCgtNs1+3yVPkvmWpZkIpbE5bK9Aw9mLcEpXoW32pwMe2
 lr7pT51gptu+jsQsgT3K+tVGcO5fQFPrL8faC2ru6O6HxLnPqMQytGyTfIl5r1353MGL
 UwPAxcm0+grRSwUK59aOIz78F16Ra80DZFaaFJ6pDLnUp03ICsSamIVfq2XcFz5wgPmS
 z5ZsV3cQRFeKwnEIl/Ux35CablSTJGFaEFjwENkAz6RDQ6Vzg8ASCZRxEx01y32mzmyW
 UbbVw53tbI0Gvd9Ll1ylmNdoTV5k8/T73QVWk6CURC1UQsNKpakFjxoAo6VRjEmTVkbb
 0wkg==
X-Gm-Message-State: AOJu0YysA9/KfkslF3qXYi63c8vqe68qIfokXGHJakf/l8ID/HhYqktI
 PO/qNyD8beXzd8UKOGl9HYzPZ8QjRWQwVgMEHc6vA2bj588UWZyMOz0NxwpAuA==
X-Gm-Gg: AZuq6aKWB3ABrXRYKSWhs5FDK5JXfCmS5dJR+GbJMrwW/8NFvFv80oi0LjbYEVybhby
 ZiT685Hw3ocw+ltXWMOQN1h71dENepMpMHU6fBsO+GqgdgSq7HMA5n2qxM1ouFZAUkupeUx+h96
 3/tKCsZOYJTtVe01yTv5zBcYnxFzrcel9Y9yWy0X9W+C40w8NkbjOb8+raBxgEbClY0aaY3LO6M
 uhu4Tp8wonqNJtsWaM4gqgexqCeXdPqlov4S7xj1MNk8xirtum08MtSuXRbE4j3v8P4wjjvJfLH
 WJSvS/sZZSDGlnIHQ/Zgp6kS9tXqlx6KcWwROM0CZly8D+nv/OGdKIt1epuWeC2xb2QMImE6jFW
 WMg7SXeFdjfv284b1h0c/fPGExsgi/XXId/XXRpCf3LqxfadKQdxVJic+5oWZSQyQgSJ8m/UkjQ
 k1Hcb/rPsKDMedl6dUWBuPliAMUyCTNPZ0Ru308+s9jyYDlw==
X-Received: by 2002:ac8:5904:0:b0:4ee:15af:b938 with SMTP id
 d75a77b69052e-50639a0e6aemr201807941cf.70.1770684261808; 
 Mon, 09 Feb 2026 16:44:21 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:21 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 3/8] i386-cygwin-img-ld.sc -> i386-cygwin-img.lds
Date: Mon,  9 Feb 2026 19:43:31 -0500
Message-ID: <7487a88a45c8b638d4818ccc3fab199d7b0273c0.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x832.google.com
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
