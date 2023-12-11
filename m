Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15356C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:44:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWH5-0006ME-2W; Sun, 10 Dec 2023 21:44:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWH3-0006LQ-40
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:44:01 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWH1-0006vw-DL
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:44:00 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-6ce6b62746dso2273633b3a.2
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262637; x=1702867437; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=dbiP14p2ev7K7dBCSU1133E/YKtIdBrdS6U1aFMOc0o=;
 b=Uiji+8caenTypobkavEpfvp6PPL1W77y9bDAZocqYwjnR4a2y03gonGWQ4V5HIgl5Z
 QGmMyHzKFsXxP3wIZEcLEaguuoIju0ce6LGff8ahfDExTzhi090OumtLqykiyn0/Zyzw
 rWj2mezebdrFnQTfPju4q4/u90v3TGfFjP5FxdaOFq6z7sfW+5eqKSCdbeaewbnyL0h+
 pLix6BcTxMPZFZfpRkZrpnNldzNFOq7x6Cvbx76dTuZQ8qZnyPYaEz9FMgDTZw1otKP4
 u9i2/vpJL1dEvsi2hO8rmEli+RX01/qtbFK/sFWw5eOMUlCHjHHxRgp68UroVNpDAUGh
 KsQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262637; x=1702867437;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=dbiP14p2ev7K7dBCSU1133E/YKtIdBrdS6U1aFMOc0o=;
 b=JykIoQBiOaZUdAUDgtMKfmtP+jyQtcSSRx0vUoHfVP5NO4YtjikBuvDFmoVjoGvqf3
 v7GtzbwTwE2TJIxvsDRDo0R4egsmR7BjCD3PMMD+sYLLBs4UBLK0aCWvJVB3o2baxpXO
 WLZ3/ltLxRgYQu/o9Ho/GYtYwzO3tv/ehsn+wcRtiPZzHUoTLvJ2GU0qIWzzJ3x1Kuvl
 JYrM4+50nvvcU323a5fO2Z8d1dc07qnmao3fg6TcLIzXKTdgb2doVohJvjwIKMU22H+E
 Ie4hueCG3CV7MWhYZ0pLtvnqhxu4z7AdqWhztSe6MJFYNVCUMQ8Q6Rp14XtKTA1/ntzm
 Nh7Q==
X-Gm-Message-State: AOJu0Yw3CmPYoBQqMf4jYMz4n7LHy0gnX+4H2yfaMOnQQrjE6yNl7R5p
 x+bFkyZbXEBVeQ2Qd83WSqfd4rN7Xst5+QwzgF9hSjveIW2K6wFo
X-Google-Smtp-Source: AGHT+IG6gR1N3hHLuOOsIJruBS6SZJupnXlm2opXYutIGRqtgd5rwQUBJHYzKn2sRxccUmWAZjvc1e6DO1RsTAvOVDE=
X-Received: by 2002:a05:6a20:6a0d:b0:189:3748:f060 with SMTP id
 p13-20020a056a206a0d00b001893748f060mr1609993pzk.26.1702262637230; Sun, 10
 Dec 2023 18:43:57 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:43:43 +0100
Message-ID: <CAEaD8JNoHt+FLS-dnZqdqp6emJNXCt7jwDzZ1N2_Pg4X8za-6g@mail.gmail.com>
Subject: [PATCH 11/14] configure: Add *BSD font paths
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000ce9a3c060c32e7a0"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x42d.google.com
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

--000000000000ce9a3c060c32e7a0
Content-Type: text/plain; charset="UTF-8"

*BSD puts fonts in other places. Add them to the list

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000ce9a3c060c32e7a0
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0011-configure-Add-BSD-font-paths.patch"
Content-Disposition: attachment; 
	filename="0011-configure-Add-BSD-font-paths.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b7o8g0>
X-Attachment-Id: f_lq0b7o8g0

RnJvbSA0OWM3Njg4MzUyZmQ4MTVlYWI2ZTlmY2YyMTRmOWUwNWQ5ODMzMjc5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMDowMDo1MiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTEvMTRdIGNvbmZpZ3VyZTogQWRkICpCU0QgZm9udCBwYXRocwoKKkJTRCBwdXRzIGZvbnRzIGlu
IG90aGVyIHBsYWNlcy4gQWRkIHRoZW0gdG8gdGhlIGxpc3QKClNpZ25lZC1vZmYtYnk6IFZsYWRp
bWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmZpZ3VyZS5hYyB8IDQg
KystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggNWU2ZTdkMzc3Li4x
ZmZmZTk5NmQgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAg
LTE4MTcsNyArMTgxNyw3IEBAIGlmIHRlc3QgIngkd2l0aF9kZWphdnVmb250IiA9IHg7IHRoZW4K
ICAgIyBzZWFyY2ggaW4gd2VsbC1rbm93biBkaXJlY3RvcmllcwogICBpZiB0ZXN0IHgiJHN0YXJm
aWVsZF9leGN1c2UiID0geDsgdGhlbgogICAgICBmb3IgZXh0IGluIHBjZiBwY2YuZ3ogYmRmIGJk
Zi5neiB0dGYgdHRmLmd6OyBkbwotICAgICAgIGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3No
YXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUvdHRmLWRlamF2dSAv
dXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlOyBkbworICAg
ICAgIGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Iv
c2hhcmUvZm9udHMvdHJ1ZXR5cGUvdHRmLWRlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAv
dXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9UVEYgL3Vz
ci9sb2NhbC9zaGFyZS9mb250cy9kZWphdnUgL3Vzci9YMTFSNi9saWIvWDExL2ZvbnRzL1RURjsg
ZG8KICAgICAgICAgICBpZiB0ZXN0IC1mICIkZGlyL0RlamFWdVNhbnMuJGV4dCI7IHRoZW4KICAg
ICAgICAgICAgIERKVlVfRk9OVF9TT1VSQ0U9IiRkaXIvRGVqYVZ1U2Fucy4kZXh0IgogICAgICAg
ICAgICAgYnJlYWsgMgpAQCAtMTg0Niw3ICsxODQ2LDcgQEAgQUNfQVJHX1dJVEgoW3VuaWZvbnRd
LAogaWYgdGVzdCAieCR3aXRoX3VuaWZvbnQiID0geDsgdGhlbgogICAjIHNlYXJjaCBpbiB3ZWxs
LWtub3duIGRpcmVjdG9yaWVzCiAgIGZvciBleHQgaW4gcGNmIHBjZi5neiBiZGYgYmRmLmd6IHR0
ZiB0dGYuZ3o7IGRvCi0gICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMv
WDExL21pc2MgL3Vzci9zaGFyZS9mb250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvdW5pIC91
c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGUvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL21pc2M7IGRv
CisgICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2MgL3Vz
ci9zaGFyZS9mb250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvdW5pIC91c3Ivc2hhcmUvZm9u
dHMvdHJ1ZXR5cGUvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL21pc2MgL3Vzci9wa2cvc2hhcmUv
Zm9udHMvWDExL21pc2MgL3Vzci9sb2NhbC9zaGFyZS9mb250cy9nbnUtdW5pZm9udCAvdXNyL2xv
Y2FsL3NoYXJlL2ZvbnRzL3VuaWZvbnQ7IGRvCiAgICAgICBpZiB0ZXN0IC1mICIkZGlyL3VuaWZv
bnQuJGV4dCI7IHRoZW4KICAgICAgICAgbWQ1PSIkKG1kNXN1bSAiJGRpci91bmlmb250LiRleHQi
fGF3ayAneyBwcmludCAkMTsgfScpIgogICAgICAgICAjIFBDRiBhbmQgQkRGIGZyb20gdmVyc2lv
biA2LjMgaXNuJ3QgaGFubGVkIHByb3Blcmx5IGJ5IGxpYmZyZWV0eXBlLgotLSAKMi4zOS4yCgo=
--000000000000ce9a3c060c32e7a0
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000ce9a3c060c32e7a0--

