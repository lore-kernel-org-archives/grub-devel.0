Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5FA61C25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:05:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASik-00030j-8z; Fri, 24 May 2024 07:04:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASih-0002zB-Fk
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:19 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASif-0001eR-Ne
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:19 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2B3FF40130
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548654;
 bh=J+0nFeB+YfBpklhclFG7zC8soLZ6NPV24n9hEDk/+XA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=b5ZwGghBPm21SJRkILv41rMB5x0NJ19KCeKaFX6MfR86+lHLOXY2dRCZJm7b77ODb
 zd9q34A4XXjR5i913Vo6c88BmzK2qr54QCX5LL1abkiz8PIW0FeuoJa0IsiSHWeO3X
 x52tMWRQLF7eZQvfiy/xuw+vEz3VFtv4B2fytEMFIKZUV5HXurhpBlkZmvSw2vznXk
 Pm1uwwyNFj+Kii4zvuT1cx3pzshlH6y5UaNyXtuiWpHHDJlLFNsOvO1O7SAKXk1C5u
 PqBVpWMeUGZ1LmpE/lSylDmn33n1UY+LubgNoVqYxcnVYn/XYxR32imoyd+n7tv6QL
 PCPd4mEDYCX3A==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-3550220c37bso32098f8f.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:14 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548652; x=1717153452;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=J+0nFeB+YfBpklhclFG7zC8soLZ6NPV24n9hEDk/+XA=;
 b=pdiNdyqVFPMaQT/rIcjxckSzWytE2f6oOnh5Up/29NZbQPJDqzyJHbdzdV6Zn4FHy1
 gTS9l79qUq383tUHtDh2UAyYSAwzjhvFl47n/J2Ed4lIJtusYykIgc2fJamJ4VtKaqxb
 qOpuWVrxvwKzJEbNobeZanspjvUzoMBIbhuPdqlGzTEqM1TBlqvRIziIm4LDdkJHD7aa
 V5qHdBsRsetdiYPjza72ckF2Hck09ezwzkjmmzgtfcXjP+ODc3Hx7fFVp+9HNBnP4hGm
 w46oGjtoyTUni8i2sIX1rdnAD0etaVpMP6gkjQfqfJF65WZr0H9UJiBweOn0QVGmo8Uv
 SWKA==
X-Gm-Message-State: AOJu0YzD253RX+Yd8220Tj43/vLfU0RR9jHxeXpG5iT3ZiSB5jRqHETV
 Kr7TeaRLvLoDbtjlWrm9s3BFjkrXnLZs3e1o3a/KvMCmEyJmQQ00pI/ezsQfcoR5T42hvu981pE
 3/L3TAHHVT+2sbQ8d/uA4gibSn3NdT92rcwqBeaRDueu0BAyudQI6XYabkyV/mHEvLzrRUNTFKH
 c=
X-Received: by 2002:adf:ed10:0:b0:346:46cf:9f78 with SMTP id
 ffacd0b85a97d-354f757bb3dmr4251481f8f.26.1716548652377; 
 Fri, 24 May 2024 04:04:12 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFJIm5+ryQHGe5ZeN79QXfJublZd43Xi59Guq96oTrHQNKI81Ua9eVy4By/HnpdSF6d/BjEHA==
X-Received: by 2002:adf:ed10:0:b0:346:46cf:9f78 with SMTP id
 ffacd0b85a97d-354f757bb3dmr4251462f8f.26.1716548652076; 
 Fri, 24 May 2024 04:04:12 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:11 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Laszlo Ersek <lersek@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 11/15] grub_dl_set_mem_attrs(): fix format string
Date: Fri, 24 May 2024 12:03:58 +0100
Message-Id: <20240524110402.203880-12-mate.kukri@canonical.com>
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

RnJvbTogTGFzemxvIEVyc2VrIDxsZXJzZWtAcmVkaGF0LmNvbT4KClRoZSBncnViX2RwcmludGYo
KSBjYWxsIGZvciBwcmludGluZyB0aGUgbWVzc2FnZQoKICB1cGRhdGluZyBhdHRyaWJ1dGVzIGZv
ciBHT1QgYW5kIHRyYW1wb2xpbmVzCgpwYXNzZXMgdGhlIGFyZ3VtZW50ICJtb2QtPm5hbWUiLCBi
dXQgdGhlIGZvcm1hdCBzdHJpbmcgZG9lc24ndCBhY2NlcHQgdGhhdAphcmd1bWVudC4KClByaW50
IHRoZSBtb2R1bGUgbmFtZSB0b28uCgpFeGFtcGxlIG91dHB1dDoKCj4ga2Vybi9kbC5jOjczNjog
dXBkYXRpbmcgYXR0cmlidXRlcyBmb3IgR09UIGFuZCB0cmFtcG9saW5lcyAoInZpZGVvX2ZiIikK
CkZpeGVzOiBhZDFiOTA0ZDMyNWIgKG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9hZGVk
IG1vZHVsZXMuKQpTaWduZWQtb2ZmLWJ5OiBMYXN6bG8gRXJzZWsgPGxlcnNla0ByZWRoYXQuY29t
PgooY2hlcnJ5IHBpY2tlZCBmcm9tIGNvbW1pdCBlZTU4ZGQ3MGQ2MjdkZjU0YjgwNmU5NDQwOTY3
M2ExMWNhYWI1YTVkKQpTaWduZWQtb2ZmLWJ5OiBKYW4gU2V0amUtRWlsZXJzIDxqYW4uc2V0amVl
aWxlcnNAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBj
YW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2RsLmMgfCAzICsrLQogMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2RsLmMgYi9ncnViLWNvcmUva2Vybi9kbC5jCmluZGV4IDA0MjAzM2E5MC4uNzhl
NTNiMDc4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9kbC5jCisrKyBiL2dydWItY29yZS9r
ZXJuL2RsLmMKQEAgLTY5Niw3ICs2OTYsOCBAQCBncnViX2RsX3NldF9tZW1fYXR0cnMgKGdydWJf
ZGxfdCBtb2QsIHZvaWQgKmVoZHIpCiAgICAgewogICAgICAgdGdzeiA9IEFMSUdOX1VQKHRnc3os
IGFyY2hfYWRkcmFsaWduKTsKIAotICAgICAgZ3J1Yl9kcHJpbnRmICgibW9kdWxlcyIsICJ1cGRh
dGluZyBhdHRyaWJ1dGVzIGZvciBHT1QgYW5kIHRyYW1wb2xpbmVzXG4iLAorICAgICAgZ3J1Yl9k
cHJpbnRmICgibW9kdWxlcyIsCisJCSAgICAidXBkYXRpbmcgYXR0cmlidXRlcyBmb3IgR09UIGFu
ZCB0cmFtcG9saW5lcyAoXCIlc1wiKVxuIiwKIAkJICAgIG1vZC0+bmFtZSk7CiAgICAgICBpZiAo
dGdhZGRyIDwgKGdydWJfYWRkcl90KW1vZC0+YmFzZSB8fAogICAgICAgICAgIHRnc3ogPiAoZ3J1
Yl9hZGRyX3QpLTEgLSB0Z2FkZHIgfHwKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
