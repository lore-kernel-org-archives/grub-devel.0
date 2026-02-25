Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03885F55436
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 00:49:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vv35Z-0005Ko-8B; Tue, 24 Feb 2026 19:49:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35X-0005Kf-AH
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:15 -0500
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vv35V-00048H-Us
 for grub-devel@gnu.org; Tue, 24 Feb 2026 19:49:15 -0500
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-899b08be919so8293536d6.0
 for <grub-devel@gnu.org>; Tue, 24 Feb 2026 16:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771980552; x=1772585352; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Y0esw+gMoLFCpFsr1iHBksYySgXCSsQL9a1w7Udop/c=;
 b=JTbybV1Oi0J0HUyb8In3n62UUcmL9TFRj8L2VNE7o1H1iuHgYWENY2o+6dQ2jh4aWN
 mrAxbY715/xsL/NcOXAD8t2+Tt7hcuJnrm+1+Y4SjAL879oxjKCV+4lhJj3+cbssYwsq
 kcz8Ny15UoaLEU0eccPMjdN1xGtDzag27e7p90WnaHcOo3zNbgk3Ac9k+XOwJOJ79EjV
 Ccv3ot//MYHbfu4p1m6/cMwHXXYvejdGL/l0gdiwvk3sJfR04z1kY+xcE3rF3GBtTJbS
 tjAfGkkUk04Wf6QoJgw46DttmMcyklDah6D+nbpqvqdJnlfqubNt+1lFFRxLgedDahv8
 EdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771980552; x=1772585352;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y0esw+gMoLFCpFsr1iHBksYySgXCSsQL9a1w7Udop/c=;
 b=K306L8rFA+BmSbWKuYA/x02H4Th7v55qq2zN/HKjVkpcON7+gXMZ+ZCQvc7SW6hRp6
 Zc7Yw/pdvvHnh6cTbEX0jagcHJ+nj51y6ZUjlcnhoRmdnwlMsFTIcxVTGBjb0omjVjsx
 DWuS5LzgwRiYkdii6hqsHrFBv0YBChmNRBxqFWWeEnHx2OMXG/a05Z9FuuB67IRJ95gS
 yZmn40T9jVCak2GopUuFUuNhkj0dzuwGWUlv5pFkwsvftIqbJnPln5P1pzSlXLYuekTz
 JZ82fpojcUeP2OcuAkIF9yD71K0zYzohLjv5WvJ0I8u83n/uN2j94nu3za4RbJQ11woE
 OV0g==
X-Gm-Message-State: AOJu0Ywv1WTZA7+Rbc7Y7ITWagIktev4h/Sg6ZVJC9gNXP6mWc+5cd03
 ncPumcF7SMnMqKUr65GDvXUxH3CO51GJ4FyG/p6aqAHPXjup7IwpfBIIohdY1g==
X-Gm-Gg: ATEYQzzHRiZ2xVg5RgU+r1bJLO9nspRP4m6pGF/6ryCJEygfwun+KVoEOGPYnL5CqFQ
 j4xhz9T2uA89fBhua38MkhIAVL1IoozTJZ7JRhez4ZrKKXY8Twi9bHRzi/vrPzL+my7u+BmX9rb
 L6thNUzH1UjB1i3w1sgNfEsYkPkvI54qBjl/x/4vvzpckXxFBffY5kNpaRwvTxAG4bDLX/cGPa+
 5TCyR5pry33CBUGlriYtKBISee1dMsxQEDtyoMHRlnOBzdbXgh9TbH/QoNi1nlXMJDukrVEr7Qs
 Y95XqV8xFT4vyrvOD5y7qJC1MhhBpQRDFtjEYL7AY5xPZ8vV3gaq7LcRD2ccVUA95hZaP/HFh95
 kVZP83Npyl77LP5dn3ATynkbemqISDz/t2ztrzCytwU7sknmBwN7tOVz7jzVZpPpe7QFs319yE0
 br48ukjGPrrdQ3+FpdWiaBwqSMnTM2OHUaBZ4=
X-Received: by 2002:a05:6214:cc4:b0:895:493c:ae51 with SMTP id
 6a1803df08f44-899b8a14861mr6873106d6.37.1771980552115; 
 Tue, 24 Feb 2026 16:49:12 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8997c8adf68sm103190396d6.20.2026.02.24.16.49.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Feb 2026 16:49:11 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>,
	dkiper@net-space.pl
Subject: [PATCH v2 0/4] C23 string func() handling updates
Date: Tue, 24 Feb 2026 19:48:38 -0500
Message-ID: <cover.1771980262.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2l0aCBDMjMsIHRoZSBmb2xsb3dpbmcgMTIgZnVuY3Rpb25zIHdlcmUgdXBkYXRlZCB0byBoYXZl
ICdjb25zdC1hd2FyZScKcmV0dXJuIHR5cGVzOgoKYnNlYXJjaCgpLCBic2VhcmNoX3MoKSwgbWVt
Y2hyKCksIHN0cmNocigpLCBzdHJwYnJrKCksIHN0cnJjaHIoKSwKc3Ryc3RyKCksIHdjc2Nocigp
LCB3Y3NwYnJrKCksIHdjc3JjaHIoKSwgd2Nzc3RyKCksIGFuZCB3bWVtY2hyKCkuCgpPZiB0aGVz
ZSBmdW5jdGlvbnMsIHN0cmNocigpLCBzdHJwYnJrKCksIHN0cnJjaHIoKSwgYW5kIHN0cnN0cigp
LCBhcmUKdXNlZCB3aXRoaW4gR1JVQiwgYW5kIGZvciAzIG9mIHRoZXNlIGZ1bmN0aW9ucywgc3Ry
Y2hyKCksIHN0cnJjaHIoKSwgYW5kCnN0cnN0cigpLCBzb21lIG9mIHRoZWlyIGNhbGxzIHdpdGhp
biBHUlVCIGFyZSBub3cgcmVzdWx0aW5nIGluCmNvbXBpbGUtdGltZSBlcnJvcnMgZHVlIHRvIHRo
ZSBDMjMgY2hhbmdlcyBhbmQgJ2Rpc2NhcmRpbmcgcXVhbGlmaWVyJwplcnJvcnMuIFRoZSBlcnJv
cnMgYXJlIGdlbmVyYXRlZCBieSBlbGV2YXRpbmcgJ2Rpc2NhcmRpbmcgcXVhbGlmaWVyJwp3YXJu
aW5ncyB0byBlcnJvci1sZXZlbC4gQSBwcm9tb3Rpb24gR1JVQidzIGJ1aWxkIHN5c3RlbSBkZWZh
dWx0cyB0bwpkb2luZy4KCk1vc3Qgb2YgdGhlIGNoYW5nZXMgdGhpcyBwYXRjaCBzZXJpZXMgbWFr
ZXMgdG8gZml4IHRoZXNlIGVycm9ycyBhcmUKc2ltcGxlIGFuZCBvbmx5IHJlcXVpcmluZyBjaGFu
Z2luZyBhIHZhcmlhYmxlJ3MgdHlwZSBmcm9tICdjaGFyIConIHRvCidjb25zdCBjaGFyIConLiAg
SG93ZXZlciwgdGhlIGNoYW5nZXMgaW4gb2ZwYXRoLmMgYXJlIG1vcmUgaW52b2x2ZWQgYXMKdGhl
eSBhbHNvIHVwZGF0ZSB0aGUgd2F5IGxlbmd0aHMgYXJlIGNhbGN1bGF0ZWQgYW5kICpwcmludGYo
KSBmdW5jdGlvbnMKYXJlIGNhbGxlZCBhcyBhIHJlc3VsdCBvZiB0aGVzZSBDMjMgY2hhbmdlcy4K
CkZ1cnRoZXJtb3JlLCB0aGUgY2hhbmdlcyBhcmUgbmVlZGVkIGFzIEMgcnVudGltZSBsaWJyYXJp
ZXMsIG5vdGFibHkKZ2xiYyBzdGFydGluZyB3aXRoIHZlcnNpb24gMi40MywgYXJlIGltcGxlbWVu
dGluZyB0aGUgY2hhbmdlcyB0aGUgQzIzCnN0YW5kYXJkIHJlcXVpcmVzLgoKU2lnbmVkLW9mZi1i
eTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KCk5pY2hvbGFzIFZpbnNv
biAoNCk6CiAgZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jOiBVcGRhdGUgc3Ryc3RyKCkg
Y2FsbHMKICBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmM6IGNvcnJlY3QgcGF0aF9zaXpl
IGNhbGN1bGF0aW9uCiAgdXRpbC9wcm9iZS5jOiBzYXZlIHN0cnJjaHIoKSByZXQgdmFsIHRvIGNv
bnN0IGRhdGEgcHRyLgogIHV0aWwvcmVzb2x2ZS5jOiBTYXZlIHN0cltyXWNocigpIHJldCB2YWwg
dG8gY29uc3QgZGF0YSBwdHIKCiBncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMgfCAyNSAr
KysrKysrKysrKystLS0tLS0tLS0tLS0tCiB1dGlsL3Byb2JlLmMgICAgICAgICAgICAgICAgICAg
fCAgNiArKystLS0KIHV0aWwvcmVzb2x2ZS5jICAgICAgICAgICAgICAgICB8IDEwICsrKysrLS0t
LS0KIDMgZmlsZXMgY2hhbmdlZCwgMjAgaW5zZXJ0aW9ucygrKSwgMjEgZGVsZXRpb25zKC0pCgot
LSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
