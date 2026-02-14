Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AF63EF99CA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:28:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr4S3-0004H2-RV; Fri, 13 Feb 2026 20:28:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr4S2-0004Gq-5V
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:28:02 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr4S0-0001Vr-FO
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:28:01 -0500
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-896fb37d1f0so29552806d6.2
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771032479; x=1771637279; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SkKjWFRFbYDkvqkhVCig6BmVlfhNX8LqtQiAPJwyc/E=;
 b=RoqDpYiAfxm0PYEyRFBORZitSoyCsiO6DfOHRdK1U09Cvanmw/jsPAe4ecE8SIgHra
 07x3WlHkzXqZa0btMsY3pYAuZaItiysXfaed+kgQCf6qxB7Gi//r7XzPVBWqob60Hjfn
 v0K7nCvAqyNgYrUZGNFYc5Jm75tFMxcCYSKXk/pAhLDJDdksb7HYWBpMZaShm8629Iir
 rgqoLTNdFpHBdj5hdL8PTltd5lEyfAZlHYc1Y2ADulsa6hqYwAacbYCGvck4WmH2dBaz
 Mmq745khTpjoVGSkco/a8lUKhsFaPzdAGCTvOb4xJdrLzbV12PMkFOyvtZ3epS5FIuoO
 4F3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771032479; x=1771637279;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=SkKjWFRFbYDkvqkhVCig6BmVlfhNX8LqtQiAPJwyc/E=;
 b=Xjh0hhw/b7hJefTDEa1zZqja+ESCS9TNsbfriHbaJvnSc4pHQJVr5ET2F+b70gDxKi
 T1cx0+t5YTS4v2E/dSi7dtAeef4LcG8lRgx5Sk3YbMgozBrGXNlRbCHXx6GJ+ElixNl7
 XQ9jkcWbbF4eBoSUReSPs7v5+7de3JPyDCYM83biceCL8+yyM8xFY0wsUx3L8CvI+m7t
 33y0kWHzjRqlKdpOgCLaHcv5rRQ3DueKL9NAIGUmikVqIbZ3pCLgRQ6OKQ+qL8fx3PrG
 BsNTR9t4kpuzGVOKOzzxCFnxlcGxexJucspLiURwKTOE95md23SYhUsZgJv0nie2OuM4
 Rlrw==
X-Gm-Message-State: AOJu0Yy58zv+znqbioL5vNSQQXbel/SgDgg9lf60EJUBN5Kk6c9kp+Qx
 L11cJp3OYeg+hoKdmluGEuI6ZQb7di735sJv0aiNRaksYQAmTFk3PE/A4A20ag==
X-Gm-Gg: AZuq6aJiGixK89F0Jznkz8hhp+Gh6tdWMvHie/GoA/oeTzk2khKVgNA4vw0Hdgcz/oh
 15ImwfrUy8zrxNN4xQG5l/zMOAG/M4XsdL+6qnimOPLGUjXNuwMB48txgTvYvGtd278fW9kQtQf
 pe3+u8DzSDKmV16sg5iNN5oeIRA9FWkTQoeX/oSYR3pL8YHtL76SHt4yEHG9of4cLB+aaS81/mu
 iwM8Bs8ObY8vicijsoRzzDFdts6+cU7ZZZA1zmsLiDW69Bh5+ACtOFiqNqynbht57F7wiz7Mxlw
 lJNLqMQtW9jtV0sRV6EoXV5M6/ulGfdorKM0w1v0zHzxQH4ULHKk20+luIwEJV+ojq6cpB/EwxH
 bmvtY9GGG+JQoxX6XpPm6PtqQJLVAP/wy+2BSaurPm6ZYv43AjMn94vdGzaanAg03vNEmY8NxqZ
 CyYzbiFB972Sq5a8ZzUnSxx72Eos9JDitNdBo=
X-Received: by 2002:a05:6214:124c:b0:892:670e:e60c with SMTP id
 6a1803df08f44-897404f930fmr23704306d6.68.1771032479051; 
 Fri, 13 Feb 2026 17:27:59 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cc90783sm74993146d6.12.2026.02.13.17.27.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:27:58 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 7/9] [corrected] configure: drop -Ttext checks for i386-pc
Date: Fri, 13 Feb 2026 20:27:52 -0500
Message-ID: <ec924c9e768d0b23ac1efe733ea3a91b5be8cf33.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf33.google.com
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
Message-ID: <20260214012752.mBINBpZ-cFpbLycOcV8vetcmOkEPp8IJXKRFB1EODlw@z>

VGhlIGkzODYtcGMgdGFyZ2V0IG5vdyB1c2VzIGEgbGlua2VyIHNjcmlwdCwgc28gLVR0ZXh0IGlz
IG5vIGxvbmdlcgpyZXF1aXJlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZp
bnNvbjIzNEBnbWFpbC5jb20+Ci0tLQogYWNpbmNsdWRlLm00IHwgMTMgKysrKysrKysrKysrLQog
Y29uZmlndXJlLmFjIHwgMjkgKysrKysrKysrKysrKysrKysrKysrKysrKystLS0KIDIgZmlsZXMg
Y2hhbmdlZCwgMzggaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9h
Y2luY2x1ZGUubTQgYi9hY2luY2x1ZGUubTQKaW5kZXggZmE3ODQwZjA5Li40NzhhYWI2ZDMgMTAw
NjQ0Ci0tLSBhL2FjaW5jbHVkZS5tNAorKysgYi9hY2luY2x1ZGUubTQKQEAgLTkzLDcgKzkzLDE4
IEBAIGVsc2UKIGZpCiBncnViX2N2X3Byb2dfb2JqY29weV9hYnNvbHV0ZT15ZXMKIGZvciBsaW5r
X2FkZHIgaW4gMHgyMDAwIDB4ODAwMCAweDdDMDA7IGRvCi0gIGlmIEFDX1RSWV9DT01NQU5EKFsk
e0NDLWNjfSAke1RBUkdFVF9DRkxBR1N9ICR7VEFSR0VUX0xERkxBR1N9IC1ub3N0ZGxpYiAke1RB
UkdFVF9JTUdfTERGTEFHU19BQ30gJHtUQVJHRVRfSU1HX0JBU0VfTERPUFR9LCRsaW5rX2FkZHIg
Y29uZnRlc3QubyAtbyBjb25mdGVzdC5leGVjXSk7IHRoZW4gOgorCisgIHRhcmdldF9pbWdfYmFz
ZV9sZD0iJHtUQVJHRVRfSU1HX0JBU0VfTERPUFR9IgorICBjYXNlICIkdGFyZ2V0X2ltZ19iYXNl
X2xkIiBpbgorICAgICpfZ3J1Yl90ZXh0X2Jhc2UpCisgICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9
IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfT0kbGlua19hZGRyIgorICAgIDs7CisgICAgKikKKyAgICAg
IHRhcmdldF9pbWdfYmFzZV9sZD0iJHt0YXJnZXRfaW1nX2Jhc2VfbGR9LCRsaW5rX2FkZHIiCisg
ICAgOzsKKyAgZXNhYworCisgIGlmIEFDX1RSWV9DT01NQU5EKFske0NDLWNjfSAke1RBUkdFVF9D
RkxBR1N9ICR7VEFSR0VUX0xERkxBR1N9IC1ub3N0ZGxpYiAke1RBUkdFVF9JTUdfTERGTEFHU19B
Q30gJHt0YXJnZXRfaW1nX2Jhc2VfbGR9IGNvbmZ0ZXN0Lm8gLW8gY29uZnRlc3QuZXhlY10pOyB0
aGVuIDoKICAgZWxzZQogICAgIEFDX01TR19FUlJPUihbJHtDQy1jY30gY2Fubm90IGxpbmsgYXQg
YWRkcmVzcyAkbGlua19hZGRyXSkKICAgZmkKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2Nv
bmZpZ3VyZS5hYwppbmRleCAzMTA2YmIxMWQuLjRmZWJkMDg0ZCAxMDA2NDQKLS0tIGEvY29uZmln
dXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTQ1NCw2ICsxNDU0LDcgQEAgaWYgdGVzdCB4
JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geC1hcmNoLGkzODYgfHwgdGVzdCB4JGdy
dWJfY3ZfdGFyZ2V0X2MKICAgIFRBUkdFVF9JTUdfTERGTEFHUz0nLW5vc3RkbGliIC1zdGF0aWMg
LVdsLC1wcmVsb2FkIC1XbCwtc2VnYWxpZ24sMjAnCiAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9
Jy1ub3N0ZGxpYiAtc3RhdGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2FsaWduLDIwJwogICAgVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLWltYWdlX2Jhc2UiCisgICBUQVJHRVRfSU1HX0JBU0Vf
TERPUFRfQVJHX1NFUD0iLCIKICAgIFRBUkdFVF9MREZMQUdTX09MRE1BR0lDPSIiCiBlbGlmIHRl
c3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkzODZwZSB8fCB0ZXN0IHgk
Z3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGVwIDsgdGhlbgogICBUQVJH
RVRfQVBQTEVfTElOS0VSPTAKQEAgLTE0NjEsNyArMTQ2Miw4IEBAIGVsaWYgdGVzdCB4JGdydWJf
Y3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geC1taTM4NnBlIHx8IHRlc3QgeCRncnViX2N2X3Rh
cmdldF9jCiAgIFRBUkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYt
Y3lnd2luLWltZy5sZHMiCiAgIFRBUkdFVF9JTUdfTERGTEFHUz0iLVdsLC1UJHtUQVJHRVRfSU1H
X0xEU0NSSVBUfSIKICAgVEFSR0VUX0lNR19MREZMQUdTX0FDPSItV2wsLVQke3NyY2Rpcn0vY29u
Zi9pMzg2LWN5Z3dpbi1pbWcubGRzIgogICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRl
eHQiCisgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSIsIgogICBUQVJHRVRfSU1HX0NG
TEFHUz0KIGVsc2UKICAgVEFSR0VUX0FQUExFX0xJTktFUj0wCkBAIC0xNDY5LDcgKzE0NzEsMTYg
QEAgZWxzZQogICBUQVJHRVRfSU1HX0xEU0NSSVBUPQogICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1X
bCwtTicKICAgVEFSR0VUX0lNR19MREZMQUdTX0FDPSctV2wsLU4nCi0gIFRBUkdFVF9JTUdfQkFT
RV9MRE9QVD0iLVdsLC1UdGV4dCIKKyAgaWYgdGVzdCAieCR0YXJnZXRfY3B1LSRwbGF0Zm9ybSIg
IT0gInhpMzg2LXBjIjsgdGhlbgorICAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4
dCIKKyAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iLCIKKyAgZWxzZQorICAgIFRB
UkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0tZGVmc3ltLF9ncnViX3RleHRfYmFzZSIKKyAgICBU
QVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iPSIKKyAgICBUQVJHRVRfSU1HX0xEU0NSSVBU
PSckKHRvcF9zcmNkaXIpJyIvY29uZi9pMzg2LXBjLWtlcm5lbC5sZHMiCisgICAgVEFSR0VUX0lN
R19MREZMQUdTPSIke1RBUkdFVF9JTUdfTERGTEFHU30gLVdsLC1UJHtUQVJHRVRfSU1HX0xEU0NS
SVBUfSIKKyAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Ii1XbCwtVCR7c3JjZGlyfS9jb25mL2kz
ODYtcGMta2VybmVsLmxkcyIKKyAgZmkKICAgVEFSR0VUX0lNR19DRkxBR1M9CiBmaQogCkBAIC0x
ODAyLDcgKzE4MTMsMTggQEAgaWYgdGVzdCAieCR0YXJnZXRfY3B1IiA9IHhpMzg2OyB0aGVuCiAg
IGlmIHRlc3QgIiRwbGF0Zm9ybSIgIT0gZW11ICYmIHRlc3QgIngkVEFSR0VUX0FQUExFX0xJTktF
UiIgIT0geDEgOyB0aGVuCiAgICAgaWYgdGVzdCAhIC16ICIkVEFSR0VUX0lNR19MRFNDUklQVCI7
IHRoZW4KICAgICAgICMgQ2hlY2sgc3ltYm9scyBwcm92aWRlZCBieSBsaW5rZXIgc2NyaXB0Lgot
ICAgICAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxB
R1NfQUN9ICR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSwweDgwMDAiCisgICAgICB0YXJnZXRfaW1n
X2Jhc2VfbGQ9IiR7VEFSR0VUX0lNR19CQVNFX0xET1BUfSIKKyAgICAgIGNhc2UgIiR0YXJnZXRf
aW1nX2Jhc2VfbGQiIGluCisgICAgICAgICpfZ3J1Yl90ZXh0X2Jhc2UpCisgICAgICAgICAgdGFy
Z2V0X2ltZ19iYXNlX2xkPSIke3RhcmdldF9pbWdfYmFzZV9sZH09IgorICAgICAgICA7OworICAg
ICAgICAqKQorICAgICAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHt0YXJnZXRfaW1nX2Jhc2Vf
bGR9LCIKKyAgICAgICAgOzsKKyAgICAgIGVzYWMKKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0i
JHt0YXJnZXRfaW1nX2Jhc2VfbGR9MHg4MDAwIgorICAgICAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFH
UyAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1NfQUN9ICR7dGFyZ2V0X2ltZ19iYXNlX2xk
fSIKKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iIgogICAgIGZpCiAgICAgZ3J1Yl9DSEVDS19C
U1NfU1RBUlRfU1lNQk9MCiAgICAgZ3J1Yl9DSEVDS19FTkRfU1lNQk9MCkBAIC0yNDA0LDYgKzI0
MjYsNyBAQCBBQ19TVUJTVChUQVJHRVRfQ0NBU0ZMQUdTKQogQUNfU1VCU1QoVEFSR0VUX0lNR19M
REZMQUdTKQogQUNfU1VCU1QoVEFSR0VUX0lNR19DRkxBR1MpCiBBQ19TVUJTVChUQVJHRVRfSU1H
X0JBU0VfTERPUFQpCitBQ19TVUJTVChUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUCkKIEFD
X1NVQlNUKFRBUkdFVF9BUFBMRV9MSU5LRVIpCiAKIEFDX1NVQlNUKEhPU1RfQ0ZMQUdTKQotLSAK
Mi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
