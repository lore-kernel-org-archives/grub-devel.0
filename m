Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A352EDEBFF
	for <grub-devel@archiver.kernel.org>; Wed,  4 Mar 2026 02:42:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxcBR-0006bj-H2; Tue, 03 Mar 2026 21:41:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBQ-0006bb-MM
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:56 -0500
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxcBO-0003dh-Tw
 for grub-devel@gnu.org; Tue, 03 Mar 2026 21:41:56 -0500
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-5069ad750b7so55231271cf.2
 for <grub-devel@gnu.org>; Tue, 03 Mar 2026 18:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772592114; x=1773196914; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=CTg240YUCAtjnffPILob5/xfKSxRFqLGXVJHnDYLUw4=;
 b=LJtmjAfaAJY06Se4jSEsf/70IxbvJ+KRyjSmuk6pmKMWWE3WN5V5ARWveXmOj2ibZy
 si0y9ougK26mZVr3Ty9tU7MaPPSmEeGUfszyEr2Nm1ZhcbYTVt9wS9glDoTd1YmyFf78
 4U+JPahsGtZHHNp+qAZLCTwbj8WtTbpV+KXuAwFvg0o2AFyVa9ODAeueKHUzcJrGyWpd
 L/d6nMFZaOeRRKbvs0/0uW38OvbX6o041zb/a10VSlHffWtWtDFb530krnRQ+IZJHJN9
 3ePqt6M2bPg4miOh/xAh+SL+9AOPTMIigEIUItOiYSbMryWtdJIEjMv2GPUH5cYFSic2
 xTrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772592114; x=1773196914;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=CTg240YUCAtjnffPILob5/xfKSxRFqLGXVJHnDYLUw4=;
 b=XlELC27S6bJsfBOLhwvTe/wKAVwWNzuy3lpXvZ2odr9A9CSGeOcuTIjuenq5aIEKJR
 xn5HOsPl0euRecZhdeI0HBAlB4RyyRWQjNaqt90qf6hk/YxWmI/uvdZ6iMTJKEWN0ALy
 cS9FllgwDGQ3CKA/jiV1cxdYoxeoVIL4sYGPTRi7NezIYqTUv0KSvHiA6hd/jCiDXnLC
 fOIaOVuOBytqp6zJIC+BJg6tgciq/bao21G2YT7ioPuh+a3e2tPYxxbZNy/uJTHFYDVW
 v6vVC+ezo7Nx/fBEUcDBudn3JPTrhetijEKGeJ7tQLnlmA54qiGdhfBgv7D+uY8cNuWF
 9b+g==
X-Gm-Message-State: AOJu0YwWCewnIAaZrsxeiC/5H2/2qqDs6tl/axE/ptcFR+Aj83TX3ecp
 HAsFAHhMbc12o40JlK/pSBdRshJjE2wYrZyx/aoh5t6yErkNVDOHI0QjozxKxQ==
X-Gm-Gg: ATEYQzw1RVYzEtkgqPiLm9oNSOdy/EU//wu3bXMPt7qUDIURxiU5g9GdAuWkh/mC4i7
 osl+e8hn4ZOWRxI2iUUV8gx2iBK+ZpPgd48L+XIK5fbSMkfUdBs2SsmrqrWTa1tRI7lZqSK0sn3
 t+tQoVxG8ARswvUvdnsy+gSINhkqg2RRKZXSQ3XIsoX15j9Dc6lcLSKXEX1qG7Bx6B9wvyn3hGs
 20O3NCHJM3Li6QjOnldzK9lWy6LluqypolaO6yixSSZ2/FFOX4rPi2CkFRwUk1hW8MW1GZknZ/F
 WtOCq+75nwL0ZZeOXDrqIser6P3m4rvjwkmeVxfW2Z+wPKlQfFF+/FRnfq/vQY75LsgEwlmB+lC
 HG33++B+1RdwwdH6/Otn7RC6uGSH4ZuDmBN1CoKceK35ZI4cgIiGS6Fsd3Pb4TUHBKh8L9IGvtf
 oV4TwuvS6Kc0+KCaNX9j129Tt43SnI9W1UEbM=
X-Received: by 2002:a05:622a:190d:b0:502:9cf4:c275 with SMTP id
 d75a77b69052e-508db3912c5mr6696511cf.36.1772592113665; 
 Tue, 03 Mar 2026 18:41:53 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50744ad028esm145392461cf.25.2026.03.03.18.41.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2026 18:41:53 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, dkiper@net-space.pl,
 floppym@gentoo.org
Subject: [PATCH v4 7/9] configure.ac: Add --image-base check for non-i386
Date: Tue,  3 Mar 2026 21:41:19 -0500
Message-ID: <aac785356383593767b00e0f535a3ddb9aaf2b5b.1772591795.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1772591795.git.nvinson234@gmail.com>
References: <cover.1772591795.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=nvinson234@gmail.com; helo=mail-qt1-x835.google.com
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

Q29uZmlndXJlIGNoZWNrIGdydWJfUFJPR19PQkpDT1BZX0FCU09MVVRFIGlzIHJ1biBmb3IgYWxs
IG5vbi1BcHBsZQp0YXJnZXRzLiBXaXRoIGxkLmxsZC0yMSwgdGhlIGNoZWNrIGZhaWxzIGZvciBh
ZGRyZXNzZXMgYmVsb3cgaW1hZ2UgYmFzZQphZGRyZXNzICh3aGljaCBsZC5sbGQtMjEgYXNzdW1l
cyBpcyAweDIwMDAwMCkuCgpGaXggYnkgY2hlY2tpbmcgaWYgbGlua2VyIHN1cHBvcnQgLS1pbWFn
ZS1iYXNlIGZsYWcsIGFuZCBpZiBpdCBkb2VzLAppbmNsdWRlICItLWltYWdlLWJhc2UgMCIgdG8g
VEFSR0VUX0lNR19CQVNFX0xET1BULgoKVGhlIEFYX0NIRUNLX0xJTktfRkxBRyBtYWNybyBoYXMg
YmVlbiBhZGRlZCB0byBhdm9pZCBhIGRlcGVuZGVuY3kgb24KYXV0b2NvbmYtYXJjaGl2ZS4KCk5v
dGU6IEkgdHJpZWQgdGhpcyBhcHByb2FjaCB3aXRoIGkzODYtcGMsIGJ1dCBJIGVuZGVkIHVwIHdp
dGggYSBncnViCmltYWdlIHRoYXQgZmFpbGVkIHRvIGJvb3QgY29ycmVjdGx5LgoKU2lnbmVkLW9m
Zi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KLS0tCiAuZ2l0aWdu
b3JlICAgICAgICAgICAgICAgfCAgMyArKy0KIGNvbmZpZ3VyZS5hYyAgICAgICAgICAgICB8IDEz
ICsrKysrKysrKy0KIG00L2F4X2NoZWNrX2xpbmtfZmxhZy5tNCB8IDUzICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysKIDMgZmlsZXMgY2hhbmdlZCwgNjcgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBtNC9heF9jaGVja19saW5r
X2ZsYWcubTQKCmRpZmYgLS1naXQgYS8uZ2l0aWdub3JlIGIvLmdpdGlnbm9yZQppbmRleCBkYjE2
Mjk1YWQuLmY2MWY0ODA1ZiAxMDA2NDQKLS0tIGEvLmdpdGlnbm9yZQorKysgYi8uZ2l0aWdub3Jl
CkBAIC0yMzgsNyArMjM4LDggQEAgd2lkdGhzcGVjLmJpbgogL2x6b2NvbXByZXNzX3Rlc3QKIC9s
dWtzMV90ZXN0CiAvbHVrczJfdGVzdAotL200LworL200LyoKKyEvbTQvYXhfY2hlY2tfbGlua19m
bGFnLm00CiAvbWluaXhmc190ZXN0CiAvbWlzc2luZwogL25ldGJvb3RfdGVzdApkaWZmIC0tZ2l0
IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGM5MjQ0MzFjNy4uMDYxNzY3YzM0
IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDcyLDcg
KzE0NzIsMTggQEAgZWxzZQogICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwtTicKICAgVEFSR0VU
X0lNR19MREZMQUdTX0FDPSctV2wsLU4nCiAgIGlmIHRlc3QgIngkdGFyZ2V0X2NwdS0kcGxhdGZv
cm0iICE9ICJ4aTM4Ni1wYyI7IHRoZW4KLSAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwt
VHRleHQiCisgICAgQVhfQ0hFQ0tfTElOS19GTEFHKFstV2wsLS1pbWFnZS1iYXNlLDBdLAorICAg
ICAgICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1pbWFnZS1iYXNlLDAgLVdsLC1UdGV4
dCJdLAorICAgICAgICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0Il0sCisgICAg
ICAgIFtdLAorICAgICAgICBbQUNfTEFOR19TT1VSQ0UoWworICAgIGFzbSAoIi5nbG9ibCBzdGFy
dDsgc3RhcnQ6Iik7CisgICAgYXNtICgiLmdsb2JsIF9zdGFydDsgX3N0YXJ0OiIpOworICAgIGFz
bSAoIi5nbG9ibCBfX3N0YXJ0OyBfX3N0YXJ0OiIpOworICAgIHZvaWQgX19tYWluICh2b2lkKTsK
KyAgICB2b2lkIF9fbWFpbiAodm9pZCkge30KKyAgICBpbnQgbWFpbiAodm9pZCk7CisgICAgICAg
IF0pXSkKICAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iLCIKICAgZWxzZQogICAg
IFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0tZGVmc3ltLF9ncnViX3RleHRfYmFzZSIKZGlm
ZiAtLWdpdCBhL200L2F4X2NoZWNrX2xpbmtfZmxhZy5tNCBiL200L2F4X2NoZWNrX2xpbmtfZmxh
Zy5tNApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjAzYTMwY2U0YwotLS0g
L2Rldi9udWxsCisrKyBiL200L2F4X2NoZWNrX2xpbmtfZmxhZy5tNApAQCAtMCwwICsxLDUzIEBA
CisjID09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PQorIyAgICBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJl
L2F1dG9jb25mLWFyY2hpdmUvYXhfY2hlY2tfbGlua19mbGFnLmh0bWwKKyMgPT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09CisjCisjIFNZTk9QU0lTCisjCisjICAgQVhfQ0hFQ0tfTElOS19GTEFHKEZMQUcsIFtB
Q1RJT04tU1VDQ0VTU10sIFtBQ1RJT04tRkFJTFVSRV0sIFtFWFRSQS1GTEFHU10sIFtJTlBVVF0p
CisjCisjIERFU0NSSVBUSU9OCisjCisjICAgQ2hlY2sgd2hldGhlciB0aGUgZ2l2ZW4gRkxBRyB3
b3JrcyB3aXRoIHRoZSBsaW5rZXIgb3IgZ2l2ZXMgYW4gZXJyb3IuCisjICAgKFdhcm5pbmdzLCBo
b3dldmVyLCBhcmUgaWdub3JlZCkKKyMKKyMgICBBQ1RJT04tU1VDQ0VTUy9BQ1RJT04tRkFJTFVS
RSBhcmUgc2hlbGwgY29tbWFuZHMgdG8gZXhlY3V0ZSBvbgorIyAgIHN1Y2Nlc3MvZmFpbHVyZS4K
KyMKKyMgICBJZiBFWFRSQS1GTEFHUyBpcyBkZWZpbmVkLCBpdCBpcyBhZGRlZCB0byB0aGUgbGlu
a2VyJ3MgZGVmYXVsdCBmbGFncworIyAgIHdoZW4gdGhlIGNoZWNrIGlzIGRvbmUuICBUaGUgY2hl
Y2sgaXMgdGh1cyBtYWRlIHdpdGggdGhlIGZsYWdzOiAiTERGTEFHUworIyAgIEVYVFJBLUZMQUdT
IEZMQUciLiAgVGhpcyBjYW4gZm9yIGV4YW1wbGUgYmUgdXNlZCB0byBmb3JjZSB0aGUgbGlua2Vy
IHRvCisjICAgaXNzdWUgYW4gZXJyb3Igd2hlbiBhIGJhZCBmbGFnIGlzIGdpdmVuLgorIworIyAg
IElOUFVUIGdpdmVzIGFuIGFsdGVybmF0aXZlIGlucHV0IHNvdXJjZSB0byBBQ19MSU5LX0lGRUxT
RS4KKyMKKyMgICBOT1RFOiBJbXBsZW1lbnRhdGlvbiBiYXNlZCBvbiBBWF9DRkxBR1NfR0NDX09Q
VElPTi4gUGxlYXNlIGtlZXAgdGhpcworIyAgIG1hY3JvIGluIHN5bmMgd2l0aCBBWF9DSEVDS197
UFJFUFJPQyxDT01QSUxFfV9GTEFHLgorIworIyBMSUNFTlNFCisjCisjICAgQ29weXJpZ2h0IChj
KSAyMDA4IEd1aWRvIFUuIERyYWhlaW0gPGd1aWRvZEBnbXguZGU+CisjICAgQ29weXJpZ2h0IChj
KSAyMDExIE1hYXJ0ZW4gQm9zbWFucyA8bWtib3NtYW5zQGdtYWlsLmNvbT4KKyMKKyMgICBDb3B5
aW5nIGFuZCBkaXN0cmlidXRpb24gb2YgdGhpcyBmaWxlLCB3aXRoIG9yIHdpdGhvdXQgbW9kaWZp
Y2F0aW9uLCBhcmUKKyMgICBwZXJtaXR0ZWQgaW4gYW55IG1lZGl1bSB3aXRob3V0IHJveWFsdHkg
cHJvdmlkZWQgdGhlIGNvcHlyaWdodCBub3RpY2UKKyMgICBhbmQgdGhpcyBub3RpY2UgYXJlIHBy
ZXNlcnZlZC4gIFRoaXMgZmlsZSBpcyBvZmZlcmVkIGFzLWlzLCB3aXRob3V0IGFueQorIyAgIHdh
cnJhbnR5LgorCisjc2VyaWFsIDYKKworQUNfREVGVU4oW0FYX0NIRUNLX0xJTktfRkxBR10sCitb
QUNfUFJFUkVRKDIuNjQpZG5sIGZvciBfQUNfTEFOR19QUkVGSVggYW5kIEFTX1ZBUl9JRgorQVNf
VkFSX1BVU0hERUYoW0NBQ0hFVkFSXSxbYXhfY3ZfY2hlY2tfbGRmbGFnc18kNF8kMV0pZG5sCitB
Q19DQUNIRV9DSEVDSyhbd2hldGhlciB0aGUgbGlua2VyIGFjY2VwdHMgJDFdLCBDQUNIRVZBUiwg
WworICBheF9jaGVja19zYXZlX2ZsYWdzPSRMREZMQUdTCisgIExERkxBR1M9IiRMREZMQUdTICQ0
ICQxIgorICBBQ19MSU5LX0lGRUxTRShbbTRfZGVmYXVsdChbJDVdLFtBQ19MQU5HX1BST0dSQU0o
KV0pXSwKKyAgICBbQVNfVkFSX1NFVChDQUNIRVZBUixbeWVzXSldLAorICAgIFtBU19WQVJfU0VU
KENBQ0hFVkFSLFtub10pXSkKKyAgTERGTEFHUz0kYXhfY2hlY2tfc2F2ZV9mbGFnc10pCitBU19W
QVJfSUYoQ0FDSEVWQVIseWVzLAorICBbbTRfZGVmYXVsdChbJDJdLCA6KV0sCisgIFttNF9kZWZh
dWx0KFskM10sIDopXSkKK0FTX1ZBUl9QT1BERUYoW0NBQ0hFVkFSXSlkbmwKK10pZG5sIEFYX0NI
RUNLX0xJTktfRkxBR1MKLS0gCjIuNTMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
