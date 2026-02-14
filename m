Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F107EEF99EE
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46s-0007Em-Vu; Fri, 13 Feb 2026 20:06:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46q-0007Da-4S
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:08 -0500
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46m-0004Rd-Vc
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:07 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-8946e0884afso25351046d6.1
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031164; x=1771635964; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=G5HlRCoJEOpCkpFtdFhcJBRQnD6d36vwkmnRkdr23Zw=;
 b=eZ2N/VdzKgkMXuDWLCq4HTB/gkc+wlvMFu26Z3prt1wq8DhL6zi0278sV26D6A2Adh
 hhk0ShYBUd5e+Q1LntGLtwf5CaLZOHzhS35RpCIPbtrC2bKSoRRp/1WNHroPH0cVvl6h
 XJ883AExDJ1h6nvcfgFfn2ZeXeoDQbcxafILxerFKgiZsHz8NMSyJT4Ym3mnP4kpEDRc
 AtUZByA/R1LeQ0EUO2xKGoQTGFJAnDggzjk/VuSrdbmSo59iKe/zjfzZvWGXCf16phd7
 mc5BPmkBn/Mo+qcYgjKT/QACq7CnPsnOSSiICRF73XFtBnC1JpOZDdgUFwLC8zfOOqCw
 nmNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031164; x=1771635964;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=G5HlRCoJEOpCkpFtdFhcJBRQnD6d36vwkmnRkdr23Zw=;
 b=GU+f9ptH3v4N/mAQsU9wvyJ/+m5IbCl4CTQS4S0sGVGAvvg7awy6Gz2HTa9xQnlMTp
 Tm62bKNRx4KSHampmHblG5moA0025K+0EjkAbtmv0StDfSMFsRhXa7Oywk/sUU8TVarZ
 nZFEjb6ttqekjb17CW7aFVFNiy3dyvzr2BJYELGm8NLZ9gRUNWOrzARXInhgowuoHSe9
 XaR/YOZAZIzJIOEeWBYeMZv4GupuKtlsJ7eZ8sm3xgHoX0o6tTZiUw3MJTV64NIuJLmE
 RyyZdKD5nbYBT0bvChwZnwmTVKxecSoKGYxEQ8lTfhUBcbEGAG3mVhdyN37T9tLwfMFo
 MtWw==
X-Gm-Message-State: AOJu0Yy7VXxhcGhWboaJ7s9Tic/iayyiJln3YoJvK5n0rBgsvtzTvHNf
 fBr1s6E1EhT3WMMu5l+YbX+ovgAxbvAhV6gD12Feajmzw7LHiLUnY6zGFq8gSw==
X-Gm-Gg: AZuq6aLVjFsAvw8y2fyx9kN8za9Hq43HhEARyAo6OyR+wZEPDRzlz1gawQ0LilbHI4O
 DOpic02ha//xCkBssuDvHtezstrw/WVFe3kjCp3fB2XF0Y7nJA9j9Mdd+MNuN/EC2CaxYAEMyQB
 ElL5c9YbdNgaXM85hHx9WvxEtarQMrhK0GWIumdBDQwNr9vWV2JjIeZIkNa+pEpGhjKNELOswh1
 HCjOOgluOyOV6bzQsbi6SQII2WsYcER8pVIFMdFfCkofS7AAIwtQJ21hXRfZaDPG3O87DVxAd0C
 MDmGfCF8+i9e4lqu6S+XozRhR3LvVfxU8kcHoaXYNmE1PeqmD10OpVLlxl6hr6k4XyHAzwcmQat
 QhP9JV3dZ5PhhjKVP8WzlKYoZEhfGZI4glpbrGN7ahwP7tu/ZbuERhG0werLIxk0SaKad2k/5lq
 te75ZHho1RkeBXVGY8rU/focEPBFjKuKNJAj4=
X-Received: by 2002:a05:622a:1654:b0:4f4:d2c3:b236 with SMTP id
 d75a77b69052e-506b3fffed1mr20694951cf.47.1771031163796; 
 Fri, 13 Feb 2026 17:06:03 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-50684b94e9fsm72198831cf.24.2026.02.13.17.06.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:06:03 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 7/9] configure: drop -Ttext checks for i386-pc
Date: Fri, 13 Feb 2026 20:05:07 -0500
Message-ID: <ec924c9e768d0b23ac1efe733ea3a91b5be8cf33.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2c.google.com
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
Zi9pMzg2LWN5Z3dpbi1pbWcubGRzIgotICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRl
eHQiCisgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0KKyAgVEFSR0VUX0lNR19CQVNFX0xET1BUX0FS
R19TRVA9IiwiCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZWxzZQogICBUQVJHRVRfQVBQTEVfTElO
S0VSPTAKQEAgLTE0NjksNyArMTQ3MSwxNiBAQCBlbHNlCiAgIFRBUkdFVF9JTUdfTERTQ1JJUFQ9
CiAgIFRBUkdFVF9JTUdfTERGTEFHUz0nLVdsLC1OJwogICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9
Jy1XbCwtTicKLSAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0IgorICBpZiB0ZXN0
ICJ4JHRhcmdldF9jcHUtJHBsYXRmb3JtIiAhPSAieGkzODYtcGMiOyB0aGVuCisgICAgVEFSR0VU
X0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0IgorICAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVF9B
UkdfU0VQPSIsIgorICBlbHNlCisgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZz
eW0sX2dydWJfdGV4dF9iYXNlIgorICAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSI9
IgorICAgIFRBUkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtcGMt
a2VybmVsLmxkcyIKKyAgICBUQVJHRVRfSU1HX0xERkxBR1M9IiR7VEFSR0VUX0lNR19MREZMQUdT
fSAtV2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9IgorICAgIFRBUkdFVF9JTUdfTERGTEFHU19B
Qz0iLVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1wYy1rZXJuZWwubGRzIgorICBmaQogICBUQVJH
RVRfSU1HX0NGTEFHUz0KIGZpCiAKQEAgLTE4MDIsNyArMTgxMywxOCBAQCBpZiB0ZXN0ICJ4JHRh
cmdldF9jcHUiID0geGkzODY7IHRoZW4KICAgaWYgdGVzdCAiJHBsYXRmb3JtIiAhPSBlbXUgJiYg
dGVzdCAieCRUQVJHRVRfQVBQTEVfTElOS0VSIiAhPSB4MSA7IHRoZW4KICAgICBpZiB0ZXN0ICEg
LXogIiRUQVJHRVRfSU1HX0xEU0NSSVBUIjsgdGhlbgogICAgICAgIyBDaGVjayBzeW1ib2xzIHBy
b3ZpZGVkIGJ5IGxpbmtlciBzY3JpcHQuCi0gICAgICBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1u
b3N0ZGxpYiAke1RBUkdFVF9JTUdfTERGTEFHU19BQ30gJHtUQVJHRVRfSU1HX0JBU0VfTERPUFR9
LDB4ODAwMCIKKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHtUQVJHRVRfSU1HX0JBU0VfTERP
UFR9IgorICAgICAgY2FzZSAiJHRhcmdldF9pbWdfYmFzZV9sZCIgaW4KKyAgICAgICAgKl9ncnVi
X3RleHRfYmFzZSkKKyAgICAgICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19i
YXNlX2xkfT0iCisgICAgICAgIDs7CisgICAgICAgICopCisgICAgICAgICAgdGFyZ2V0X2ltZ19i
YXNlX2xkPSIke3RhcmdldF9pbWdfYmFzZV9sZH0sIgorICAgICAgICA7OworICAgICAgZXNhYwor
ICAgICAgdGFyZ2V0X2ltZ19iYXNlX2xkPSIke3RhcmdldF9pbWdfYmFzZV9sZH0weDgwMDAiCisg
ICAgICBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1ub3N0ZGxpYiAke1RBUkdFVF9JTUdfTERGTEFH
U19BQ30gJHt0YXJnZXRfaW1nX2Jhc2VfbGR9IgorICAgICAgdGFyZ2V0X2ltZ19iYXNlX2xkPSIi
CiAgICAgZmkKICAgICBncnViX0NIRUNLX0JTU19TVEFSVF9TWU1CT0wKICAgICBncnViX0NIRUNL
X0VORF9TWU1CT0wKQEAgLTI0MDQsNiArMjQyNiw3IEBAIEFDX1NVQlNUKFRBUkdFVF9DQ0FTRkxB
R1MpCiBBQ19TVUJTVChUQVJHRVRfSU1HX0xERkxBR1MpCiBBQ19TVUJTVChUQVJHRVRfSU1HX0NG
TEFHUykKIEFDX1NVQlNUKFRBUkdFVF9JTUdfQkFTRV9MRE9QVCkKK0FDX1NVQlNUKFRBUkdFVF9J
TUdfQkFTRV9MRE9QVF9BUkdfU0VQKQogQUNfU1VCU1QoVEFSR0VUX0FQUExFX0xJTktFUikKIAog
QUNfU1VCU1QoSE9TVF9DRkxBR1MpCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
