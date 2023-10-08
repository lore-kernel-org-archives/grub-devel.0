Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A2A7E95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:34:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUqm-0005ft-FX; Sun, 08 Oct 2023 10:33:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUql-0005fi-19
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:33:43 -0400
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUqh-00009t-GU
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:33:42 -0400
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-6c4e38483d2so2671154a34.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:33:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696775611; x=1697380411; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=GChV4z493T1wiUhlde9Qyo0mEU9XK8w0uEKosDHG2Vw=;
 b=ZlNwBS1qzKR/nkV+Ne4L0ZytfC7tswZZHfO+5mFSRU8t3axcia/lt+OXwCholsDsLF
 MoKRuY7z8b7h0IT5nPCdS1TAAoWlbrI0tIRqtTBOto40aJvzQr5wg6a45wzB4TT15i30
 JZLvaIP87LxUHArch4/AYRTlJyqLw8XyrdB7bgF79alOoGKo4R9twYs+kIvToidod5gG
 +ia7Vd9ekSq8HncDoEYaWGZdIkBxfHTpRLw4ph/6v+AgSwlEMhcl9yItLgqsEqMGA1W4
 zFcwM4C1WRQpbbaLpASJdaS9cx/vAVr9qHEnOPPXjBm0sgWZEPouhxF/wbkfCgTm0wXz
 N4SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696775611; x=1697380411;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GChV4z493T1wiUhlde9Qyo0mEU9XK8w0uEKosDHG2Vw=;
 b=WuZz8b7l96Wnhl7ymX5zi7XDYJVJs7MWql9FHjvNKHlvPfeG+XOVOotYBQP48YsBlu
 6NSCcfTXvqGPElYyOriAKk6ZOseASW6S5BqiymEaCzjK/xrsKCxFtLrnOh2ODp9rYKfj
 YogZxlG9mhLtTrc4/oZaDk4NyxIKnKbEWf5cFCAS2yJ4REF6k46UyfZBDBM9Sg4KvtnB
 Hssyy1prrQv6xU5LEpxAigO4MX+sF7JLD6VTO4fKc2YSrIGThT/wGPKaRcp5Dr+65JM1
 wUmoHSr59kSVmiI6z6CeXLJBK+fB5+hY4wTVIyJTvrW99xPjVL8/GXAerRmnlggs4MFp
 ONTw==
X-Gm-Message-State: AOJu0YxF4N3irU+t0bat2D64no6LgYhHbNZ/6xbqvqYqBe3gD+Tk27kv
 s+QvE1Fel5yDvObWd3+SnR2ji95l1jWz2VgxgtxP/L8wmobe1g==
X-Google-Smtp-Source: AGHT+IEiCxjt6aOhdXaX6mKRqSyZ1cWnP69dqMhuEpjbwqy/s4aiq4/DQkC7W/PAbx6HaNok8mNzjLjGGg0eQNpe5zE=
X-Received: by 2002:a05:6358:e49d:b0:133:a8e:6feb with SMTP id
 by29-20020a056358e49d00b001330a8e6febmr13486650rwb.12.1696775611455; Sun, 08
 Oct 2023 07:33:31 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:33:19 +0200
Message-ID: <CAEaD8JNf5rv9zwsmnObOBAw67RC+iLuvLajVR7mddC93-AWgiA@mail.gmail.com>
Subject: [PATCH 01/01] loader/bsd: Add missing zeros
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009662e90607355b56"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=phcoder@gmail.com; helo=mail-ot1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000009662e90607355b56
Content-Type: multipart/alternative; boundary="0000000000009662e80607355b54"

--0000000000009662e80607355b54
Content-Type: text/plain; charset="UTF-8"



--0000000000009662e80607355b54
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000009662e80607355b54--

--0000000000009662e90607355b56
Content-Type: text/x-diff; charset="US-ASCII"; name="0001-loader-bsd-Add-missing-zeros.patch"
Content-Disposition: attachment; 
	filename="0001-loader-bsd-Add-missing-zeros.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0fb4e9bb468eb32a1>
X-Attachment-Id: 18b0fb4e9bb468eb32a1

RnJvbSAxYmU2ZWQzNTAwYjI0ZWY3MzI3YWIyZWE5OWMyMzQ4ODEwMmE5NzdiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogTW9uLCAxMCBKdWwgMjAyMyAxMzowNToyMSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDEvMDFdIGxvYWRlci9ic2Q6IEFkZCBtaXNzaW5nIHplcm9zCgprZXJuX2VuZCBpcyA2NC1iaXQg
YW5kIHNvIHdlIG5lZWQgdG8gYWRkIHRoaXMgYWRkaXRpb25hbCB6ZXJvLgplbnRyeSBpcyB1bnVz
ZWQgYW5kIGlzIGV4cGxpY2l0bHkgemVybyBpbiBvd24gRnJlZUJTRCBib290bG9hZGVyCgpTaWdu
ZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBn
cnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMgfCA1ICsrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMyBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2Fk
ZXIvaTM4Ni9ic2QuYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9ic2QuYwppbmRleCA1OGI5NzY4
NjEuLmNlOWQ4ZjRlMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jCisr
KyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9ic2QuYwpAQCAtODk2LDcgKzg5Niw3IEBAIGdydWJf
ZnJlZWJzZF9ib290ICh2b2lkKQogCiAgIGVyciA9IGdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5r
X2FsaWduIChyZWxvY2F0b3IsICZjaCwKIAkJCQkJICAweDEwMDAwLCAweDkwMDAwLAotCQkJCQkg
IChpc182NGJpdCA/IDMgOiA5KSAqIHNpemVvZiAoZ3J1Yl91aW50MzJfdCkKKwkJCQkJICAoaXNf
NjRiaXQgPyA0IDogOSkgKiBzaXplb2YgKGdydWJfdWludDMyX3QpCiAJCQkJCSAgKyBzaXplb2Yg
KGJpKSwgNCwKIAkJCQkJICBHUlVCX1JFTE9DQVRPUl9QUkVGRVJFTkNFX05PTkUsCiAJCQkJCSAg
MCk7CkBAIC05NTYsOSArOTU2LDEwIEBAIGdydWJfZnJlZWJzZF9ib290ICh2b2lkKQogICAgICAg
c3RhdGUucnNwID0gc3RhY2tfdGFyZ2V0OwogICAgICAgc3RhdGUucmlwID0gKCgoZ3J1Yl91aW50
NjRfdCkgZW50cnlfaGkpIDw8IDMyKSB8IGVudHJ5OwogCi0gICAgICBzdGFja1swXSA9IGVudHJ5
OworICAgICAgc3RhY2tbMF0gPSAwOwogICAgICAgc3RhY2tbMV0gPSBiaS50YWdzOwogICAgICAg
c3RhY2tbMl0gPSBrZXJuX2VuZDsKKyAgICAgIHN0YWNrWzNdID0gMDsKICAgICAgIHJldHVybiBn
cnViX3JlbG9jYXRvcjY0X2Jvb3QgKHJlbG9jYXRvciwgc3RhdGUsIDAsIDB4NDAwMDAwMDApOwog
ICAgIH0KICAgZWxzZQotLSAKMi40Mi4wCgo=
--0000000000009662e90607355b56
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000009662e90607355b56--

