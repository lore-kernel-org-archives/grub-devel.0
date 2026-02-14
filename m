Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13458EF99EB
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46u-0007Ew-6h; Fri, 13 Feb 2026 20:06:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46r-0007EF-FH
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:09 -0500
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46p-0004TW-DG
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:06:09 -0500
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-8cb48234b08so90377085a.1
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031166; x=1771635966; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YMGXefXZ6666x3kBkCidM5oNJXD14DzFLt+QSHFqsxU=;
 b=QUReWGV3CZnUXB4JTJy88P+KgzhGmUETJICyiRrmAZtrcfZupw7E0UA8w+cYF4kOPe
 QufAlKwHJ0fWFEUJFNpW6wFTRXku1rGqR5f21dHerPQJiFKfEeiDwqZr1qxVVBsFNICE
 gNbrTGi71DGiEI/gBGvRQ/CB6iTbpxhG8gx9e0nA3+yBNjShXITzX2YC+eSZmeZn+uca
 ienbeLxSA0VduKZ+zMTEPuLGpKY0bWP/n+KJewDrl703+oYKqtwye61PMmaOQ7e4mqXX
 KxtFrQOi2rHsjOV7GAJmcvTOTeEeF0+e1VgBOaZw55vJ9Ci0r3Sz4Ofu/o1gxZY2iKsi
 3M7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031166; x=1771635966;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=YMGXefXZ6666x3kBkCidM5oNJXD14DzFLt+QSHFqsxU=;
 b=kY4c6VBar+v3Mv4soXo++sNiCkJoCRaGpOPYbxuZNIDaRkMAoKR8aEgc2so/s9Jgfg
 9kAElj357otr1mQuOQldftZOoZZGJDQqb220jBfrgpNAr+nlSYrpyMIgVnDnksaZDMZv
 OA8G5vyCuocVNjoXN+11wU6dsDnjo0RfKQj9J32wizyWNueDXiFqBeGwcjukL3Pco7u3
 MhUvGGiOVfTXmy1GbT2HvqjRDw+3PkxcLFVBERP8OUXXcNIejbPYI+zUbWwFZiProEPK
 Xabh/Io5DZqCPtfzmkGoP5it0P7ckN55xZn41VS7LqqF1OjAQtHOtgWHDfcZ0WxQefYv
 veug==
X-Gm-Message-State: AOJu0YwOpMcrss/JQzyevhVKm6ICnoFbE8eaRJGKJc4085FArEz6HdvA
 PSSyXYwQkNhACSKlM0s/OHziPPEzaoObjqgctEeyObAesV2Y5hiH+tM7LED0Vg==
X-Gm-Gg: AZuq6aJvOTyay4VxZwC2szBaILXLRE1LGI++GxrIDeWWtJC8/BdmTCGHjaJdwm21hGv
 n8WbDew0WLT0RbunSBKWxofmt8XnCFjqeErVLYbizBGBlbUIgqbB3gol5+1ywdMBR6MW0EQpBhv
 LV8eY1t5cXNKjREQ0xPcFLIfnGyVsrwmHDlhd3Tvw0zN+Q6Fe55pT2fuajNUvXtiXqz9dgYefhe
 OlCc8ymhN7yHfdOL8k6Tyw1xl8fib2jQ1umuuQZ+iHbLNIPGwi5PTVBuzZ6c50ioFHMwzdyWSQp
 i01529soh/n/buWGHS5OHRQl+6h9wUpe8jHwveCOBlrYGRurD5CVaWh+5DHtiXxF72QwPpgigL7
 Lr0Q73n/fgMuUu33t7uyaE86ZZi5N0LRmFO4nYDbkDH1s29Y3IPzhFRecakfy3ZH8ZcHdkQzusF
 eLvqNHp47O95R9StkWmP/Vz8d16BDxz51ksV0=
X-Received: by 2002:a05:622a:1894:b0:4ee:1dd0:5a47 with SMTP id
 d75a77b69052e-506b403c1f0mr22277501cf.76.1771031165909; 
 Fri, 13 Feb 2026 17:06:05 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 d75a77b69052e-506847d7bdesm85691441cf.6.2026.02.13.17.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:06:05 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 8/9] configure.ac: Add --image-base check for non-i386
Date: Fri, 13 Feb 2026 20:05:08 -0500
Message-ID: <e136939adddb8505c4f37050bff56e8731a5b7af.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x72e.google.com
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

VGhlIGNvbmZpZ3VyZSBjaGVjayBncnViX1BST0dfT0JKQ09QWV9BQlNPTFVURSBpcyBydW4gZm9y
IGFsbCBub24tQXBwbGUKdGFyZ2V0cy4gIFdpdGggbGQubGxkLTIxLCB0aGUgY2hlY2sgZmFpbHMg
Zm9yIGFkZHJlc3NlcyBiZWxvdyBpbWFnZSBiYXNlCmFkZHJlc3MgKHdoaWNoIGxkLmxsZC0yMSBh
c3N1bWVzIGlzIDB4MjAwMDAwKS4KCkZpeCBieSBjaGVja2luZyBpZiBsaW5rZXIgc3VwcG9ydHMg
dGhlIC0taW1hZ2UtYmFzZSBmbGFnLCBhbmQgaWYgaXQgZG9lcywKaW5jbHVkZSAiLS1pbWFnZS1i
YXNlIDAiIHRvIFRBUkdFVF9JTUdfQkFTRV9MRE9QVC4KClRoZSBBWF9DSEVDS19MSU5LX0ZMQUcg
bWFjcm8gaGFzIGJlZW4gYWRkZWQgdG8gYXZvaWQgYSBkZXBlbmRlbmN5IG9uCmF1dG9jb25mLWFy
Y2hpdmUuCgpOb3RlOiBJIHRyaWVkIHRoaXMgYXBwcm9hY2ggd2l0aCBpMzg2LXBjLCBidXQgSSBl
bmRlZCB1cCB3aXRoIGEgZ3J1YgppbWFnZSB0aGF0IGZhaWxlZCB0byBib290IGNvcnJlY3RseS4K
ClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFpbC5jb20+Ci0t
LQogLmdpdGlnbm9yZSAgICAgICAgICAgICAgIHwgIDMgKystCiBjb25maWd1cmUuYWMgICAgICAg
ICAgICAgfCAxMyArKysrKysrKystCiBtNC9heF9jaGVja19saW5rX2ZsYWcubTQgfCA1MyArKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQsIDY3
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgbTQvYXhf
Y2hlY2tfbGlua19mbGFnLm00CgpkaWZmIC0tZ2l0IGEvLmdpdGlnbm9yZSBiLy5naXRpZ25vcmUK
aW5kZXggZGIxNjI5NWFkLi5mNjFmNDgwNWYgMTAwNjQ0Ci0tLSBhLy5naXRpZ25vcmUKKysrIGIv
LmdpdGlnbm9yZQpAQCAtMjM4LDcgKzIzOCw4IEBAIHdpZHRoc3BlYy5iaW4KIC9sem9jb21wcmVz
c190ZXN0CiAvbHVrczFfdGVzdAogL2x1a3MyX3Rlc3QKLS9tNC8KKy9tNC8qCishL200L2F4X2No
ZWNrX2xpbmtfZmxhZy5tNAogL21pbml4ZnNfdGVzdAogL21pc3NpbmcKIC9uZXRib290X3Rlc3QK
ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA0ZmViZDA4NGQu
Ljk0MjE4ZTAxNCAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpA
QCAtMTQ3Miw3ICsxNDcyLDE4IEBAIGVsc2UKICAgVEFSR0VUX0lNR19MREZMQUdTPSctV2wsLU4n
CiAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0nLVdsLC1OJwogICBpZiB0ZXN0ICJ4JHRhcmdldF9j
cHUtJHBsYXRmb3JtIiAhPSAieGkzODYtcGMiOyB0aGVuCi0gICAgVEFSR0VUX0lNR19CQVNFX0xE
T1BUPSItV2wsLVR0ZXh0IgorICAgIEFYX0NIRUNLX0xJTktfRkxBRyhbLVdsLC0taW1hZ2UtYmFz
ZSwwXSwKKyAgICAgICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0taW1hZ2UtYmFzZSww
IC1XbCwtVHRleHQiXSwKKyAgICAgICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC1UdGV4
dCJdLAorICAgICAgICBbXSwKKyAgICAgICAgW0FDX0xBTkdfU09VUkNFKFsKKyAgICBhc20gKCIu
Z2xvYmwgc3RhcnQ7IHN0YXJ0OiIpOworICAgIGFzbSAoIi5nbG9ibCBfc3RhcnQ7IF9zdGFydDoi
KTsKKyAgICBhc20gKCIuZ2xvYmwgX19zdGFydDsgX19zdGFydDoiKTsKKyAgICB2b2lkIF9fbWFp
biAodm9pZCk7CisgICAgdm9pZCBfX21haW4gKHZvaWQpIHt9CisgICAgaW50IG1haW4gKHZvaWQp
OworICAgICAgICBdKV0pCiAgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUX0FSR19TRVA9IiwiCiAg
IGVsc2UKICAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtLWRlZnN5bSxfZ3J1Yl90ZXh0
X2Jhc2UiCmRpZmYgLS1naXQgYS9tNC9heF9jaGVja19saW5rX2ZsYWcubTQgYi9tNC9heF9jaGVj
a19saW5rX2ZsYWcubTQKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4wM2Ez
MGNlNGMKLS0tIC9kZXYvbnVsbAorKysgYi9tNC9heF9jaGVja19saW5rX2ZsYWcubTQKQEAgLTAs
MCArMSw1MyBAQAorIyA9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KKyMgICAgaHR0cHM6Ly93d3cuZ251Lm9y
Zy9zb2Z0d2FyZS9hdXRvY29uZi1hcmNoaXZlL2F4X2NoZWNrX2xpbmtfZmxhZy5odG1sCisjID09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PQorIworIyBTWU5PUFNJUworIworIyAgIEFYX0NIRUNLX0xJTktfRkxB
RyhGTEFHLCBbQUNUSU9OLVNVQ0NFU1NdLCBbQUNUSU9OLUZBSUxVUkVdLCBbRVhUUkEtRkxBR1Nd
LCBbSU5QVVRdKQorIworIyBERVNDUklQVElPTgorIworIyAgIENoZWNrIHdoZXRoZXIgdGhlIGdp
dmVuIEZMQUcgd29ya3Mgd2l0aCB0aGUgbGlua2VyIG9yIGdpdmVzIGFuIGVycm9yLgorIyAgIChX
YXJuaW5ncywgaG93ZXZlciwgYXJlIGlnbm9yZWQpCisjCisjICAgQUNUSU9OLVNVQ0NFU1MvQUNU
SU9OLUZBSUxVUkUgYXJlIHNoZWxsIGNvbW1hbmRzIHRvIGV4ZWN1dGUgb24KKyMgICBzdWNjZXNz
L2ZhaWx1cmUuCisjCisjICAgSWYgRVhUUkEtRkxBR1MgaXMgZGVmaW5lZCwgaXQgaXMgYWRkZWQg
dG8gdGhlIGxpbmtlcidzIGRlZmF1bHQgZmxhZ3MKKyMgICB3aGVuIHRoZSBjaGVjayBpcyBkb25l
LiAgVGhlIGNoZWNrIGlzIHRodXMgbWFkZSB3aXRoIHRoZSBmbGFnczogIkxERkxBR1MKKyMgICBF
WFRSQS1GTEFHUyBGTEFHIi4gIFRoaXMgY2FuIGZvciBleGFtcGxlIGJlIHVzZWQgdG8gZm9yY2Ug
dGhlIGxpbmtlciB0bworIyAgIGlzc3VlIGFuIGVycm9yIHdoZW4gYSBiYWQgZmxhZyBpcyBnaXZl
bi4KKyMKKyMgICBJTlBVVCBnaXZlcyBhbiBhbHRlcm5hdGl2ZSBpbnB1dCBzb3VyY2UgdG8gQUNf
TElOS19JRkVMU0UuCisjCisjICAgTk9URTogSW1wbGVtZW50YXRpb24gYmFzZWQgb24gQVhfQ0ZM
QUdTX0dDQ19PUFRJT04uIFBsZWFzZSBrZWVwIHRoaXMKKyMgICBtYWNybyBpbiBzeW5jIHdpdGgg
QVhfQ0hFQ0tfe1BSRVBST0MsQ09NUElMRX1fRkxBRy4KKyMKKyMgTElDRU5TRQorIworIyAgIENv
cHlyaWdodCAoYykgMjAwOCBHdWlkbyBVLiBEcmFoZWltIDxndWlkb2RAZ214LmRlPgorIyAgIENv
cHlyaWdodCAoYykgMjAxMSBNYWFydGVuIEJvc21hbnMgPG1rYm9zbWFuc0BnbWFpbC5jb20+Cisj
CisjICAgQ29weWluZyBhbmQgZGlzdHJpYnV0aW9uIG9mIHRoaXMgZmlsZSwgd2l0aCBvciB3aXRo
b3V0IG1vZGlmaWNhdGlvbiwgYXJlCisjICAgcGVybWl0dGVkIGluIGFueSBtZWRpdW0gd2l0aG91
dCByb3lhbHR5IHByb3ZpZGVkIHRoZSBjb3B5cmlnaHQgbm90aWNlCisjICAgYW5kIHRoaXMgbm90
aWNlIGFyZSBwcmVzZXJ2ZWQuICBUaGlzIGZpbGUgaXMgb2ZmZXJlZCBhcy1pcywgd2l0aG91dCBh
bnkKKyMgICB3YXJyYW50eS4KKworI3NlcmlhbCA2CisKK0FDX0RFRlVOKFtBWF9DSEVDS19MSU5L
X0ZMQUddLAorW0FDX1BSRVJFUSgyLjY0KWRubCBmb3IgX0FDX0xBTkdfUFJFRklYIGFuZCBBU19W
QVJfSUYKK0FTX1ZBUl9QVVNIREVGKFtDQUNIRVZBUl0sW2F4X2N2X2NoZWNrX2xkZmxhZ3NfJDRf
JDFdKWRubAorQUNfQ0FDSEVfQ0hFQ0soW3doZXRoZXIgdGhlIGxpbmtlciBhY2NlcHRzICQxXSwg
Q0FDSEVWQVIsIFsKKyAgYXhfY2hlY2tfc2F2ZV9mbGFncz0kTERGTEFHUworICBMREZMQUdTPSIk
TERGTEFHUyAkNCAkMSIKKyAgQUNfTElOS19JRkVMU0UoW200X2RlZmF1bHQoWyQ1XSxbQUNfTEFO
R19QUk9HUkFNKCldKV0sCisgICAgW0FTX1ZBUl9TRVQoQ0FDSEVWQVIsW3llc10pXSwKKyAgICBb
QVNfVkFSX1NFVChDQUNIRVZBUixbbm9dKV0pCisgIExERkxBR1M9JGF4X2NoZWNrX3NhdmVfZmxh
Z3NdKQorQVNfVkFSX0lGKENBQ0hFVkFSLHllcywKKyAgW200X2RlZmF1bHQoWyQyXSwgOildLAor
ICBbbTRfZGVmYXVsdChbJDNdLCA6KV0pCitBU19WQVJfUE9QREVGKFtDQUNIRVZBUl0pZG5sCitd
KWRubCBBWF9DSEVDS19MSU5LX0ZMQUdTCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
