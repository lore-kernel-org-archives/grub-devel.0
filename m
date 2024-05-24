Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 015A6C25B79
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:04:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASil-00031i-Re; Fri, 24 May 2024 07:04:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASij-000309-6k
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:21 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASih-0001fX-GV
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:20 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 4097C40133
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548654;
 bh=3p8E5M3yVpmoP4uIh6x8zx8iVIzeX18149onK7b7M98=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=idLslD+6Y+y2U7YEhLUGcxqDH7SW1NNkBsvSIl08kHKZhRQ/lfKSObbiW27wCuVlS
 8gOaa0OfXKjXNUkLRBs2JlrpR+oRAh319K9/ivurO6STgA5M6LNIgKGGZP7wvOTxkK
 KhM/vBgUbN2iRkizLju828MylWhKth8vtfzeXR56wXLZpV15hmxwNGQreRAnWuT0aa
 xrELGbtpIfoHbxeM4vtq01Tk3Us2mk+beFUDzUhitpkSTNM5sFLi/O4uUGrffsK2X9
 uCIANAMZA2Hyy96M2cqJAosJN5dE1tce1flWEaBGs/vyPpqiwq3oHdL91czj6db/Z9
 +KEviWe4pFhAA==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-354fc05816dso85239f8f.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548651; x=1717153451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=3p8E5M3yVpmoP4uIh6x8zx8iVIzeX18149onK7b7M98=;
 b=XAsPH0Mnx3+HAQnXD7vTakNZzyXgOTy6TOfVyU2aH1KJzDQTJhsdPCcyihCNsQn1Fh
 zMcmRo2zT6dtI0urNStfe+8ardjqlCakUs9GP47U9TooNxIAGRY1LMgJz6XrBmGYdBSH
 wEYi5cQrLVhEZh+YnOG+iDcLpyAdPwF4bCOLApaq7V6IZ0Ida3PdJvreLKvy6mvxc57M
 rLkNPjkBlAuqSjbjLQowWj3Q9rmApaXlNY89EMnUsonHmorXBLmSraSD0XKQIa87WBs2
 Lee0Nl0dKZQBJ1vKz4sSpVNSjIxOrXs8bZdVPUNfsoZ03gdUdHN5nw8RFFPFbXz7jGo3
 lcyg==
X-Gm-Message-State: AOJu0YzN6q4dzdOh8zEJx/S8WNFUcsRoPA0llZvEq4gKQjaWNKqBvkHN
 Eox4nXlHT+31i8I/K7T3qDSmPwZ7N2cuToLCUk+692xnMfUhW/dln8oUytxwT1m1Sab3SYz0wtK
 buhIAfSsNNqJz/jCBk9g6NhYNduCEQstfsVrHHWgS07gbwe/E+xr4Zh7cSmcgOYh5Uan3imjfQ6
 k=
X-Received: by 2002:adf:f204:0:b0:354:db70:c7aa with SMTP id
 ffacd0b85a97d-35526c5579amr1269051f8f.34.1716548650991; 
 Fri, 24 May 2024 04:04:10 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGP5+apkXpnGYZ+Ort2mpv21T0j0x1v8JFyCnW2Pu4TDDsqIoh9kzHFhj18VuHd+uvu9XfM2A==
X-Received: by 2002:adf:f204:0:b0:354:db70:c7aa with SMTP id
 ffacd0b85a97d-35526c5579amr1269039f8f.34.1716548650758; 
 Fri, 24 May 2024 04:04:10 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:10 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Laszlo Ersek <lersek@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 09/15] grub_dl_load_segments(): page-align the tramp/GOT areas
 too
Date: Fri, 24 May 2024 12:03:56 +0100
Message-Id: <20240524110402.203880-10-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

RnJvbTogTGFzemxvIEVyc2VrIDxsZXJzZWtAcmVkaGF0LmNvbT4KClRoZSB0cmFtcC9HT1Qgd3Jp
dGUtcHJvdGVjdGlvbiBpbiBncnViX2RsX3NldF9tZW1fYXR0cnMoKSByZXF1aXJlcyB0aGF0CnRo
ZSB0cmFtcC9HT1QgYXJlYXMgb2YgdGhlIG1vZHVsZSBpbWFnZSAqbm90KiBzaGFyZSBhIHBhZ2Ug
d2l0aCBhbnkgb3RoZXIKbWVtb3J5IGFsbG9jYXRpb25zLiBQYWdlLWFsaWduIHRoZSB0cmFtcC9H
T1QgYXJlYXMsIHdoaWxlIHNhdGlzZnlpbmcgdGhlaXIKaW50cmluc2ljIGFsaWdubWVudCByZXF1
aXJlbWVudHMgdG9vLgoKRml4ZXM6IDg4N2YxZDhmYTk3NiAobW9kdWxlczogbG9hZCBtb2R1bGUg
c2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3NlcykKRml4ZXM6IGFkMWI5MDRkMzI1YiAo
bng6IHNldCBwYWdlIHBlcm1pc3Npb25zIGZvciBsb2FkZWQgbW9kdWxlcy4pClNpZ25lZC1vZmYt
Ynk6IExhc3psbyBFcnNlayA8bGVyc2VrQHJlZGhhdC5jb20+CihjaGVycnkgcGlja2VkIGZyb20g
Y29tbWl0IGMzNTY5ZTRhMjQ1YzIxYTM4MDZjYTEyMmVlODhkYTdjOTFkM2Q0NTQpClNpZ25lZC1v
ZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUuY29tPgoKIENv
bmZsaWN0czoKCWdydWItY29yZS9rZXJuL2RsLmMgKG9idmlvdXMpCgpTaWduZWQtb2ZmLWJ5OiBN
YXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4v
ZGwuYyB8IDI0ICsrKysrKysrKysrKysrKystLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE2IGlu
c2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
ZGwuYyBiL2dydWItY29yZS9rZXJuL2RsLmMKaW5kZXggMjc4NGZhZTdhLi45ZjMxYWQzYjkgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2RsLmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwpA
QCAtMjI4LDcgKzIyOCw5IEBAIGdydWJfZGxfbG9hZF9zZWdtZW50cyAoZ3J1Yl9kbF90IG1vZCwg
Y29uc3QgRWxmX0VoZHIgKmUpCiAjaWYgIWRlZmluZWQgKF9faTM4Nl9fKSAmJiAhZGVmaW5lZCAo
X194ODZfNjRfXykgJiYgIWRlZmluZWQoX19yaXNjdikgJiYgXAogICAhZGVmaW5lZCAoX19sb29u
Z2FyY2hfXykKICAgZ3J1Yl9zaXplX3QgdHJhbXA7CisgIGdydWJfc2l6ZV90IHRyYW1wX2FsaWdu
OwogICBncnViX3NpemVfdCBnb3Q7CisgIGdydWJfc2l6ZV90IGdvdF9hbGlnbjsKICAgZ3J1Yl9l
cnJfdCBlcnI7CiAjZW5kaWYKICAgY2hhciAqcHRyOwpAQCAtMjYwLDEyICsyNjIsMTggQEAgZ3J1
Yl9kbF9sb2FkX3NlZ21lbnRzIChncnViX2RsX3QgbW9kLCBjb25zdCBFbGZfRWhkciAqZSkKICAg
ZXJyID0gZ3J1Yl9hcmNoX2RsX2dldF90cmFtcF9nb3Rfc2l6ZSAoZSwgJnRyYW1wLCAmZ290KTsK
ICAgaWYgKGVycikKICAgICByZXR1cm4gZXJyOwotICB0c2l6ZSArPSBBTElHTl9VUCAodHJhbXAs
IEdSVUJfQVJDSF9ETF9UUkFNUF9BTElHTik7Ci0gIGlmICh0YWxpZ24gPCBHUlVCX0FSQ0hfRExf
VFJBTVBfQUxJR04pCi0gICAgdGFsaWduID0gR1JVQl9BUkNIX0RMX1RSQU1QX0FMSUdOOwotICB0
c2l6ZSArPSBBTElHTl9VUCAoZ290LCBHUlVCX0FSQ0hfRExfR09UX0FMSUdOKTsKLSAgaWYgKHRh
bGlnbiA8IEdSVUJfQVJDSF9ETF9HT1RfQUxJR04pCi0gICAgdGFsaWduID0gR1JVQl9BUkNIX0RM
X0dPVF9BTElHTjsKKyAgdHJhbXBfYWxpZ24gPSBHUlVCX0FSQ0hfRExfVFJBTVBfQUxJR047Cisg
IGlmICh0cmFtcF9hbGlnbiA8IGFyY2hfYWRkcmFsaWduKQorICAgIHRyYW1wX2FsaWduID0gYXJj
aF9hZGRyYWxpZ247CisgIHRzaXplICs9IEFMSUdOX1VQICh0cmFtcCwgdHJhbXBfYWxpZ24pOwor
ICBpZiAodGFsaWduIDwgdHJhbXBfYWxpZ24pCisgICAgdGFsaWduID0gdHJhbXBfYWxpZ247Cisg
IGdvdF9hbGlnbiA9IEdSVUJfQVJDSF9ETF9HT1RfQUxJR047CisgIGlmIChnb3RfYWxpZ24gPCBh
cmNoX2FkZHJhbGlnbikKKyAgICBnb3RfYWxpZ24gPSBhcmNoX2FkZHJhbGlnbjsKKyAgdHNpemUg
Kz0gQUxJR05fVVAgKGdvdCwgZ290X2FsaWduKTsKKyAgaWYgKHRhbGlnbiA8IGdvdF9hbGlnbikK
KyAgICB0YWxpZ24gPSBnb3RfYWxpZ247CiAjZW5kaWYKIAogI2lmZGVmIEdSVUJfTUFDSElORV9F
TVUKQEAgLTMyNiwxMSArMzM0LDExIEBAIGdydWJfZGxfbG9hZF9zZWdtZW50cyAoZ3J1Yl9kbF90
IG1vZCwgY29uc3QgRWxmX0VoZHIgKmUpCiAgICAgfQogI2lmICFkZWZpbmVkIChfX2kzODZfXykg
JiYgIWRlZmluZWQgKF9feDg2XzY0X18pICYmICFkZWZpbmVkKF9fcmlzY3YpICYmIFwKICAgIWRl
ZmluZWQgKF9fbG9vbmdhcmNoX18pCi0gIHB0ciA9IChjaGFyICopIEFMSUdOX1VQICgoZ3J1Yl9h
ZGRyX3QpIHB0ciwgR1JVQl9BUkNIX0RMX1RSQU1QX0FMSUdOKTsKKyAgcHRyID0gKGNoYXIgKikg
QUxJR05fVVAgKChncnViX2FkZHJfdCkgcHRyLCB0cmFtcF9hbGlnbik7CiAgIG1vZC0+dHJhbXAg
PSBwdHI7CiAgIG1vZC0+dHJhbXBwdHIgPSBwdHI7CiAgIHB0ciArPSB0cmFtcDsKLSAgcHRyID0g
KGNoYXIgKikgQUxJR05fVVAgKChncnViX2FkZHJfdCkgcHRyLCBHUlVCX0FSQ0hfRExfR09UX0FM
SUdOKTsKKyAgcHRyID0gKGNoYXIgKikgQUxJR05fVVAgKChncnViX2FkZHJfdCkgcHRyLCBnb3Rf
YWxpZ24pOwogICBtb2QtPmdvdCA9IHB0cjsKICAgbW9kLT5nb3RwdHIgPSBwdHI7CiAgIHB0ciAr
PSBnb3Q7Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
