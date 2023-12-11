Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A29FC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:45:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWIc-00070b-FO; Sun, 10 Dec 2023 21:45:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWIN-000701-6H
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:45:29 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWIK-0007Lf-Np
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:45:22 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-6cea5548eb2so3416513b3a.0
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262718; x=1702867518; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1TzLEf4eeQ/LIp5Wy2oLncSulB0iEqj8SU45Iy48UxE=;
 b=XrG6hJ1xP89bSqO82CQkfQYonOKamyff92TOsS3pKN5j66fgVTLpQan9qMNoOI7GF4
 KwbOTlg3Ux4YAZ5ioLxh9WO1hAdbXKckf4mXawEYRHqJD2tfWMTbPxM6jhBvxARoAeuu
 aEcstMsxItj3wK32IjH6HjI0cO4/6OVYlv4SufcCE1it4bJuxVCsw8khJrbzo+IDcph6
 GFe92+Fvgs/r1NfokgUPTAEPqhr3FYgavQWPijJ8c4WUcgFDP0UITrDIgjt5TNZaQJ5x
 QYh0ZtF0vEg3C+42FgmOlPOiAvWtLZHd7OiVXMcFDUQcp7dWeJqGiqnlm+HJSG0YnDYL
 bOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262718; x=1702867518;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1TzLEf4eeQ/LIp5Wy2oLncSulB0iEqj8SU45Iy48UxE=;
 b=l6RayAE42t/Rl/mRKmXPpMKaG/0xFlfafVZB03hBSLmuSZx8XGYyaz9KymbCyaexbG
 zDWKzDHiutn98GOn1JMzSyEs7Y5f9ti8T7Y3xx8incTJl8U6AGAABlunaUlvVHekPpmZ
 Uzjx28nSYATlFkoi+Vd2U6i35ZXS/9VndzhFsvYGXt9zCBJRHE1C6NjXIkuHBXif7Gc9
 dMaQEZn8rhBvT/oF3oaNtzIKkKVw4gwlW2HsN6+P6RhtEv1BWzXPvbbBueW8kZn8CB5c
 Nw2oyPgMzWNFOGZFMa2ISvguOV7zMBkS/nLREgKpLpoGlKxHCZk5GeXXU/jGqj1do6O+
 ZsTw==
X-Gm-Message-State: AOJu0YzVQ0aAJHsF2MzuiNp27yxq9R4+dLKoUe5rEVm9UynAVS66S9G2
 wvpt/Y5Q2QR3YSNQEr3fmfHafPC8qKVbFZ2LNOptDq+gl9XMMMvC
X-Google-Smtp-Source: AGHT+IFpzhUVXhj4iVyQp/Y0MoI5J9qMQMK1dt2EL/LvF2hDicRCaR6fun5F25U2kXeYUfWnPPFKUH/Q9sIHUdq5iH8=
X-Received: by 2002:a05:6a20:a124:b0:190:85d9:9d49 with SMTP id
 q36-20020a056a20a12400b0019085d99d49mr4882235pzk.111.1702262718604; Sun, 10
 Dec 2023 18:45:18 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:45:06 +0100
Message-ID: <CAEaD8JN2wK6F4NmGnYbTwZVD3J20xR_O+wN0sUSbdk6qMTKxUw@mail.gmail.com>
Subject: [PATCH 13/14] configure: Add RPATH for freetype on NetBSD
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a84b4f060c32ecb7"
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x431.google.com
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

--000000000000a84b4f060c32ecb7
Content-Type: text/plain; charset="UTF-8"

Without this build-time mkfont fails dynamic linking. This is not ideal
but improves the situation until a better solution is available

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000a84b4f060c32ecb7
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0013-configure-Add-RPATH-for-freetype-on-NetBSD.patch"
Content-Disposition: attachment; 
	filename="0013-configure-Add-RPATH-for-freetype-on-NetBSD.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b9e8q0>
X-Attachment-Id: f_lq0b9e8q0

RnJvbSA3N2RhYWExZDg2OWM3MTNmNjc0OTE3YTkwMjk1MDQ2YTRlM2FlOGIzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMTo1NDowOSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTMvMTRdIGNvbmZpZ3VyZTogQWRkIFJQQVRIIGZvciBmcmVldHlwZSBvbiBOZXRCU0QKCldpdGhv
dXQgdGhpcyBidWlsZC10aW1lIG1rZm9udCBmYWlscyBkeW5hbWljIGxpbmtpbmcuIFRoaXMgaXMg
bm90IGlkZWFsCmJ1dCBpbXByb3ZlcyB0aGUgc2l0dWF0aW9uIHVudGlsIGEgYmV0dGVyIHNvbHV0
aW9uIGlzIGF2YWlsYWJsZQoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+Ci0tLQogY29uZmlndXJlLmFjIHwgOCArKysrKysrKwogMSBmaWxlIGNo
YW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZp
Z3VyZS5hYwppbmRleCBhMzVkYmRjZjIuLmMxYjk4YjEzZCAxMDA2NDQKLS0tIGEvY29uZmlndXJl
LmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTcxNiw2ICsxNzE2LDkgQEAgaWYgdGVzdCB4IiRn
cnViX21rZm9udF9leGN1c2UiID0geCA7IHRoZW4KICAgICBDUFBGTEFHUz0iJFNBVkVEX0NQUEZM
QUdTIgogICAgIExJQlM9IiRTQVZFRF9MSUJTIgogICBdLCBbZ3J1Yl9ta2ZvbnRfZXhjdXNlPVsi
bmVlZCBmcmVldHlwZTIgbGlicmFyeSJdXSkKKyAgaWYgdGVzdCB4IiRncnViX21rZm9udF9leGN1
c2UiID0geCAmJiB0ZXN0IHgiJGhvc3Rfa2VybmVsIiA9IHhuZXRic2QgOyB0aGVuCisgICAgICBG
UkVFVFlQRV9MSUJTPSIkRlJFRVRZUEVfTElCUyAtV2wsLVIsL3Vzci9wa2cvbGliIiA7CisgIGZp
CiBmaQogCiBpZiB0ZXN0IHgiJGVuYWJsZV9ncnViX21rZm9udCIgPSB4eWVzICYmIHRlc3QgeCIk
Z3J1Yl9ta2ZvbnRfZXhjdXNlIiAhPSB4IDsgdGhlbgpAQCAtMTc3MCw2ICsxNzczLDExIEBAIGlm
IHRlc3QgeCIkZ3J1Yl9idWlsZF9ta2ZvbnRfZXhjdXNlIiA9IHggOyB0aGVuCiAgICAgTElCUz0i
JFNBVkVEX0xJQlMiCiAgICAgQ1BQRkxBR1M9IiRTQVZFRF9DUFBGTEFHU18yIgogICBdLCBbZ3J1
Yl9idWlsZF9ta2ZvbnRfZXhjdXNlPVsibmVlZCBmcmVldHlwZTIgbGlicmFyeSJdXSkKKyAgaWYg
dGVzdCB4IiRncnViX2J1aWxkX21rZm9udF9leGN1c2UiID0geCA7IHRoZW4KKyAgICBjYXNlIHgi
JGJ1aWxkX29zIiBpbgorICAgICAgeG5ldGJzZCopIEJVSUxEX0ZSRUVUWVBFX0xJQlM9IiRCVUlM
RF9GUkVFVFlQRV9MSUJTIC1XbCwtUiwvdXNyL3BrZy9saWIiIDs7CisgICAgZXNhYworICBmaQog
ICBQS0dfQ09ORklHPSIkU0FWRURfUEtHX0NPTkZJRyIKIGZpCiAKLS0gCjIuMzkuMgoK
--000000000000a84b4f060c32ecb7
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a84b4f060c32ecb7--

