Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CD6BD3C911
	for <grub-devel@archiver.kernel.org>; Sat, 19 Oct 2024 13:30:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t29Wd-0004fm-Mh; Sat, 19 Oct 2024 09:29:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29Wd-0004fe-3J
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:29:47 -0400
Received: from mail-io1-xd2b.google.com ([2607:f8b0:4864:20::d2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t29Wb-0006Xy-DM
 for grub-devel@gnu.org; Sat, 19 Oct 2024 09:29:46 -0400
Received: by mail-io1-xd2b.google.com with SMTP id
 ca18e2360f4ac-83abc039b25so54001739f.0
 for <grub-devel@gnu.org>; Sat, 19 Oct 2024 06:29:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729344584; x=1729949384; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ll/XXLrCQxPBZusRjsN8kF1yC3Edemvz229vS7cvSVw=;
 b=HORYuHzjo1Rw/NLLrwJiKL1TIlvhpDyNAoZY5wLbBpsdz5QH4eKcphgF1FXxgByVRw
 0G57JpAjrrWbOzaBPjZJWAI29brAJp5J0L/BlWiUnSjt5touk7vIxd2paKxa4HeVvUyj
 Acgi9W/Orm5GcHFbDvjDY4nxdTBDLbu/BQqoPvqm4Fkv6FaeuRQKSE/wfxMAQazi7BMn
 lmp2jHrH9OdSvM2PZqJY1YtPVmpaZ/kUiTKkSXH4GbGTtTLvpIymVd3tHMej49TD2tU3
 G4dFfNcRv+xeENsA+3UNlgCvtrCgwctLeO3jmNpLJrc3Art4HPkzdKjmpoVMi06jF1aC
 KAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729344584; x=1729949384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ll/XXLrCQxPBZusRjsN8kF1yC3Edemvz229vS7cvSVw=;
 b=UkTMimzMLysAyCaUXpqSS81IuRsTXPT03KC9mznul+o72e9VEeCW5W3/dHyw3ytcfI
 GFBWGLIH7MKv4X6fTgwY7Kt4gVWxFCioouchi85Lo+FkUXvp4J5wCNixLrILXeWGrQjZ
 9QqAblBVq4VbejpcQKrPv28bi2RWxcG3tYsdyj+lF+U1a0LVsJ35VrKKK/9VVv6PG3Lc
 F6kylfSGLM0vSjT2or6TNvbDEvSZcpIHSXBSVGjS+APwgFLcaXjawxb9GJQXSZ8ALToS
 0QlsiwW+vW7/aWLaIZEA9U6CZ2iMmNVUdiaYaAzH7iTfNbklhotlpmn9atI7Nk5lPHLR
 LShA==
X-Gm-Message-State: AOJu0YwbzQEluI2joDtCdOiq0D8CLLYvToiOe1Pv8JTqdjT6SX6S955b
 O4CSRd5IhPVz2Bjw5ofXh2HpbEeVon0hmX/4OX2tHMm0y8j/Yyv4r5Wo4s+R
X-Google-Smtp-Source: AGHT+IFv1k3wmbJw13C7sZPcLFcMW/8mG38CyXq/eZ/9rqF4YDwR3lH44CvJhjB4Rz3D9S8nkZjEAA==
X-Received: by 2002:a05:6602:3fc4:b0:82d:13ce:2956 with SMTP id
 ca18e2360f4ac-83aba64624dmr518504239f.10.1729344583894; 
 Sat, 19 Oct 2024 06:29:43 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-83ab9d80d74sm97505039f.7.2024.10.19.06.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Oct 2024 06:29:43 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/1] docs: Small Fixes for Network, Secure Boot, PXE
Date: Sat, 19 Oct 2024 08:28:57 -0500
Message-Id: <20241019132857.10004-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241019132857.10004-1-adhamilt@gmail.com>
References: <20241019132857.10004-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2b;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Q2xvc2VzOiBodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NTQ0ODAKQ2xvc2VzOiBodHRw
czovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjIwMDQKQ2xvc2VzOiBodHRwczovL3NhdmFubmFo
LmdudS5vcmcvYnVncy8/NjUxNTIKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMzUgKysrKysrKysrKysrLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAy
MyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50
ZXhpCmluZGV4IDJlYTZjNTZkMS4uNzhkNDdmNDY3IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4
aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMjU3MSw3ICsyNTcxLDcgQEAgdmFsdWUgY29ycmVz
cG9uZHMgdG8gYSB2YWx1ZSBvbiB0aGUgY2xpZW50IG1hY2hpbmUuCiBAZXhhbXBsZQogQGdyb3Vw
CiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KFVVSUQgT0YgTUFDSElORSl9Ci1Ac2Ft
cHsoRldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KE1BQyBBRERSRVNTIE9GIE5JQyl9CitAc2FtcHso
RldQQVRIKX0vZ3J1Yi5jZmctMDEtQHNhbXB7KE1BQyBBRERSRVNTIE9GIE5JQyl9CiBAc2FtcHso
RldQQVRIKX0vZ3J1Yi5jZmctQHNhbXB7KElQdjQgT1IgSVB2NiBBRERSRVNTKX0KIEBzYW1weyhG
V1BBVEgpfS9ncnViLmNmZwogQGVuZCBncm91cApAQCAtMjU5Niw3ICsyNTk2LDcgQEAgSVBWNDog
MTAuMC4wLjEzMCAoMEEwMDAwODIpCiBAZXhhbXBsZQogQGdyb3VwCiBAc2FtcHsoRldQQVRIKX0v
Z3J1Yi5jZmctNzcyNmE2NzgtN2ZjMC00ODUzLWE0ZjYtYzg1YWMzNmExMjBhCi1Ac2FtcHsoRldQ
QVRIKX0vZ3J1Yi5jZmctNTItNTQtMDAtZWMtMzMtODEKK0BzYW1weyhGV1BBVEgpfS9ncnViLmNm
Zy0wMS01Mi01NC0wMC1lYy0zMy04MQogQHNhbXB7KEZXUEFUSCl9L2dydWIuY2ZnLTBBMDAwMDgy
CiBAc2FtcHsoRldQQVRIKX0vZ3J1Yi5jZmctMEEwMDAwOAogQHNhbXB7KEZXUEFUSCl9L2dydWIu
Y2ZnLTBBMDAwMApAQCAtMjY4MCw2ICsyNjgwLDkgQEAgVGhlIGRlZmF1bHQgaW50ZXJmYWNlJ3Mg
TUFDIGFkZHJlc3MuICBSZWFkLW9ubHkuICBUaGlzIGlzIGFsaWFzIGZvciB0aGUKIFRoZSBkZWZh
dWx0IHNlcnZlciB1c2VkIGJ5IG5ldHdvcmsgZHJpdmVzIChAcHhyZWZ7RGV2aWNlIHN5bnRheH0p
LiAgUmVhZC13cml0ZSwKIGFsdGhvdWdoIHNldHRpbmcgdGhpcyBpcyBvbmx5IHVzZWZ1bCBiZWZv
cmUgb3BlbmluZyBhIG5ldHdvcmsgZGV2aWNlLgogCitAaXRlbSBweGVfZGVmYXVsdF9zZXJ2ZXIK
K1RoaXMgcGVyZm9ybXMgdGhlIHNhbWUgZnVuY3Rpb24gYXMgQHNhbXB7bmV0X2RlZmF1bHRfc2Vy
dmVyfS4KKwogQGVuZCB0YWJsZQogCiAKQEAgLTMzMTAsOCArMzMxMyw2IEBAIFRoZXNlIHZhcmlh
YmxlcyBoYXZlIHNwZWNpYWwgbWVhbmluZyB0byBHUlVCLgogKiBuZXRfZGVmYXVsdF9zZXJ2ZXI6
OgogKiBwYWdlcjo6CiAqIHByZWZpeDo6Ci0qIHB4ZV9ibGtzaXplOjoKLSogcHhlX2RlZmF1bHRf
Z2F0ZXdheTo6CiAqIHB4ZV9kZWZhdWx0X3NlcnZlcjo6CiAqIHJvb3Q6OgogKiBzaGltX2xvY2s6
OgpAQCAtMzc1NSwxOCArMzc1Niw2IEBAIGR5bmFtaWNhbGx5IGxvYWRlZCBmcm9tIHRoaXMgZGly
ZWN0b3J5LCBzbyBpdCBtdXN0IGJlIHNldCBjb3JyZWN0bHkgaW4gb3JkZXIKIGZvciBtYW55IHBh
cnRzIG9mIEdSVUIgdG8gd29yay4KIAogCi1Abm9kZSBweGVfYmxrc2l6ZQotQHN1YnNlY3Rpb24g
cHhlX2Jsa3NpemUKLQotQHhyZWZ7TmV0d29ya30uCi0KLQotQG5vZGUgcHhlX2RlZmF1bHRfZ2F0
ZXdheQotQHN1YnNlY3Rpb24gcHhlX2RlZmF1bHRfZ2F0ZXdheQotCi1AeHJlZntOZXR3b3JrfS4K
LQotCiBAbm9kZSBweGVfZGVmYXVsdF9zZXJ2ZXIKIEBzdWJzZWN0aW9uIHB4ZV9kZWZhdWx0X3Nl
cnZlcgogCkBAIC04Njg5LDEzICs4Njc4LDEzIEBAIHNlY3VyZSBib290IGNoYWluLgogQG5vZGUg
VUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbQogQHNlY3Rpb24gVUVGSSBzZWN1cmUgYm9vdCBhbmQg
c2hpbSBzdXBwb3J0CiAKLVRoZSBHUlVCLCBleGNlcHQgdGhlIEBjb21tYW5ke2NoYWlubG9hZGVy
fSBjb21tYW5kLCB3b3JrcyB3aXRoIHRoZSBVRUZJIHNlY3VyZQotYm9vdCBhbmQgdGhlIHNoaW0u
IFRoaXMgZnVuY3Rpb25hbGl0eSBpcyBwcm92aWRlZCBieSB0aGUgc2hpbV9sb2NrIHZlcmlmaWVy
LiBJdAotaXMgYnVpbHQgaW50byB0aGUgQGZpbGV7Y29yZS5pbWd9IGFuZCBpcyByZWdpc3RlcmVk
IGlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzCi1lbmFibGVkLiBUaGUgQHNhbXB7c2hpbV9sb2Nr
fSB2YXJpYWJsZSBpcyBzZXQgdG8gQHNhbXB7eX0gd2hlbiBzaGltX2xvY2sgdmVyaWZpZXIKLWlz
IHJlZ2lzdGVyZWQuIElmIGl0IGlzIGRlc2lyZWQgdG8gdXNlIFVFRkkgc2VjdXJlIGJvb3Qgd2l0
aG91dCBzaGltLCBvbmUgY2FuCi1kaXNhYmxlIHNoaW1fbG9jayBieSBkaXNhYmxpbmcgc2hpbSB2
ZXJpZmljYXRpb24gd2l0aCBNb2tTYlN0YXRlIFVFRkkgdmFyaWFibGUKLW9yIGJ5IGJ1aWxkaW5n
IGdydWIgaW1hZ2Ugd2l0aCBAc2FtcHstLWRpc2FibGUtc2hpbS1sb2NrfSBvcHRpb24uCitUaGUg
R1JVQiB3b3JrcyB3aXRoIFVFRkkgc2VjdXJlIGJvb3QgYW5kIHRoZSBzaGltLiBUaGlzIGZ1bmN0
aW9uYWxpdHkgaXMKK3Byb3ZpZGVkIGJ5IHRoZSBzaGltX2xvY2sgdmVyaWZpZXIuIEl0IGlzIGJ1
aWx0IGludG8gdGhlIEBmaWxle2NvcmUuaW1nfSBhbmQgaXMKK3JlZ2lzdGVyZWQgaWYgdGhlIFVF
Rkkgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZC4gVGhlIEBzYW1we3NoaW1fbG9ja30gdmFyaWFibGUg
aXMKK3NldCB0byBAc2FtcHt5fSB3aGVuIHNoaW1fbG9jayB2ZXJpZmllciBpcyByZWdpc3RlcmVk
LiBJZiBpdCBpcyBkZXNpcmVkIHRvIHVzZQorVUVGSSBzZWN1cmUgYm9vdCB3aXRob3V0IHNoaW0s
IG9uZSBjYW4gZGlzYWJsZSBzaGltX2xvY2sgYnkgZGlzYWJsaW5nIHNoaW0KK3ZlcmlmaWNhdGlv
biB3aXRoIE1va1NiU3RhdGUgVUVGSSB2YXJpYWJsZSBvciBieSBidWlsZGluZyBncnViIGltYWdl
IHdpdGgKK0BzYW1wey0tZGlzYWJsZS1zaGltLWxvY2t9IG9wdGlvbi4KIAogQWxsIEdSVUIgbW9k
dWxlcyBub3Qgc3RvcmVkIGluIHRoZSBAZmlsZXtjb3JlLmltZ30sIE9TIGtlcm5lbHMsIEFDUEkg
dGFibGVzLAogRGV2aWNlIFRyZWVzLCBldGMuIGhhdmUgdG8gYmUgc2lnbmVkLCBlLmcsIHVzaW5n
IFBHUC4gQWRkaXRpb25hbGx5LCB0aGUgY29tbWFuZHMKLS0gCjIuMzkuNQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
