Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95609D111B3
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:33:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7rZo-0006Kq-R2; Mon, 04 Nov 2024 02:32:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZg-0006FV-5s
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:32 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZd-0006Vq-3w
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:30 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-539f72c913aso6209922e87.1
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705547; x=1731310347; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Du5zH+DViRv0P+PqFXx7z7+7yBMCtyY8jkhhiBNSpCI=;
 b=UwyK9xfcoQ/iotwFNAdK5sslKJSHz9rF7qR/pwTTo8RigcGkRG3TboegJuqH3P5OeA
 gs6FJE4ygAMlQnrpXnExmEgz9VM67v9jEbvx27rdjM2Yhez+B/kWHOLc8U4NEotFuZGf
 e57vaLiAzUR2gON+gHOxkcvnSsgmsFefuPu6CRQpdwLtzJ0e0OpepCZ8OzaotpdAXfE1
 33ujyG/xmWCrEHVGFrKvmVu/2qQUyLxU1Kq1CG60xzdA1NDy7BNAz/xPWAJnpT4nhqu2
 QyJkZZUUkj12z3XNKMvhvek+f5efkrX+RDkAhte3nMvBZQskt4IUgzb6EkOFU+LplGJB
 INTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705547; x=1731310347;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Du5zH+DViRv0P+PqFXx7z7+7yBMCtyY8jkhhiBNSpCI=;
 b=qwOBLEesKDoqyNQGmg0vqHW0vMjiX7TSAPTMU4hCe4BEF8vus38puIezBqjTH9632/
 2mdbrM7sFQLrA23EHRawVO5Pexfv7cxIR7zAGLWVzDbOgy36EHNfiMd4ERXap4NQ4H2B
 WeJsSlGDxpC+TzlwS/I3L8iYJlR9zdVeIzd9tvvepsyD0ynDc+zXyAXNlMTLTNv19TYN
 8oD5fWq6BnJhj6qV/LOVHBHYAeqj+eEib6Ql6+xdZFkKPxT2yXq9Qk4ty0ngOEr2oIcQ
 YJ9a20/TdgynMzNYeNWPfagvKLXw9tPtiInudxIITFxXf87MfKtFTGJYwv+vPCvgicmj
 g0JA==
X-Gm-Message-State: AOJu0YzN+srTMQnzepGm8klAlsW0w3MjN0Zd5D4fIBS2oCQXPl2Z2N+A
 UkEN48gSU6gVl7hsBa1SqxIRyHsEdob8hygxo0k1/aAGb9fyGgMELLHLpAuyLPddFNBc3BggZI6
 o
X-Google-Smtp-Source: AGHT+IGrUwn2vIZ2/kPSucYJrQz+vmwd1KGTI4t3WccviP9zT12dVdQFBeQKIIIrEs/faNvd75q/Yg==
X-Received: by 2002:a05:6512:3c90:b0:539:ea54:8d22 with SMTP id
 2adb3069b0e04-53b348d2696mr14903785e87.18.1730705547023; 
 Sun, 03 Nov 2024 23:32:27 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-21131c64226sm32154235ad.150.2024.11.03.23.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:32:26 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 04/33] libtasn1: replace strcat() with strcpy() in
 _asn1_str_cat()
Date: Mon,  4 Nov 2024 15:31:37 +0800
Message-ID: <20241104073208.8692-5-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=glin@suse.com; helo=mail-lf1-x136.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

c3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBz
dHJjYXQoKSB3aXRoCnN0cmNweSgpIGluIF9hc24xX3N0cl9jYXQoKSBhcyB0aGUgcHJlcGFyYXRp
b24gdG8gcmVwbGFjZSBvdGhlciBzdHJjYXQoKQp3aXRoIHRoZSBib3VuZHMtY2hlY2tpbmcgX2Fz
bjFfc3RyX2NhdCgpLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5u
ZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTog
RGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiAuLi4tc3RyY2F0LXdp
dGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0Y2ggfCAzMyArKysrKysrKysrKysrKysrKysr
CiAxIGZpbGUgY2hhbmdlZCwgMzMgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdy
dWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0
LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRo
LXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1w
YXRjaGVzLzAwMDItbGlidGFzbjEtcmVwbGFjZS1zdHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFf
c3RyX2NhdC5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjkwODAx
NmRmNwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8w
MDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQu
cGF0Y2gKQEAgLTAsMCArMSwzMyBAQAorRnJvbSA5MzQ1MzU1OGZiZTM0NjM0MDk2NzcwOTMzYjNk
YzQwYzkxOTlkZmI0IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+CitEYXRlOiBUdWUsIDIwIEF1ZyAyMDI0IDE2OjE0OjUxICswODAwCitTdWJq
ZWN0OiBbUEFUQ0ggMDIvMTNdIGxpYnRhc24xOiByZXBsYWNlIHN0cmNhdCgpIHdpdGggc3RyY3B5
KCkgaW4KKyBfYXNuMV9zdHJfY2F0KCkKKworc3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBH
UlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBzdHJjYXQoKSB3aXRoCitzdHJjcHkoKSBpbiBfYXNu
MV9zdHJfY2F0KCkgYXMgdGhlIHByZXBhcmF0aW9uIHRvIHJlcGxhY2Ugb3RoZXIgc3RyY2F0KCkK
K3dpdGggdGhlIGJvdW5kcy1jaGVja2luZyBfYXNuMV9zdHJfY2F0KCkuCisKK1NpZ25lZC1vZmYt
Ynk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgorU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+CitSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZ3N0
ci5jIHwgMiArLQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9nc3RyLmMg
Yi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2dzdHIuYworaW5kZXggZWVmNDE5NTU0
Li5hOWMxNmY1ZDMgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGli
L2dzdHIuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9nc3RyLmMKK0BA
IC0zNiw3ICszNiw3IEBAIF9hc24xX3N0cl9jYXQgKGNoYXIgKmRlc3QsIHNpemVfdCBkZXN0X3Rv
dF9zaXplLCBjb25zdCBjaGFyICpzcmMpCisgCisgICBpZiAoZGVzdF90b3Rfc2l6ZSAtIGRlc3Rf
c2l6ZSA+IHN0cl9zaXplKQorICAgICB7CistICAgICAgc3RyY2F0IChkZXN0LCBzcmMpOworKyAg
ICAgIHN0cmNweSAoZGVzdCArIGRlc3Rfc2l6ZSwgc3JjKTsKKyAgICAgfQorICAgZWxzZQorICAg
ICB7CistLSAKKzIuNDMuMAorCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
