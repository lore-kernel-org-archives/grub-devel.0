Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D176E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:58:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUHx-0003WC-LR; Sun, 08 Oct 2023 09:57:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUHo-0003Om-DE
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:57:36 -0400
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUHm-0001Fh-4f
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:57:35 -0400
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-58111e624bdso364301eaf.3
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:57:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773452; x=1697378252; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=j4jJpQQJKAvSPne0tWlTx8vvEImLg6p9xtGKVRpUGeA=;
 b=V228IXgUf/oEriDZxWE+GuN7k7h9Pe2T4NiKW2cHfMSM3eO6pxcx8bl5AI2J+f/s5+
 Hn5VhugnfaPY7V1LQna8cJS0QN1DPym5+xsGTraCv5dWiiIExIy6PpWrAZTW6vFuGiGp
 RaWmTCO+y9eD+Q3xBIk29uxwHwnZPHUwRxg7Zq2xxaMnogF+B0weDyiljE0kOdzSEEOs
 cgNQ/BhP5gFQFVA7udvUsR1XOXqOcGEpOxdWRg8yOJ/cr7IyAgVaVcazHaP4f/s4Ph99
 /GA+2U1PJaxdxLzLk2jYCfv5IESGQNkuIUcR40c9/AqYgJAflGVGsbiUleQaN96j6UMa
 Dq8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773452; x=1697378252;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=j4jJpQQJKAvSPne0tWlTx8vvEImLg6p9xtGKVRpUGeA=;
 b=UyCzxZjaDo3w5QAfaUNHn7JKXLgagTthNsdnagh5gqbddH2JMpkpGf8pdaGm7gFMBQ
 Yb+gSqJHgQsX+yicclygsIMw+J82gOpqNQMDigzkwH+pOzpiraA1K+D2kgUP0cUPv3o5
 pBtK7Mc/ZJdSuTF28Xwxw/p+bKvY4PIgvB/aqKYCFqnbnOwgIO/8gzNydGlZAD5SxYaK
 /EL3eb6P/hylYVnAsvoG6mXYZjC0rUj3rkiEfW0JvTbfy6hqGpu4+3AeF2f/YY36Lglj
 5Mr2qktijZG4bSp316Nv0BLvWE5jCeyhZZ3yha+Q15bUIHrI5LmrHwijSLibjmRbFnVH
 Q7+g==
X-Gm-Message-State: AOJu0Yxxcdr8LkrnX66mSRGXNK7R69MUaAhk5gmg/TGN47N+1m8NR348
 XO7zClEXONnpRWzURIR3RMhfVrmwaro3HuQxwhgudr1q/jRVhA==
X-Google-Smtp-Source: AGHT+IEfsf0zPLs/EAVPf0iRVlPptF08PgTWAwcX3ljHJCehdPtmw2XHIyjwWNfAHNFPhBYULjGdepC5TGiAQHdIQCw=
X-Received: by 2002:a05:6358:924:b0:14c:ff8a:6501 with SMTP id
 r36-20020a056358092400b0014cff8a6501mr16378199rwi.0.1696773452129; Sun, 08
 Oct 2023 06:57:32 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:57:19 +0200
Message-ID: <CAEaD8JNsM4bFSskYZ-QOOn2qfg12=9fBDFqsfnoP3NopM0MZnA@mail.gmail.com>
Subject: [PATCH 03/13] Fix compilation of generic/blocklist
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000e1a901060734daf7"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2f;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc2f.google.com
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

--000000000000e1a901060734daf7
Content-Type: multipart/alternative; boundary="000000000000e1a8ff060734daf5"

--000000000000e1a8ff060734daf5
Content-Type: text/plain; charset="UTF-8"



--000000000000e1a8ff060734daf5
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000e1a8ff060734daf5--

--000000000000e1a901060734daf7
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0003-Fix-compilation-of-generic-blocklist.patch"
Content-Disposition: attachment; 
	filename="0003-Fix-compilation-of-generic-blocklist.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f93f7711e897c851>
X-Attachment-Id: 18b0f93f7711e897c851

RnJvbSBmNjllZjgxZTI1ZDIxYzQwMWNiNjhlYzA2MWYzOTU5YmZjZTk5ODhhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwOTozMzo0NyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDMvMTNdIEZpeCBjb21waWxhdGlvbiBvZiBnZW5lcmljL2Jsb2NrbGlzdAoKLS0tCiBncnViLWNv
cmUvb3NkZXAvZ2VuZXJpYy9ibG9ja2xpc3QuYyB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysr
KystLQogMSBmaWxlIGNoYW5nZWQsIDI1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL29zZGVwL2dlbmVyaWMvYmxvY2tsaXN0LmMgYi9ncnViLWNv
cmUvb3NkZXAvZ2VuZXJpYy9ibG9ja2xpc3QuYwppbmRleCAyZDkwNDAzMDIuLjk3ZTQxNjg2NiAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2dlbmVyaWMvYmxvY2tsaXN0LmMKKysrIGIvZ3J1
Yi1jb3JlL29zZGVwL2dlbmVyaWMvYmxvY2tsaXN0LmMKQEAgLTMwLDYgKzMwLDI1IEBACiAKICNk
ZWZpbmUgTUFYX1RSSUVTCTUKIAorc3RydWN0IHdyYXBwZXJfaG9va19kYXRhCit7CisgIHZvaWQg
KCpjYWxsYmFjaykgKGdydWJfZGlza19hZGRyX3Qgc2VjdG9yLAorCQkgICAgdW5zaWduZWQgb2Zm
c2V0LAorCQkgICAgdW5zaWduZWQgbGVuZ3RoLAorCQkgICAgdm9pZCAqZGF0YSk7CisgIHZvaWQg
KmNhbGxiYWNrX2RhdGE7Cit9OworCitzdGF0aWMgZ3J1Yl9lcnJfdAorY2FsbGJhY2tfd3JhcHBl
ciAoZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3IsCisJCSAgdW5zaWduZWQgb2Zmc2V0LCB1bnNpZ25l
ZCBsZW5ndGgsCisJCSAgY2hhciAqYnVmLCB2b2lkICpkYXRhKQoreworICBzdHJ1Y3Qgd3JhcHBl
cl9ob29rX2RhdGEgKndyYXAgPSBkYXRhOworICB3cmFwLT5jYWxsYmFjayhzZWN0b3IsIG9mZnNl
dCwgbGVuZ3RoLCB3cmFwLT5jYWxsYmFja19kYXRhKTsKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7
Cit9CisKIHZvaWQKIGdydWJfaW5zdGFsbF9nZXRfYmxvY2tsaXN0IChncnViX2RldmljZV90IHJv
b3RfZGV2LAogCQkJICAgIGNvbnN0IGNoYXIgKmNvcmVfcGF0aCwgY29uc3QgY2hhciAqY29yZV9p
bWcsCkBAIC00Myw2ICs2MiwxMCBAQCBncnViX2luc3RhbGxfZ2V0X2Jsb2NrbGlzdCAoZ3J1Yl9k
ZXZpY2VfdCByb290X2RldiwKICAgaW50IGk7CiAgIGNoYXIgKnRtcF9pbWc7CiAgIGNoYXIgKmNv
cmVfcGF0aF9kZXY7CisgIHN0cnVjdCB3cmFwcGVyX2hvb2tfZGF0YSB3cmFwX2hvb2tfZGF0YSA9
IHsKKyAgICAuY2FsbGJhY2sgPSBjYWxsYmFjaywKKyAgICAuY2FsbGJhY2tfZGF0YSA9IGhvb2tf
ZGF0YQorICB9OwogCiAgIGNvcmVfcGF0aF9kZXYgPSBncnViX21ha2Vfc3lzdGVtX3BhdGhfcmVs
YXRpdmVfdG9faXRzX3Jvb3QgKGNvcmVfcGF0aCk7CiAKQEAgLTEyMCw4ICsxNDMsOCBAQCBncnVi
X2luc3RhbGxfZ2V0X2Jsb2NrbGlzdCAoZ3J1Yl9kZXZpY2VfdCByb290X2RldiwKICAgaWYgKCEg
ZmlsZSkKICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIGdydWJfZXJybXNnKTsKIAotICBmaWxl
LT5yZWFkX2hvb2sgPSBjYWxsYmFjazsKLSAgZmlsZS0+cmVhZF9ob29rX2RhdGEgPSBob29rX2Rh
dGE7CisgIGZpbGUtPnJlYWRfaG9vayA9IGNhbGxiYWNrX3dyYXBwZXI7CisgIGZpbGUtPnJlYWRf
aG9va19kYXRhID0gJndyYXBfaG9va19kYXRhOwogICBpZiAoZ3J1Yl9maWxlX3JlYWQgKGZpbGUs
IHRtcF9pbWcsIGNvcmVfc2l6ZSkgIT0gKGdydWJfc3NpemVfdCkgY29yZV9zaXplKQogICAgIGdy
dWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZmFpbGVkIHRvIHJlYWQgdGhlIHNlY3RvcnMgb2YgdGhl
IGNvcmUgaW1hZ2UiKSk7CiAKLS0gCjIuNDIuMAoK
--000000000000e1a901060734daf7
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000e1a901060734daf7--

