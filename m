Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DC54E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:02:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUMW-00063i-G4; Sun, 08 Oct 2023 10:02:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUMO-00063G-73
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:02:20 -0400
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUML-00029M-MF
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:02:18 -0400
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-57ba2cd3507so2180476eaf.2
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:02:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773735; x=1697378535; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=JEr0XfgLCu2lPwmpHdY0nYyFaWf+/b0uV6Gs5/SAv1o=;
 b=gy4YpUvl7gGME7AgxOCCjOCb+4cYJSiXMgk0Pj2Hczq+wy9EIqNJP2Ar9T5vLcrR3L
 +cspcYCpEAvb5GFN4keJVSbCF6S54RMgYcqEL3r4cfWtWuGdeZwhb9Kn7ROFr124+OSM
 ArdWcow9cdU6dvKAKsPJPFpJMQZvhpgC7mTTvd/nJk0l3x8JYsC9ckLv7x277uWMPqnN
 O5FH4WRv9o4auJSAzkQwCeCLtkjbtDcHw5aIfwb2ywV3W6GVtDSVn2MZU8LC0sCabc0U
 ndWL5QhHYxO9UOnYVNMa6ySw+/580I03lAbsbIl3qLlyoVFQAsl4uovqvim+RqiQ0+Iy
 JndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773735; x=1697378535;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=JEr0XfgLCu2lPwmpHdY0nYyFaWf+/b0uV6Gs5/SAv1o=;
 b=QUl2aOv79Y4wRG2srzXKdb9iKdWq4a9ejh+ikNivy2CD1ZUKtx0FV5AYswGuYgG8vR
 SxO05vAQ4uomiZsTR2xt8w9gz1ZUobzXq/b5rf9QjyJodAaX4pD5xP/eSuOZQvsrjCQk
 2dWZwVChr2e++zSHrxvft9qwrjkznwmz2l8mih1Xh1hZ/EVBMdBJuYUPiKDcpT93vx3Z
 0br6rNflTMlFIZXjLxqxkMuFaxOU8jPVYLzzXWKY9O+/mI4dGpSH7HgK1ZC7zvu+L2MX
 CmK0Wfe7e31sdMYrx13pyEHaBF1mYMQ9xx96+/fwvvAAJvqBUKrYwfro9Qd5WB1Nbkuh
 FUmQ==
X-Gm-Message-State: AOJu0Ywmayb3FVzxs+6LpWKegzKiXBEF7DrRprDrEq00wffsklkiOrMI
 yS4ZmRTnXL4fTjTjy4w4YmggGl8kpWmWp2oo4dsqcaxaoEOrLw==
X-Google-Smtp-Source: AGHT+IHDJH8w0Er7uSkTYY+14fAHfv03mqnN+HHrB8+rh9WVyUSZzoC+Goj5cs9e1fFwTI63g5eFltMkyQU3/f9kdjA=
X-Received: by 2002:a05:6358:63a9:b0:143:8aa4:30bc with SMTP id
 k41-20020a05635863a900b001438aa430bcmr13708313rwh.8.1696773735420; Sun, 08
 Oct 2023 07:02:15 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:02:02 +0200
Message-ID: <CAEaD8JPptthcK=hFnE3HZ7V6t6Em2KhNyPEK5hOs24n8dsiJiw@mail.gmail.com>
Subject: [PATCH 10/13] configure: Add *BSD font paths
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000c45cef060734eb78"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2c;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc2c.google.com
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

--000000000000c45cef060734eb78
Content-Type: multipart/alternative; boundary="000000000000c45cec060734eb76"

--000000000000c45cec060734eb76
Content-Type: text/plain; charset="UTF-8"



--000000000000c45cec060734eb76
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000c45cec060734eb76--

--000000000000c45cef060734eb78
Content-Type: text/x-diff; charset="US-ASCII"; name="0010-configure-Add-BSD-font-paths.patch"
Content-Disposition: attachment; 
	filename="0010-configure-Add-BSD-font-paths.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f984c6c182432851>
X-Attachment-Id: 18b0f984c6c182432851

RnJvbSBiZjczY2U3MWFjODlhYmJhM2ZjYTUyYWUzYzAxOWRhNGJlYmFkYWIwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyNSBBdWcgMjAyMyAwMDowMDo1MiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTAvMTNdIGNvbmZpZ3VyZTogQWRkICpCU0QgZm9udCBwYXRocwoKLS0tCiBjb25maWd1cmUuYWMg
fCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IDJmZTA3ZmRj
Yi4uMjkwMmY5NTMzIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFj
CkBAIC0xODEzLDcgKzE4MTMsNyBAQCBmaQogCiBpZiB0ZXN0IHgiJHN0YXJmaWVsZF9leGN1c2Ui
ID0geDsgdGhlbgogICAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5n
ejsgZG8KLSAgICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21p
c2MgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZS90dGYtZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMv
ZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5cGU7IGRvCisgICAgIGZvciBkaXIgaW4gLiAv
dXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5
cGUvdHRmLWRlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL2RlamF2dSAvdXNyL3NoYXJlL2ZvbnRzL3Ry
dWV0eXBlIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9UVEYgL3Vzci9sb2NhbC9zaGFyZS9mb250
cy9kZWphdnUgL3Vzci9YMTFSNi9saWIvWDExL2ZvbnRzL1RURjsgZG8KICAgICAgICAgaWYgdGVz
dCAtZiAiJGRpci9EZWphVnVTYW5zLiRleHQiOyB0aGVuCiAgICAgICAgICAgREpWVV9GT05UX1NP
VVJDRT0iJGRpci9EZWphVnVTYW5zLiRleHQiCiAgICAgICAgICAgYnJlYWsgMgpAQCAtMTgzNSw3
ICsxODM1LDcgQEAgQUNfU1VCU1QoW0RKVlVfRk9OVF9TT1VSQ0VdKQogRk9OVF9TT1VSQ0U9CiAK
IGZvciBleHQgaW4gcGNmIHBjZi5neiBiZGYgYmRmLmd6IHR0ZiB0dGYuZ3o7IGRvCi0gIGZvciBk
aXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9u
dHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBl
L3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjOyBkbworICBmb3IgZGlyIGluIC4gL3Vzci9z
cmMgL3Vzci9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNyL3NoYXJlL2ZvbnRzL3VuaWZvbnQgL3Vz
ci9zaGFyZS9mb250cy91bmkgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZS91bmlmb250IC91c3Iv
c2hhcmUvZm9udHMvbWlzYyAvdXNyL3BrZy9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNyL2xvY2Fs
L3NoYXJlL2ZvbnRzL2dudS11bmlmb250IC91c3IvbG9jYWwvc2hhcmUvZm9udHMvdW5pZm9udDsg
ZG8KICAgICBpZiB0ZXN0IC1mICIkZGlyL3VuaWZvbnQuJGV4dCI7IHRoZW4KICAgICAgIG1kNT0i
JChtZDVzdW0gIiRkaXIvdW5pZm9udC4kZXh0Inxhd2sgJ3sgcHJpbnQgJDE7IH0nKSIKICAgICAg
ICMgUENGIGFuZCBCREYgZnJvbSB2ZXJzaW9uIDYuMyBpc24ndCBoYW5sZWQgcHJvcGVybHkgYnkg
bGliZnJlZXR5cGUuCi0tIAoyLjQyLjAKCg==
--000000000000c45cef060734eb78
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000c45cef060734eb78--

