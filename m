Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDF38EF99EF
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46n-0007Cz-BI; Fri, 13 Feb 2026 20:06:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46k-0007CY-9q
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:02 -0500
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46i-0004Nr-SC
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:02 -0500
Received: by mail-qv1-xf34.google.com with SMTP id
 6a1803df08f44-896fb37d1f0so29244996d6.2
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031160; x=1771635960; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KAl9xJePGRDX+uJ+wkG8azHAzFQCoo5iL072DD9+c1c=;
 b=gL0D8PryJom0PoGKwCH4jeLn65hvu88P4A18HEMj8qF6eym5zS1WGrXrjpRvA5qYEd
 AEAuJzEogT0Z4rjAN1KKpfpg/goULs9d02Dr0zLSDr3/3Nxb8PPwwwItlL4VBZzvuvag
 hQl8RB2ixX0Srv8sTCL8tn4bv+Kdo8oPNNZdBOVs3CvAuyXUP3BImWSQLleZWjLbL6Za
 PoRJmbFzUIDGqdE6lXJd9vccSs3vdHdVlodXWhQeEz43oRBO3khSJmp94fkhDkS38Ckr
 h6COKcbB7UzN6LkoPbitnI4gajt6rBZxXWmBsHZYjfvGJwG4GIQ+ZboSN0SizNDmqtU0
 UoqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031160; x=1771635960;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=KAl9xJePGRDX+uJ+wkG8azHAzFQCoo5iL072DD9+c1c=;
 b=nBvqHY2YqySshwAGQve+22zP398PS4EfX08azc71dx7WSOf7uCOdLajEye2yyMPFJR
 OxoZDA/pnY0ybKHmuj3sejQlS9fXbQZwlFYgR/bSLir0i/xWV8hz+3+zolhUuKWbTEPe
 wb39YonujVUasxV7c32kdkFLYAbvdHugo7W4TfpJaOZo0MioUHmpYDZJn/e2/wsOCAhT
 7rvRGtBw9aBQQFodMJNcj0EzRxQKmM7khrkPC9Ewvui4TfqAs962svHuRcSzSM+bhYOs
 FrjMYqXTtEOCW1k2ZtEtyAO6/Mu53uaz3IZeDmEJZ04mlgUlMI9z5tR/TrhLwzoYmo3G
 jL6g==
X-Gm-Message-State: AOJu0Ywazj/1NqXg/pTi5xsZpYDAHe+U6W/BabtBgKe6tD5t49bXVftX
 gXFLbhCt9T8D6P4GnhVyJqQQKl3ALocoT48ws/4uIXaU+SMJN/P+x+FTeooRVA==
X-Gm-Gg: AZuq6aKdOoxqBDfTqJUbhgka5bwd/9Exl4ecv+Q2+Kl1fx/adYdwQmOiQTrqTKHD2dC
 TotpQny7Czn/A3FCKsfEu0myv6ve/61wtQG21S3taG5K1j5CpE+CM/a6N71GJP5RlyHzBSgjxcA
 18xDYQgxK6FWTdiMdCODrUVYxIDFFWiJjVC/htNSZQCpT/D+H4QsKPa28gBwWF1tQ5TO/dBmIcM
 Di4ZIdJEqJivdRpWd+F8BLXvSNSzduAy5gduTOFRht2SZO40DVLGNwMGEtcmMoaEXvkXnoo0Er5
 ZBXm3GUaM4ipJmCnWK/3O9rktQRoHBzgw9gPJU/bEdbF97vNXi+c19644QIKkEcLBsigU8Bao1J
 f1JxyILCjLzcu1DcTKp5R381BjU0UeXNq+Tui2QmLoRQJWD4Nd7R/mWAnNtdltzMHQP917SHvkH
 6S+wzwatg4jvWmqLoZrnwRdUfuFJ6MH2YU+CdoZ2T4TR+9+Q==
X-Received: by 2002:ad4:5bcd:0:b0:896:f47e:fd53 with SMTP id
 6a1803df08f44-8974030972amr22357126d6.17.1771031159736; 
 Fri, 13 Feb 2026 17:05:59 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 af79cd13be357-8cb3e56abfesm451045385a.42.2026.02.13.17.05.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:05:59 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 5/9] Revert "configure: Check linker for --image-base
 support"
Date: Fri, 13 Feb 2026 20:05:05 -0500
Message-ID: <5b8c0838fba01eb77d99d93624b580c73b456d6b.1771028573.git.nvinson234@gmail.com>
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
