Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05CCCC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:38:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWBW-00031k-9g; Sun, 10 Dec 2023 21:38:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWBU-00031H-R0
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:38:16 -0500
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWBT-0005IQ-1F
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:38:16 -0500
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-58d3c5126e9so2081110eaf.1
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262293; x=1702867093; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=as497zFDu3iBn4zrrlp24F6rVSijdjafj36J7alC62E=;
 b=nGXMZ1QilZtCYMqWcoFTGb3DvIjmDMgCmuHeExwS1dVo/jWz7hVPGBciYlomr4Lnc+
 Q5m5BY9LKL7Hkgs3jevUnsNaqmE2Q/jpO8NnJn0KxIy36nPeCyfi/0jn3ko8RscEKYEL
 i5Za+pVG5msu95UhJvMzrIAy3jtKP3ZtpYBgDgQwDk3sxqWfPSDBYTNaz1jgYcXroN3s
 6qUvtH1jHxr0Gxkqp/1LRYwn7HZPmgcSIpY4Cw5JGbrSexuujUIp7ae/TR2+eGtF5OwZ
 y7iWRduBqp5iODdIKDM9Ych9/wbOViZ0eeYkvwPKpqju9Ks19w3oNtoqgVNB6IQ1OEcs
 bVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262293; x=1702867093;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=as497zFDu3iBn4zrrlp24F6rVSijdjafj36J7alC62E=;
 b=vSU3cIPxuM4DXrZv+sptMWdMFFWQKOsDGo8PIgCQsMhhmNQkhm83bVJtHG8acAqFpp
 Zq5BU7UUL0BsczUhWykGu3JQbA4AgFV82omrX9MGG6F0t6f3ZH2popGMStZlrae8UgVJ
 RHx+zOqW6ab/GhcX2eVSG7Ek9KdOAS8bBBeujt1DK3HcFxY5VEBV9pwWcay84Jng38ki
 uEsvYF+LKRrpul+sSop018U42N8T/5UMvvJKMMua9JtK5dok67bZmleL5pVc3R1KXkQo
 Su6oV+w+fD4jCjMKDyzJhF+JaxtXe4yQdjSvPVBiThQu5ghqgsSfiFYHmWSLxgiFCMOE
 MLtA==
X-Gm-Message-State: AOJu0Yxl3yPpMzuKHxlRyZtb8DflPox0Ncg+EcvZht6EvLcm1I33VoOB
 +TR8KmLb0MVqm5p4fG/ZXmIgv/joZDoQpmPexVj65NZ/9m4cItti
X-Google-Smtp-Source: AGHT+IEWNYKJIUsGD14FZItzGbh54hmzeY4g/+xm/LhAjQc1TO2vATcg59WAqNmT+/9ULIdrsL1T6hiWtEFhk0gc/Ts=
X-Received: by 2002:a05:6358:7045:b0:170:17eb:1e5 with SMTP id
 5-20020a056358704500b0017017eb01e5mr1205894rwp.40.1702262292974; Sun, 10 Dec
 2023 18:38:12 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:38:00 +0100
Message-ID: <CAEaD8JNs=gZyfJgBxrGGa+NuKEVbV=3M6kTPzing5pKyCpNXGg@mail.gmail.com>
Subject: [PATCH 01/14] loader/bsd: Fix loading after unaligned module
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000004ab9d2060c32d30d"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2c;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc2c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000004ab9d2060c32d30d
Content-Type: text/plain; charset="UTF-8"

Current code implicitly assumes that aligning chunk_size + *kern_end is
the same as aligning on curload which is not the case because
chunk_size starts at zero even if *kern_end is unaligned and ALIGN_PAGE
moved curload to an aligned position but not *kern_end + chunk_size

This fixes booting of FreeBSD with zfs module.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--0000000000004ab9d2060c32d30d
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-loader-bsd-Fix-loading-after-unaligned-module.patch"
Content-Disposition: attachment; 
	filename="0001-loader-bsd-Fix-loading-after-unaligned-module.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b0bna0>
X-Attachment-Id: f_lq0b0bna0

RnJvbSA2MzYzYWYyNzg1NGJjZmM3NzQwZWYzYmRlZTU3MDcxMTFkNWQxOWE5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxMCBKdWwgMjAyMyAxNzoxNzozNSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDEvMTRdIGxvYWRlci9ic2Q6IEZpeCBsb2FkaW5nIGFmdGVyIHVuYWxpZ25lZCBtb2R1bGUKCkN1
cnJlbnQgY29kZSBpbXBsaWNpdGx5IGFzc3VtZXMgdGhhdCBhbGlnbmluZyBjaHVua19zaXplICsg
Kmtlcm5fZW5kIGlzCnRoZSBzYW1lIGFzIGFsaWduaW5nIG9uIGN1cmxvYWQgd2hpY2ggaXMgbm90
IHRoZSBjYXNlIGJlY2F1c2UKY2h1bmtfc2l6ZSBzdGFydHMgYXQgemVybyBldmVuIGlmICprZXJu
X2VuZCBpcyB1bmFsaWduZWQgYW5kIEFMSUdOX1BBR0UKbW92ZWQgY3VybG9hZCB0byBhbiBhbGln
bmVkIHBvc2l0aW9uIGJ1dCBub3QgKmtlcm5fZW5kICsgY2h1bmtfc2l6ZQoKVGhpcyBmaXhlcyBi
b290aW5nIG9mIEZyZWVCU0Qgd2l0aCB6ZnMgbW9kdWxlLgoKU2lnbmVkLW9mZi1ieTogVmxhZGlt
aXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L2JzZFhYLmMgfCAyMCArKysrKysrKysrKystLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEy
IGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xv
YWRlci9pMzg2L2JzZFhYLmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkWFguYwppbmRleCAw
OWQ5MDlmMWIuLmQzZGU4YTI5YiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2Jz
ZFhYLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZFhYLmMKQEAgLTg4LDEwICs4OCw5
IEBAIFNVRkZJWCAoZ3J1Yl9mcmVlYnNkX2xvYWRfZWxmbW9kdWxlX29iaikgKHN0cnVjdCBncnVi
X3JlbG9jYXRvciAqcmVsb2NhdG9yLAogICBFbGZfU2hudW0gc2hudW07CiAgIGdydWJfYWRkcl90
IGN1cmxvYWQsIG1vZHVsZTsKICAgZ3J1Yl9lcnJfdCBlcnI7Ci0gIGdydWJfc2l6ZV90IGNodW5r
X3NpemUgPSAwOwogICB2b2lkICpjaHVua19zcmM7CiAKLSAgY3VybG9hZCA9IG1vZHVsZSA9IEFM
SUdOX1BBR0UgKCprZXJuX2VuZCk7CisgIG1vZHVsZSA9IEFMSUdOX1BBR0UgKCprZXJuX2VuZCk7
CiAKICAgZXJyID0gcmVhZF9oZWFkZXJzIChmaWxlLCBhcmd2WzBdLCAmZSwgJnNoZHIpOwogICBp
ZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCkBAIC0xMDEsNiArMTAwLDggQEAgU1VGRklYIChncnVi
X2ZyZWVic2RfbG9hZF9lbGZtb2R1bGVfb2JqKSAoc3RydWN0IGdydWJfcmVsb2NhdG9yICpyZWxv
Y2F0b3IsCiAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKICAgICBnb3RvIG91dDsKIAorICBj
dXJsb2FkID0gbW9kdWxlOworCiAgIGZvciAocyA9IHNoZHI7IHMgPCAoRWxmX1NoZHIgKikgKChn
cnViX3VpbnQ4X3QgKikgc2hkciArIHNobnVtICogZS5lX3NoZW50c2l6ZSk7CiAgICAgICAgcyA9
IChFbGZfU2hkciAqKSAoKGdydWJfdWludDhfdCAqKSBzICsgZS5lX3NoZW50c2l6ZSkpCiAgICAg
ewpAQCAtMTA4LDIxICsxMDksMjQgQEAgU1VGRklYIChncnViX2ZyZWVic2RfbG9hZF9lbGZtb2R1
bGVfb2JqKSAoc3RydWN0IGdydWJfcmVsb2NhdG9yICpyZWxvY2F0b3IsCiAJY29udGludWU7CiAK
ICAgICAgIGlmIChzLT5zaF9hZGRyYWxpZ24pCi0JY2h1bmtfc2l6ZSA9IEFMSUdOX1VQIChjaHVu
a19zaXplICsgKmtlcm5fZW5kLCBzLT5zaF9hZGRyYWxpZ24pCi0JICAtICprZXJuX2VuZDsKKwlj
dXJsb2FkID0gQUxJR05fVVAgKGN1cmxvYWQsIHMtPnNoX2FkZHJhbGlnbik7CiAKLSAgICAgIGNo
dW5rX3NpemUgKz0gcy0+c2hfc2l6ZTsKKyAgICAgIGN1cmxvYWQgKz0gcy0+c2hfc2l6ZTsKICAg
ICB9CiAKKyAgKmtlcm5fZW5kID0gQUxJR05fUEFHRSAoY3VybG9hZCk7CisKICAgewogICAgIGdy
dWJfcmVsb2NhdG9yX2NodW5rX3QgY2g7CiAgICAgZXJyID0gZ3J1Yl9yZWxvY2F0b3JfYWxsb2Nf
Y2h1bmtfYWRkciAocmVsb2NhdG9yLCAmY2gsCi0JCQkJCSAgIG1vZHVsZSwgY2h1bmtfc2l6ZSk7
CisJCQkJCSAgIG1vZHVsZSwgY3VybG9hZCAtIG1vZHVsZSk7CiAgICAgaWYgKGVyciAhPSBHUlVC
X0VSUl9OT05FKQogICAgICAgZ290byBvdXQ7CiAgICAgY2h1bmtfc3JjID0gZ2V0X3ZpcnR1YWxf
Y3VycmVudF9hZGRyZXNzIChjaCk7CiAgIH0KIAorICBjdXJsb2FkID0gbW9kdWxlOworCiAgIGZv
ciAocyA9IHNoZHI7IHMgPCAoRWxmX1NoZHIgKikgKChncnViX3VpbnQ4X3QgKikgc2hkciArIHNo
bnVtICogZS5lX3NoZW50c2l6ZSk7CiAgICAgICAgcyA9IChFbGZfU2hkciAqKSAoKGdydWJfdWlu
dDhfdCAqKSBzICsgZS5lX3NoZW50c2l6ZSkpCiAgICAgewpAQCAtMTQxLDEzICsxNDUsMTMgQEAg
U1VGRklYIChncnViX2ZyZWVic2RfbG9hZF9lbGZtb2R1bGVfb2JqKSAoc3RydWN0IGdydWJfcmVs
b2NhdG9yICpyZWxvY2F0b3IsCiAJewogCWRlZmF1bHQ6CiAJY2FzZSBTSFRfUFJPR0JJVFM6Ci0J
ICBlcnIgPSBsb2FkIChmaWxlLCBhcmd2WzBdLCAoZ3J1Yl91aW50OF90ICopIGNodW5rX3NyYyAr
IGN1cmxvYWQgLSAqa2Vybl9lbmQsCisJICBlcnIgPSBsb2FkIChmaWxlLCBhcmd2WzBdLCAoZ3J1
Yl91aW50OF90ICopIGNodW5rX3NyYyArIGN1cmxvYWQgLSBtb2R1bGUsCiAJCSAgICAgIHMtPnNo
X29mZnNldCwgcy0+c2hfc2l6ZSk7CiAJICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCiAJICAg
IGdvdG8gb3V0OwogCSAgYnJlYWs7CiAJY2FzZSBTSFRfTk9CSVRTOgotCSAgZ3J1Yl9tZW1zZXQg
KChncnViX3VpbnQ4X3QgKikgY2h1bmtfc3JjICsgY3VybG9hZCAtICprZXJuX2VuZCwgMCwKKwkg
IGdydWJfbWVtc2V0ICgoZ3J1Yl91aW50OF90ICopIGNodW5rX3NyYyArIGN1cmxvYWQgLSBtb2R1
bGUsIDAsCiAJCSAgICAgICBzLT5zaF9zaXplKTsKIAkgIGJyZWFrOwogCX0KLS0gCjIuMzkuMgoK
--0000000000004ab9d2060c32d30d
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000004ab9d2060c32d30d--

