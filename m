Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17E85CED62A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:17:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRsY-00005B-Pf; Wed, 09 Oct 2024 04:17:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsN-0008WV-KA
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:16:56 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsL-00074O-Ed
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:16:55 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 007833F287
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461809;
 bh=DezD6dZMhOMTgPEwIUV/FH1MaJGOvsp/4i2VPaqaKqc=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=czJHoJZSsTlqyJHV1iwmcPmtlnhVMNPsc4v1MSYxivLnGbn9mopDs7+J+AAemMUXC
 sdJ9vfdtV22ogzuzJcP+6pKm3ZiRpiWwYcfTD6ewF9iZ1N3p/JBRKKZWgUaYL3rhQ1
 DG9tKFz1DqfcUkd7JGF9O3r2bj7m5+Jx1Ji+n/Kyzm7nRTnIHF1tqDd54DCxRng87i
 mZPx2sR1PvhmmuAAcDJ/Wa4lhw3/RX7zs5b3FuhY2QdPl6346sGsfSeY3/Fi1K3OWE
 rOT0lYrRM4LnPd2I1jiOPKUhBthcqeztFAjBrVtaoqQGtfnxIWvwHbkRKcIjdcUT8p
 M0dD53L6GQMEA==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-37cdb0e9eb7so2387406f8f.2
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:16:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461808; x=1729066608;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DezD6dZMhOMTgPEwIUV/FH1MaJGOvsp/4i2VPaqaKqc=;
 b=rt8MznMwyMMNVtisSbTufkTaLdmRcnuk7iOy/I/NKkgvSE6Rj/Q/2oiuWRNwTFMcAF
 QkJVb2klh0ytcZ2CgNGgduuTTSRQnjdaonwh/Bmi7xdNrmFXWNKk+fE+rV45w/kthdBF
 Y4yE0uUumc5pC4o6xPPusA2OKL0xs7FKmtdNV84SXwBtelpMT+3zSyDR9juqTBxXjAWp
 McXpnLzL09dRVerW+okXf/UD9gQcSxTP4TrxRUrMJfnRc6RDLqKJsG903jZrEPM5Qhe4
 GSUtWGJ1XGXoghcHd3UOJY5lVlVrQpUIj5EMa/yxEs8iXI22ULCe6BISmRvWFurZkQ/5
 ESew==
X-Gm-Message-State: AOJu0Yyfd9fGidDsMPhM/1JkQl5uIU9HMevw1p3rgTMZ9AnUwr8FogQO
 E1tsQ3G+/F1l1sMR5PzbWDQjFx82aWjnNCYezw5ly8wR7umuK2B1nkDW3viUUKhK2shdOipr2AY
 SKm3NQ0NMrNt5vVRv793MYXq/gmykhtF2kV/9AIIBWID7DRGNnuoXH3c+wKjVHIPwE43oOJnZ
X-Received: by 2002:a5d:4e51:0:b0:37d:39e8:cb6d with SMTP id
 ffacd0b85a97d-37d3ab318acmr727252f8f.56.1728461808214; 
 Wed, 09 Oct 2024 01:16:48 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEp9PJ7X5k6CoD2nKABzsMQLhbOP/h4yIWtOq3/VZFwl9yX+c9gMPxY/Z4wjmfZsIDuhs6qYA==
X-Received: by 2002:a5d:4e51:0:b0:37d:39e8:cb6d with SMTP id
 ffacd0b85a97d-37d3ab318acmr727240f8f.56.1728461807859; 
 Wed, 09 Oct 2024 01:16:47 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:47 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v8 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Wed,  9 Oct 2024 09:16:35 +0100
Message-Id: <20241009081645.27489-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhpcyBjb25zaXN0cyBvZjoKLSBEZXJpdmF0aXZlIG9mIEZlZG9yYSBOWCBwYXRjaGVzIHRvIG1h
a2UgR1JVQiBpdHNlbGYgd29yayB1bmRlciBOWC4KLSBKdWxpYW4gQW5kcmVzIEtsb2RlJ3MgbG9h
ZGVyIGZyYW1ld29yayBwYXRjaCAodXNlZCBpbiBEZWJpYW4gYW5kIFVidW50dSBmb3IgCnRoZSBk
b3duc3RyZWFtIGxvYWRlcikuCi0gU2hpbSBsb2FkZXIgcHJvdG9jb2wgaW50ZWdyYXRpb24gdXNp
bmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQ2hlY2sgdG8gZGlzYWxsb3cgdXNpbmcg
dGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBOWCBpcyByZXF1aXJlZC4KCkp1bGlhbiBBbmRy
ZXMgS2xvZGUgKDEpOgogIGVmaTogUHJvdmlkZSB3cmFwcGVycyBmb3IgbG9hZF9pbWFnZSwgc3Rh
cnRfaW1hZ2UsIHVubG9hZF9pbWFnZQoKTWF0ZSBLdWtyaSAoNik6CiAgbW9kdWxlczogbG9hZCBt
b2R1bGUgc2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3NlcwogIG54OiBhZGQgbWVtb3J5
IGF0dHJpYnV0ZSBnZXQvc2V0IEFQSQogIG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9h
ZGVkIG1vZHVsZXMuCiAgbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBmbGFnIGluIEVGSSBHUlVC
IGltYWdlcwogIGVmaTogVXNlIHNoaW0ncyBsb2FkZXIgcHJvdG9jb2wgZm9yIEVGSSBpbWFnZSB2
ZXJpZmljYXRpb24gYW5kIGxvYWRpbmcKICBlZmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxlZ2Fj
eSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNheXMgTlggaXMKICAgIHJlcXVpcmVkLgoKUGV0ZXIg
Sm9uZXMgKDMpOgogIG1vZHVsZXM6IG1ha2UgLm1vZHVsZV9saWNlbnNlIHJlYWQtb25seQogIG1v
ZHVsZXM6IHN0cmlwIC5sbHZtX2FkZHJzaWcgc2VjdGlvbnMgYW5kIHNpbWlsYXIuCiAgbW9kdWxl
czogRG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCgogZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiAgICAgICAgICAgICB8ICAgNSArLQogZ3J1Yi1jb3JlL2tlcm4v
ZGwuYyAgICAgICAgICAgICAgICB8IDEzOSArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLQog
Z3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8ICA1NyArKysrKysrKysrKysKIGdy
dWItY29yZS9rZXJuL2VmaS9tbS5jICAgICAgICAgICAgfCAxMDkgKysrKysrKysrKysrKysrKysr
KysrKwogZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgICAgICAgICAgICB8ICA1OSArKysrKysrLS0t
LS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgfCAgMTMgKystCiBncnViLWNv
cmUvbG9hZGVyL2VmaS9saW51eC5jICAgICAgIHwgIDQwICsrKy0tLS0tLQogaW5jbHVkZS9ncnVi
L2RsLmggICAgICAgICAgICAgICAgICB8ICAxMSArKy0KIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgg
ICAgICAgICAgICAgfCAgMzIgKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAg
ICAgICB8ICA0MiArKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9lZmkvcGUzMi5oICAgICAgICAgICAg
fCAgIDIgKwogaW5jbHVkZS9ncnViL2VmaS9zYi5oICAgICAgICAgICAgICB8ICAgNSArLQogaW5j
bHVkZS9ncnViL21tLmggICAgICAgICAgICAgICAgICB8ICAzNSArKysrKysrKwogdXRpbC9ta2lt
YWdlLmMgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiAxNCBmaWxlcyBjaGFuZ2VkLCA0NzEg
aW5zZXJ0aW9ucygrKSwgNzkgZGVsZXRpb25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
