Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8269C7EE2A
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 13:43:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUQP5-0004jo-VD; Wed, 25 Jun 2025 09:43:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQP1-0004iR-PJ
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:03 -0400
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUQOy-0001Fo-BV
 for grub-devel@gnu.org; Wed, 25 Jun 2025 09:43:03 -0400
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-adfb562266cso319847966b.0
 for <grub-devel@gnu.org>; Wed, 25 Jun 2025 06:42:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750858978; x=1751463778; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eJDFkN9e6iCIFmy7VPKGaPIJyIKudXnLpKHTwLXqmDQ=;
 b=SRMcBlYoSPXRWP737Dh6DAXWktXDT6bLHMElD2SyWyycttJhnt4j+AetB1w/Y6si9b
 je0aLpHCm+CsQ/tmwNrSCTy97OWXaEbkh9WNDKs60BT08HwKA7MJ9dIgp+WAeQVMJXID
 F4jZ7he1eRLmlcZRq9J+4VmxaNu2wNkhBXluU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750858978; x=1751463778;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=eJDFkN9e6iCIFmy7VPKGaPIJyIKudXnLpKHTwLXqmDQ=;
 b=tNrqCNP3NokEy0JEOKU8r7c9HWNWYCTcCowOI5WkfryiNy1GxVTDM+d6A5xbdKXTc/
 IqZtqjAthpMn1kK1YaDBCFW2wcklYdYP7B8Ip+VhCTjIz6R9hG0aAXoM9+wlMy6cTPt/
 YW8/c67AeARxkxLkQW7LD9SWh4kHu6Ft++Xs97Y60Q5cV0RRQLD86Y7RhYPNLQcaqgrH
 0drBeUlUSc+QoWZMnVgGbRGokEv0kBpX733irNUP5KXZC5jxuvB+/48MDU1/KmryWRbF
 UqlUZplhIX5NdKE7ksrjct19EeMASikJ41JP/hoRdvN2Xc+mZbPeJJ4D51rWQyvFwA6p
 v7aA==
X-Gm-Message-State: AOJu0Ywp26JLp01cMeIMEDiSCz79a9DmEoSUbMqq9tzc6MIkU1kVUVqq
 VvSB0ayLzJF0CjfQkwXzvQRA+rB97+NZG0NQdzdHkw62iilgGuvFSglNH+kQZ9finPpHHrpQT9N
 KX3C1ZTc=
X-Gm-Gg: ASbGncsBbESc5803J0BRrLXAUmDleJaFc52l2xRfRqpFWIbEymY1BOaVJfzwEV/6o2d
 Vma16HpTEHv/Uf8SKaTN2mt8KAAJxQrV2yrhT3ai3hCtBReGH0IRGnjgdnj7HieLplOHbAlGrAP
 QviDg67yjlx1md/DLLGnCOHBYSGmYdpZdzGQNYKgs/NPd8BckaTHItXQMbJNGvLIl5hqtxBkTE0
 lnswSOFDlWTz0/T9O0pqh7YxRM1eNrIg7tESTHHRn0CkpEs6kWjSK1+RrALy8XDTunE8jLfHmPT
 ju6NbDLIePqsfcX2cA3BpKi3ZircKTvZo9QdoVBBv5mGZYfej2e1W/8Du/1HZuJgpbNf5m5ynRZ
 Jn38q1bK+ePB3IXYOVIXFc7Jd4A==
X-Google-Smtp-Source: AGHT+IFJvq1Yu8Nu2vZiaOWpYw4zQJPh8dwMzRNxsK8ebCR92c2I6qvVBguYuRqXMRajAte77p7FKg==
X-Received: by 2002:a17:906:1701:b0:ad8:8621:9268 with SMTP id
 a640c23a62f3a-ae0befbf61emr258896866b.59.1750858978058; 
 Wed, 25 Jun 2025 06:42:58 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-60c2f4682e0sm2595047a12.46.2025.06.25.06.42.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Jun 2025 06:42:57 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4 1/6] loader/efi/linux: Remove useless assignment
Date: Wed, 25 Jun 2025 14:42:38 +0100
Message-ID: <20250625134245.36800-2-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625134245.36800-1-frediano.ziglio@cloud.com>
References: <20250625134245.36800-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SWYgdGhlIGZvbGxvd2luZyBhbGxvY2F0aW9uIGZhaWxzIHRoaXMgd291bGQgbGVhdmUgImxvYWRf
b3B0aW9ucyIKTlVMTCB3aGlsZSAibG9hZF9vcHRpb25zX3NpemUiIG5vdCB2YWxpZC4KSWYgdGhl
IGFsbG9jYXRpb24gc3VjY2VlZCAibG9hZF9vcHRpb25zX3NpemUiIGlzIG92ZXJ3cml0dGVuLgoK
U2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29t
PgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPgotLS0KIGdy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAzICstLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDc4ZWEwN2Nh
OC4uYmEyNjhlY2NiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisr
KyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIyMyw4ICsyMjMsNyBAQCBncnVi
X2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdydWJfc2l6ZV90
IHNpemUsIGNoYXIgKmFyZ3MpCiAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRklSTVdB
UkUsICJtaXNzaW5nIGxvYWRlZF9pbWFnZSBwcm90byIpOwogICAgICAgZ290byB1bmxvYWQ7CiAg
ICAgfQotICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0gbGVuID0KLSAgICAoZ3J1
Yl9zdHJsZW4gKGFyZ3MpICsgMSkgKiBzaXplb2YgKGdydWJfZWZpX2NoYXIxNl90KTsKKyAgbGVu
ID0gKGdydWJfc3RybGVuIChhcmdzKSArIDEpICogc2l6ZW9mIChncnViX2VmaV9jaGFyMTZfdCk7
CiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zID0KICAgICBncnViX2VmaV9hbGxvY2F0ZV9h
bnlfcGFnZXMgKEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4pKTsKICAgaWYgKCFsb2FkZWRf
aW1hZ2UtPmxvYWRfb3B0aW9ucykKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
