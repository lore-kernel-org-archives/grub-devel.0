Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3FFA4C3DA4A
	for <grub-devel@archiver.kernel.org>; Thu,  8 Aug 2024 15:38:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sc5Df-0001PK-1Y; Thu, 08 Aug 2024 11:38:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sc5De-0001P3-5d
 for grub-devel@gnu.org; Thu, 08 Aug 2024 11:38:26 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sc5Dc-0006zs-G5
 for grub-devel@gnu.org; Thu, 08 Aug 2024 11:38:25 -0400
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 04AE83FD8B
 for <grub-devel@gnu.org>; Thu,  8 Aug 2024 15:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723131503;
 bh=V9T6PK5IUsTr1IoRmbNoyIjBf297/VTjiCxuwvpSte0=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=GmEvWdvVtodUrkyLb1RRkeULF1QfRA7T4tXM2qMj5/1iVX5PvSGKHA79s5CC17roJ
 B4ODgyuMeVyA5qfrbUHLNh/40yc8571E8NtPGCD4Ph2JoTRpb2Ihd8CadNXBk6cu0H
 6/FbHi8PXhK7Zk3ERhdBVgmpAp5MhTtVAXSnCW0DezDI1IsSDjyJKL6ivEtZks5ZBN
 l11dkNdp3B3qbXlnTD0q8nMTQw97nZpInrjQXpKDFLTuOnmX1TA8H7i/8jw/Yhc2jR
 VUGpv3BcMy7pOFsUDQyQ2IQCwtF/facVknoDkN9gTnGqAqZxfGRzB4Go4nIzMtV1dR
 Uk8BwfsA/MNaA==
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-52efd4afebeso1271666e87.2
 for <grub-devel@gnu.org>; Thu, 08 Aug 2024 08:38:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723131502; x=1723736302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=V9T6PK5IUsTr1IoRmbNoyIjBf297/VTjiCxuwvpSte0=;
 b=ikmG+oliLSJ58mGLagDKVB/FJclMo31M+tQUkncKGw+Nw7GUoY8GcNHjz7WNDXa7dj
 XbesPvNRcDHAxXTThJYHYJbaqtJWX++AAzFn+3jGPKZnEogR0YAXh0rDwZBvUEiiPRAl
 Hr3KYAzmTa0jd5+ZmpyFR9E/W8J1zP5NXyQr2bmk/fsuEf22bsOXuxfdvzy5KPsSaauH
 TlbK6iDA4x2mqH/Mn9MGCbqOFBNMWwJGqDCH4Clz6Xvj97Ufc2m7ehAPSrpKYdBEAESP
 7jPS82x/pPxiNIdPKd/p9u+zHKkEFuBTyFX2amvz674WRg2Rgfhek8RabWfTiC6Fc4fW
 B54Q==
X-Gm-Message-State: AOJu0YwBaFVRwKoe/rHXGfadaVVeyqxPkFDh2eA6hit1NYNywy65Rdnk
 RSgmLOtSFUHtVvbs2DHpjX8pCfqIg3mfSkaEVTjbFwtT/zmH92U3u5DfUHi3BzCHbXBDi0oTRUw
 R8zk2PBSuBtRrBMmpts5j66D/S+dUTPniIS0MR0LSBRr+7saaUtJg8+uskxg20K8JP03FDuIocO
 g=
X-Received: by 2002:a05:6512:2342:b0:52e:f950:31f5 with SMTP id
 2adb3069b0e04-530e5825d30mr1466705e87.18.1723131502020; 
 Thu, 08 Aug 2024 08:38:22 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEooJNiQ9SEBIKLJV7lh4GRWAu8z9xPJElqH0BmslfzPPVGrT8hs55f9T5fMpbTkx6crz1sGw==
X-Received: by 2002:a05:6512:2342:b0:52e:f950:31f5 with SMTP id
 2adb3069b0e04-530e5825d30mr1466684e87.18.1723131501346; 
 Thu, 08 Aug 2024 08:38:21 -0700 (PDT)
Received: from shodan.fritz.box
 (p200300eeaf1d08006311238b970e59d0.dip0.t-ipconnect.de.
 [2003:ee:af1d:800:6311:238b:970e:59d0])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a7dc9c67a43sm750678566b.96.2024.08.08.08.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 08 Aug 2024 08:38:20 -0700 (PDT)
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Cc: Tobias Heider <me@tobhe.de>,
	Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH 2/2] fdtdump: add optional node argument to access nested
 properties
Date: Thu,  8 Aug 2024 17:37:47 +0200
Message-ID: <20240808153747.121030-2-tobias.heider@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240808153747.121030-1-tobias.heider@canonical.com>
References: <20240808153747.121030-1-tobias.heider@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.141,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

RnJvbTogVG9iaWFzIEhlaWRlciA8bWVAdG9iaGUuZGU+CgpXaXRoIHRoaXMgY2hhbmdlIGl0IGlz
IHBvc3NpYmxlIHRvIGFjY2VzcyBwcm9wZXJ0aWVzIGluIHN1Ym5vZGVzCnVzaW5nIHRoZSAtbiBh
cmd1bWVudCBhcyBpbiAnZmR0ZHVtcCAtbiBjaG9zZW4gLXAgc3Rkb3V0LXBhdGgnLgpJdCBpcyBh
bHNvIHBvc3NpYmxlIHRvIGFjY2VzcyBkZWVwZXIgbmVzdGVkIHByb3BlcnRpZXMgYnkgcGFzc2lu
ZwphIHBhdGggc2VwYXJhdGVkIGJ5ICcvJyBzdWNoIGFzICdmZHRkdW1wIC1uIHBhdGgvdG8vbm9k
ZScKClNpZ25lZC1vZmYtYnk6IFRvYmlhcyBIZWlkZXIgPHRvYmlhcy5oZWlkZXJAY2Fub25pY2Fs
LmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICB8ICA2ICsrKysrLQogZ3J1Yi1j
b3JlL2xvYWRlci9lZmkvZmR0LmMgfCAzMiArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0t
LQogMiBmaWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggYTA1MGRjMGZj
Li4wNmQ0MWZhMDMgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50
ZXhpCkBAIC00OTA5LDEzICs0OTA5LDE3IEBAIHN1Y2ggYXMgQGNvZGV7aWZ9IGFuZCBAY29kZXt3
aGlsZX0gKEBweHJlZntTaGVsbC1saWtlIHNjcmlwdGluZ30pLgogQHN1YnNlY3Rpb24gZmR0ZHVt
cAogCiBAZGVmZm4gQ29tbWFuZCBmZHRkdW1wIEAKKyBbQG9wdGlvbnstLW5vZGV9IEB2YXJ7bm9k
ZX1dIEAKICBbQG9wdGlvbnstLXByb3B9IEB2YXJ7cHJvcH1dIEAKICBbQG9wdGlvbnstLXNldH0g
QHZhcnt2YXJpYWJsZX1dCiBSZXRyaWV2ZSBkZXZpY2UgdHJlZSBpbmZvcm1hdGlvbi4KIAogVGhl
IEBjb21tYW5ke2ZkdGR1bXB9IGNvbW1hbmQgcmV0dXJucyB0aGUgdmFsdWUgb2YgYSBwcm9wZXJ0
eSBpbiB0aGUgZGV2aWNlCiB0cmVlIHByb3ZpZGVkIGJ5IHRoZSBmaXJtd2FyZS4gIFRoZSBAb3B0
aW9uey0tcHJvcH0gb3B0aW9uIGRldGVybWluZXMgd2hpY2gKLXByb3BlcnR5IHRvIHNlbGVjdC4K
K3Byb3BlcnR5IHRvIHNlbGVjdC4gQnkgZGVmYXVsdCBmZHRkdW1wIHJldHVybnMgcHJvcGVydGll
cyBmcm9tIHRoZSByb290IG9mCit0aGUgZGV2aWNlIHRyZWUgdW5sZXNzIGEgZGlmZmVyZW50IEB2
YXJ7bm9kZX0gaXMgc3BlY2lmaWVkIHdpdGggdGhlCitAb3B0aW9uey0tbm9kZX0gb3B0aW9uLiBA
dmFye25vZGV9IGNhbiBiZSB0aGUgbmFtZSBvZiBhIHJvb3Qgc3Vibm9kZSBvciBhIHBhdGgKK2Zy
b20gdGhlIHJvb3Qgc2VwYXJhdGVkIGJ5ICcvJyBmb3IgZGVlcGVyIG5lc3RlZCBub2Rlcy4KIAog
VGhlIGRlZmF1bHQgYWN0aW9uIGlzIHRvIHByaW50IHRoZSB2YWx1ZSBvZiB0aGUgcmVxdWVzdGVk
IGZpZWxkIHRvIHRoZSBjb25zb2xlLAogYnV0IGEgdmFyaWFibGUgbmFtZSBjYW4gYmUgc3BlY2lm
aWVkIHdpdGggQG9wdGlvbnstLXNldH0gdG8gc3RvcmUgdGhlIHZhbHVlCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jCmlu
ZGV4IGI0M2ZmNzMwZC4uNzMxOWFmMGU5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2Vm
aS9mZHQuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwpAQCAtNDAsNiArNDAsNyBA
QCBzdGF0aWMgdm9pZCAqZmR0OwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2Yg
KEZEVF9TSVpFX0NFTExTX1NUUklORykpCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1Yl9hcmdf
b3B0aW9uIG9wdGlvbnNfZmR0ZHVtcFtdID0geworICB7Im5vZGUiLAknbicsIDAsIE5fKCJEZXZp
Y2UgdHJlZSBub2RlLiIpLCBOXygibm9kZSIpLCBBUkdfVFlQRV9TVFJJTkd9LAogICB7InByb3Ai
LAkncCcsIDAsIE5fKCJHZXQgcHJvcGVydHkuIiksIE5fKCJwcm9wIiksIEFSR19UWVBFX1NUUklO
R30sCiAgIHsic2V0IiwgICAgICAgJ1wwJywgMCwgTl8oIlN0b3JlIHRoZSB2YWx1ZSBpbiB0aGUg
Z2l2ZW4gdmFyaWFibGUgbmFtZS4iKSwKICAgICAgICAgICAgICAgICAgICAgICAgICBOXygidmFy
aWFibGUiKSwgQVJHX1RZUEVfU1RSSU5HfSwKQEAgLTE4NCwxNyArMTg1LDM0IEBAIGdydWJfY21k
X2ZkdGR1bXAgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LAogewogICBzdHJ1Y3QgZ3J1Yl9h
cmdfbGlzdCAqc3RhdGUgPSBjdHh0LT5zdGF0ZTsKICAgY29uc3QgdW5zaWduZWQgY2hhciAqdmFs
dWUgPSBOVUxMOwotICBjaGFyICpzdHI7CisgIGNoYXIgKm5vZGVfbmFtZSwgKnN0ciwgKnA7CiAg
IHZvaWQgKmZ3X2ZkdDsKICAgZ3J1Yl91aW50MzJfdCBsZW47CisgIGludCBub2RlID0gMDsKIAog
ICBmd19mZHQgPSBncnViX2VmaV9nZXRfZmlybXdhcmVfZmR0ICgpOwogICBpZiAoZndfZmR0ID09
IE5VTEwpCi0gICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfSU8sCi0gICAgICAgICAg
ICAgICAgICAgICAgICAgTl8oIk5vIGRldmljZSB0cmVlIGZvdW5kIikpOworICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9JTywgTl8oIk5vIGRldmljZSB0cmVlIGZvdW5kIikpOwogCiAg
IGlmIChzdGF0ZVswXS5zZXQpCi0gICAgICB2YWx1ZSA9IGdydWJfZmR0X2dldF9wcm9wIChmd19m
ZHQsIDAsIHN0YXRlWzBdLmFyZywgJmxlbik7CisgICAgeworICAgICAgbm9kZV9uYW1lID0gc3Rh
dGVbMF0uYXJnOworICAgICAgd2hpbGUgKChwID0gZ3J1Yl9zdHJjaHIgKG5vZGVfbmFtZSwgJy8n
KSkgIT0gTlVMTCkgeworICAgICAgICAqcCA9ICdcMCc7CisKKyAgICAgICAgbm9kZSA9IGdydWJf
ZmR0X2ZpbmRfc3Vibm9kZSAoZndfZmR0LCBub2RlLCBub2RlX25hbWUpOworICAgICAgICBpZiAo
bm9kZSA8IDEpCisgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCBOXygi
ZmFpbGVkIHRvIGZpbmQgbm9kZSBpbiBmZHQiKSk7CisKKyAgICAgICAgbm9kZV9uYW1lID0gKytw
OworICAgICAgfQorICAgICAgbm9kZSA9IGdydWJfZmR0X2ZpbmRfc3Vibm9kZSAoZndfZmR0LCBu
b2RlLCBub2RlX25hbWUpOworICAgICAgaWYgKG5vZGUgPCAxKQorICAgICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfSU8sIE5fKCJmYWlsZWQgdG8gZmluZCBub2RlIGluIGZkdCIpKTsK
KyAgICB9CisKKyAgaWYgKHN0YXRlWzFdLnNldCkKKyAgICB2YWx1ZSA9IGdydWJfZmR0X2dldF9w
cm9wIChmd19mZHQsIG5vZGUsIHN0YXRlWzFdLmFyZywgJmxlbik7CiAKICAgaWYgKHZhbHVlID09
IE5VTEwpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwKQEAg
LTIwNCw4ICsyMjIsOCBAQCBncnViX2NtZF9mZHRkdW1wIChncnViX2V4dGNtZF9jb250ZXh0X3Qg
Y3R4dCwKICAgaWYgKHN0ciA9PSBOVUxMKQogICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9JTywgTl8oIkZhaWxlZCB0byBwcmludCBzdHJpbmciKSk7CiAKLSAgaWYgKHN0YXRlWzFdLnNl
dCkKLSAgICBncnViX2Vudl9zZXQgKHN0YXRlWzFdLmFyZywgc3RyKTsKKyAgaWYgKHN0YXRlWzJd
LnNldCkKKyAgICBncnViX2Vudl9zZXQgKHN0YXRlWzJdLmFyZywgc3RyKTsKICAgZWxzZQogICAg
IGdydWJfcHJpbnRmICgiJXMiLCBzdHIpOwogCkBAIC0yMjAsNyArMjM4LDcgQEAgR1JVQl9NT0Rf
SU5JVCAoZmR0KQogewogICBjbWRfZmR0ZHVtcCA9CiAgICAgZ3J1Yl9yZWdpc3Rlcl9leHRjbWQg
KCJmZHRkdW1wIiwgZ3J1Yl9jbWRfZmR0ZHVtcCwgMCwKLSAgICAgICAgICAgICAgICAgICAgICAg
ICAgTl8oIlstcF0gWy0tc2V0IHZhcmlhYmxlXSIpLAorICAgICAgICAgICAgICAgICAgICAgICAg
ICBOXygiWy1uXSBbLXBdIFstLXNldCB2YXJpYWJsZV0iKSwKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgTl8oIlJldHJpZXZlIGRldmljZSB0cmVlIGluZm9ybWF0aW9uLiIpLAogICAgICAgICAg
ICAgICAgICAgICAgICAgICBvcHRpb25zX2ZkdGR1bXApOwogICBjbWRfZGV2aWNldHJlZSA9Ci0t
IAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
