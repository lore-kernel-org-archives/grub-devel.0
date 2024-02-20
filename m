Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86966C48BC3
	for <grub-devel@archiver.kernel.org>; Tue, 20 Feb 2024 10:15:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rcN9S-0002iy-5K; Tue, 20 Feb 2024 05:15:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rcN9Q-0002iR-70
 for grub-devel@gnu.org; Tue, 20 Feb 2024 05:15:00 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rcN9O-0005l8-JS
 for grub-devel@gnu.org; Tue, 20 Feb 2024 05:14:59 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2d1094b5568so69638561fa.1
 for <grub-devel@gnu.org>; Tue, 20 Feb 2024 02:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1708424095; x=1709028895; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=/nz/RGaE5qffDSLhQN9+otR1RfA3GE0ROA2Y0/zl3ww=;
 b=b2N2yJclER0KqRB6T5GSqh1MAAEXXLcIimDXOnaKXuClHxbfKcGtGLZwGPjH+1sLor
 jAzv+V/Hpt4OmemCxGTbaDIyOlyQ4ns2uNRusllrj6EufP1PzRsdMwvLPJUMWlsJHHPW
 /ZVJET20EJRDo+c6sMfOm4ym1XwJmnkJ2VhxNg5li49C3qPFKEEkC5dHpjWKf4CqdV/I
 jLdLnaY5FZdY7TO7hrpG22E864Pw7kSV5j8I1foUdCftoPcIWzPL2g5HC2FrAeQCDD1N
 IuK0tDvG5uwKB8w0O7+oGfjAtBefgvSFeqcvX75KES21/RtJB4rCBXSBtjm+pU11S/om
 mj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708424095; x=1709028895;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/nz/RGaE5qffDSLhQN9+otR1RfA3GE0ROA2Y0/zl3ww=;
 b=AlZiFOXDvih8EiUfhXUx2DhH5akpc8aCZ3/BsNEtTbPhjIXCZEuJz+hvvAnh/UwG3P
 ImeE5uQj94XjQzcySYvpIcE51I8ZxnRj+ivmuuHTh/wuYlykPAsbW+LHFHV+lKRLcMIu
 6Kozmb6aB93ryfLB9/or/owk1TGESdyYhIvSf5ey7TGcVB7WUf0A2IdglhxgvoZgcP0H
 ij4oKqYLgkoPtMSQAD4mTtERH9GFW+JIOpGD2iqvjZ2q80N+yEQAQ0PRVDkC43et+wko
 ypgakZL+ZudTSDct8sNvsQynRwXyknfO/Rm4yVb1h1ns0hLmLyMgXnaYQcJglPHMt8Bg
 tqqw==
X-Gm-Message-State: AOJu0YzFWOH/LOJ3+d4RfKRcrOAlNrtqIs8OWajehzePIupCzkC8anmc
 Enf1AH+27fvxld157tuagPOH3eR2my4X4MNHojGTOWtE/KL6Ub4yoICBUwXLtrhrG+lDH9Lih4/
 39p8yR5XlfMc1IeD8gGq8JHdzDN/cOIXMRGs=
X-Google-Smtp-Source: AGHT+IEsp/YKw2zAMgaFhqKu8pND5XrNrU4770VPCyDvgjoiuL/sj4cWEVY+17XGczyGVuqFRvFDL3Aa5mRXayC85ww=
X-Received: by 2002:a2e:b0d1:0:b0:2d2:39d4:412b with SMTP id
 g17-20020a2eb0d1000000b002d239d4412bmr3280363ljl.8.1708424094507; Tue, 20 Feb
 2024 02:14:54 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 20 Feb 2024 13:14:42 +0300
Message-ID: <CAEaD8JMZ2RgZfWS-o7LbttYXsu9wtU=kXEQDboWm9qywXMYFBA@mail.gmail.com>
Subject: [PATCH] MULTIBOOT: Fix handling of errors in broken aout-kludge
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000004777d40611cd7b82"
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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

--0000000000004777d40611cd7b82
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000004777d40611cd7b82
Content-Type: application/octet-stream; 
	name="0001-MULTIBOOT-Fix-handling-of-errors-in-broken-aout-klud.patch"
Content-Disposition: attachment; 
	filename="0001-MULTIBOOT-Fix-handling-of-errors-in-broken-aout-klud.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lsu7l3zy0>
X-Attachment-Id: f_lsu7l3zy0

RnJvbSA1NzFmNjEwZDU5OWQwMjJkODJlNWU5NGMwY2Y1ZDU5NjI4OWJhNjZhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAyNyBKYW4gMjAyNCAwMTo0Njo1NiArMDMwMApTdWJqZWN0OiBbUEFUQ0hd
IE1VTFRJQk9PVDogRml4IGhhbmRsaW5nIG9mIGVycm9ycyBpbiBicm9rZW4gYW91dC1rbHVkZ2UK
CkN1cnJlbnQgY29kZSBpbiBzb21lIGNvZGVwYXRocyBuZWl0aGVyIGRpc2NhcmRzIG5vciByZXBv
cnRzCmVycm9ycy4gUHJvcGVybHkgc3VyZmFjZSB0aGUgZXJyb3IKClNpZ25lZC1vZmYtYnk6IFZs
YWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9sb2Fk
ZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMgfCA3ICsrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRl
ci9pMzg2L211bHRpYm9vdF9tYmkuYyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3Rf
bWJpLmMKaW5kZXggZmFlNWQ2ZmI4Li5jZTEzODFmMDUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9s
b2FkZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L211
bHRpYm9vdF9tYmkuYwpAQCAtNjksNyArNjksNiBAQCBzdGF0aWMgZ3J1Yl9lcnJfdAogbG9hZF9r
ZXJuZWwgKGdydWJfZmlsZV90IGZpbGUsIGNvbnN0IGNoYXIgKmZpbGVuYW1lLAogCSAgICAgY2hh
ciAqYnVmZmVyLCBzdHJ1Y3QgbXVsdGlib290X2hlYWRlciAqaGVhZGVyKQogewotICBncnViX2Vy
cl90IGVycjsKICAgbWJpX2xvYWRfZGF0YV90IG1sZDsKIAogICBtbGQuZmlsZSA9IGZpbGU7CkBA
IC04MSwxMiArODAsMTUgQEAgbG9hZF9rZXJuZWwgKGdydWJfZmlsZV90IGZpbGUsIGNvbnN0IGNo
YXIgKmZpbGVuYW1lLAogCiAgIGlmIChncnViX211bHRpYm9vdF9xdWlya3MgJiBHUlVCX01VTFRJ
Qk9PVF9RVUlSS19CQURfS0xVREdFKQogICAgIHsKKyAgICAgIGdydWJfZXJyX3QgZXJyOwogICAg
ICAgZXJyID0gZ3J1Yl9tdWx0aWJvb3RfbG9hZF9lbGYgKCZtbGQpOwogICAgICAgaWYgKGVyciA9
PSBHUlVCX0VSUl9OT05FKSB7CiAJcmV0dXJuIEdSVUJfRVJSX05PTkU7CiAgICAgICB9CiAgICAg
ICBpZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fT1MgJiYgKGhlYWRlci0+ZmxhZ3MgJiBNVUxU
SUJPT1RfQU9VVF9LTFVER0UpKQotCWdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworCWdydWJf
ZXJybm8gPSBlcnIgPSBHUlVCX0VSUl9OT05FOworICAgICAgaWYgKGVycikKKwlyZXR1cm4gZXJy
OwogICAgIH0KICAgaWYgKGhlYWRlci0+ZmxhZ3MgJiBNVUxUSUJPT1RfQU9VVF9LTFVER0UpCiAg
ICAgewpAQCAtOTcsNiArOTksNyBAQCBsb2FkX2tlcm5lbCAoZ3J1Yl9maWxlX3QgZmlsZSwgY29u
c3QgY2hhciAqZmlsZW5hbWUsCiAgICAgICBncnViX3NpemVfdCBjb2RlX3NpemU7CiAgICAgICB2
b2lkICpzb3VyY2U7CiAgICAgICBncnViX3JlbG9jYXRvcl9jaHVua190IGNoOworICAgICAgZ3J1
Yl9lcnJfdCBlcnI7CiAKICAgICAgIGlmIChoZWFkZXItPmJzc19lbmRfYWRkcikKIAljb2RlX3Np
emUgPSAoaGVhZGVyLT5ic3NfZW5kX2FkZHIgLSBoZWFkZXItPmxvYWRfYWRkcik7Ci0tIAoyLjM5
LjIKCg==
--0000000000004777d40611cd7b82
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000004777d40611cd7b82--

