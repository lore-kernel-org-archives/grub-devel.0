Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C94F6E94627
	for <grub-devel@archiver.kernel.org>; Tue, 10 Feb 2026 00:45:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vpbrx-0000wQ-5K; Mon, 09 Feb 2026 19:44:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrs-0000vK-Tb
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:41 -0500
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vpbrd-00016L-Dz
 for grub-devel@gnu.org; Mon, 09 Feb 2026 19:44:40 -0500
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-503347dea84so44298671cf.3
 for <grub-devel@gnu.org>; Mon, 09 Feb 2026 16:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1770684263; x=1771289063; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KAl9xJePGRDX+uJ+wkG8azHAzFQCoo5iL072DD9+c1c=;
 b=EqC1my9pGPAQ/nkPF52DayG7oWHaeuglvJEgUHhD8GsZ4Lym4IlMCKhzCmBE/KAkYM
 o7feOVuMUf39aevk1qdlaXxkN5zFCVMv6vqhx0ECCz1Vs1NGvINm+uL7vdmCPqQk0q7h
 YmGH62nE7lhG5S7shERi1YZBmtWJ+3cGvh//AcneOZ9IEJJNot6lAHZSqvLthyEPA+IU
 ZOJTnVaL4YyubliuJOy20Xd1gws4aGdDLSW7K5Fcn4nNAknRz8Lkba4nDG5Rwlck0eZ8
 drItZUNaavYtO6MUlmo6Zh/TCU8kFb71Fh0zqx9/K3txn9yGC7OLhAUFl+VJ8tYJneSF
 Efig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770684263; x=1771289063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=KAl9xJePGRDX+uJ+wkG8azHAzFQCoo5iL072DD9+c1c=;
 b=sxik/km9KlYMT+IS+I2oGefoQknjZX02KuZQFGPsHY1ff3GGodvjfrB8U/hX5qCF4l
 Dln8JR8eRfjoC4SrLu83HUMjUNOvtyzDePvRFQr699l5rf+ou29qZ7WZir9n/hoQPR4c
 CWLzm0qloY56lqyALyWgChg5iZj2/Me7MgjUdHY2UmSOfjF0KEfmEcA8H+O5OgHu3iTi
 9k2uPV8U90ObntM6SUfzLzblr3s5nA03evPsX/ewuT+mlG8fWkh4BIHo+vqfGxtWw/zQ
 lZ1JYnzWWmeJDRr93jHpoF7ISoUZ2+nyiveZPanC7143n9F+POijvyHdGpz0vbL/5Ixg
 wPkA==
X-Gm-Message-State: AOJu0YxxKnxdPmtN5QVwHnVtibRrkhdhpGmewmZ+Mnfcnz8kV2noogVL
 BwSQq70/ZvAVzby5Ko4c1JK+zKrrHlF+iQFLNqc0I+eZ9R+GvYFtzgLPDC3wWA==
X-Gm-Gg: AZuq6aKE0muz2Ip1AjNaT+XcikF55mht2I5UJOrzBLo5AlvEzOdqrizUnM1x7TtSalr
 lzsvTZ7wA0A8QyyEFmPn5gsE2N3Mplj+MnQJ/6AJcSFYwUe21yl73coXdWBUo/PVmvsJgU03GhT
 XnmddrHiaLaeocTOB5WKitjsJ/BfT7ABBvSWyaFOf8jkoPNSCrMgjglq/EU+vshDxunGg0xffZ7
 367yxuai7VFJh9CgiVyx0HC1wW6B9A6QOyR7qDc8M9QQLynDf7DYUTU5RQcIPTYjGmpnUeNLINv
 b7WDw60sb/Ogzuv9HGp4/+nNy6L28BQMtKmZJCUfWbfc2BD04ZRnBbDJNAevoCq8nVv1l1LK0ne
 fVrYVb6E8u9Bluw+g41Y2jnVL2LrLgUVPDNj3ncxj4/XaUriRrz91R4kk7cqfbvHVMgX7HZ0Yuv
 QX/xquYL4Z9RO6wgBV2gRwTx4dV3a2sB4IJ7Q=
X-Received: by 2002:ac8:5807:0:b0:4f1:83e3:c058 with SMTP id
 d75a77b69052e-506398a21aamr184529281cf.30.1770684263347; 
 Mon, 09 Feb 2026 16:44:23 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8caf9a15b25sm905519385a.26.2026.02.09.16.44.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Feb 2026 16:44:23 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH v2 5/8] Revert "configure: Check linker for --image-base
 support"
Date: Mon,  9 Feb 2026 19:43:33 -0500
Message-ID: <7ccba030d6626870edde380793e364df1bef8292.1770683931.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770683931.git.nvinson234@gmail.com>
References: <cover.1770683931.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x82c.google.com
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

VGhpcyByZXZlcnRzIGNvbW1pdCAxYTU0MTdmMzlhMGNjZWZjZGQ1NDQwZjJhNjdmODRkMmQyZTI2
OTYwLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBhY2luY2x1ZGUubTQgfCAgNSAtLS0tLQogY29uZmlndXJlLmFjIHwgMTQgKystLS0t
LS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxNyBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9hY2luY2x1ZGUubTQgYi9hY2luY2x1ZGUubTQKaW5kZXggNzBjMTkx
MmY4Li5mYTc4NDBmMDkgMTAwNjQ0Ci0tLSBhL2FjaW5jbHVkZS5tNAorKysgYi9hY2luY2x1ZGUu
bTQKQEAgLTc5LDExICs3OSw2IEBAIEFDX0RFRlVOKFtncnViX1BST0dfT0JKQ09QWV9BQlNPTFVU
RV0sCiBbQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyICR7VEFSR0VUX09CSkNPUFl9IHdvcmtzIGZv
ciBhYnNvbHV0ZSBhZGRyZXNzZXNdKQogQUNfQ0FDSEVfVkFMKGdydWJfY3ZfcHJvZ19vYmpjb3B5
X2Fic29sdXRlLAogW2NhdCA+IGNvbmZ0ZXN0LmMgPDxcRU9GCi1hc20gKAotICAgICIuZ2xvYmwg
c3RhcnQsIF9zdGFydCwgX19zdGFydFxuIgotICAgICIuaWZkZWYgY21haW47IC5zZXQgc3RhcnQg
PSBfc3RhcnQgPSBfX3N0YXJ0ID0gY21haW5cbi5lbmRpZlxuIgotICAgICIuaWZkZWYgX2NtYWlu
OyAuc2V0IHN0YXJ0ID0gX3N0YXJ0ID0gX19zdGFydCA9IF9jbWFpblxuLmVuZGlmXG4iCi0pOwog
dm9pZCBjbWFpbiAodm9pZCk7CiB2b2lkCiBjbWFpbiAodm9pZCkKZGlmZiAtLWdpdCBhL2NvbmZp
Z3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCBkZmVmMmUyNzguLjMxMDZiYjExZCAxMDA2NDQK
LS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTQ2MSw2ICsxNDYxLDcg
QEAgZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUg
fHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2MKICAgVEFSR0VUX0lNR19MRFNDUklQVD0nJCh0b3Bf
c3JjZGlyKSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyIKICAgVEFSR0VUX0lNR19MREZMQUdT
PSItV2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9IgogICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9
Ii1XbCwtVCR7c3JjZGlyfS9jb25mL2kzODYtY3lnd2luLWltZy5sZHMiCisgIFRBUkdFVF9JTUdf
QkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBlbHNlCiAgIFRB
UkdFVF9BUFBMRV9MSU5LRVI9MApAQCAtMTQ2OCw2ICsxNDY5LDcgQEAgZWxzZQogICBUQVJHRVRf
SU1HX0xEU0NSSVBUPQogICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwtTicKICAgVEFSR0VUX0lN
R19MREZMQUdTX0FDPSctV2wsLU4nCisgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4
dCIKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBmaQogCkBAIC0xNzkzLDE4ICsxNzk1LDYgQEAgTElC
Uz0iIgogZ3J1Yl9BU01fVVNDT1JFCiBncnViX1BST0dfVEFSR0VUX0NDCiBpZiB0ZXN0ICJ4JFRB
UkdFVF9BUFBMRV9MSU5LRVIiICE9IHgxIDsgdGhlbgotQVhfQ0hFQ0tfTElOS19GTEFHKFstV2ws
LS1pbWFnZS1iYXNlLDB4NDAwMDAwXSwKLSAgICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2ws
LS1pbWFnZS1iYXNlIl0sCi0gICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4dCJd
LAotICAgIFtdLAotICAgIFtBQ19MQU5HX1NPVVJDRShbCi1hc20gKCIuZ2xvYmwgc3RhcnQ7IHN0
YXJ0OiIpOwotYXNtICgiLmdsb2JsIF9zdGFydDsgX3N0YXJ0OiIpOwotYXNtICgiLmdsb2JsIF9f
c3RhcnQ7IF9fc3RhcnQ6Iik7Ci12b2lkIF9fbWFpbiAodm9pZCk7Ci12b2lkIF9fbWFpbiAodm9p
ZCkge30KLWludCBtYWluICh2b2lkKTsKLSAgICBdKV0pCiBncnViX1BST0dfT0JKQ09QWV9BQlNP
TFVURQogZmkKIGdydWJfUFJPR19MRF9CVUlMRF9JRF9OT05FCi0tIAoyLjUzLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
