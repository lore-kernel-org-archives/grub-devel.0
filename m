Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C047C3ABAD
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:11:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7y7-0006IX-4R; Sat, 03 May 2025 04:11:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y5-0006IE-AP
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:29 -0400
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y3-0001Lr-OC
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:29 -0400
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-54c0fa6d455so3326493e87.1
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259885; x=1746864685; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oUyp4OOb0aBSHli4DhA8ng2zgx1uHPobWaGNuS9eGIQ=;
 b=dlE3nirpbAiCE7dSNhKVnFTskoH1UPYtaS3IpXyklKyJyIvCk9oBmqiTuxfzeNYGCJ
 QKVqbOkf0+TtXJHDpWp6rVLVMuuJzOx9vLdRayGleLc61guiA6lhBYcuJadF6YNw6bg1
 z+WWGhkKq1xyXRdR75wYrEvQamunm6d8xtr7dKmRmGxYOz5TO19IU7MKPZikAOCqB5sE
 KyiidfQ5QgoNVD6iGafExD0uylKx8XIYSuRIvHyBs0kQeLINbSW5e+moSmxNPoroJina
 G1t4Sj+j8Mz7YZBnGVx+cN5pYWk4jtMB4VzmslRzjolYpa8B+YneQy2sf7GhXrZIqJbo
 AldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259885; x=1746864685;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oUyp4OOb0aBSHli4DhA8ng2zgx1uHPobWaGNuS9eGIQ=;
 b=IbxuoIAvNS9VW7Qp0tKPrzjy5GcJmbGR6RY9WNUw65WqGNlNkh+NBMFLHdJX0LuOrD
 Bd5I5bG7a4Zrvp9O8NbGVvTgyZv7GRiyzY+85Q9YvI6I4MkeqfQ9FQZHZbSOPKrWffJq
 nQWvDhiFDs54WKXxN6v18i6lkyUyStxDxEKk9hOlNpvKdMzroSJGLJM3vXM0FecsdTMU
 bLaR3FcSDbFsOqr5MRkSA/uj1CFkLAN2owor+sm0azY8RYFNwa+EhX1KBf5Ek5KUBJ49
 0aAlQp4uz1pw97w9eGOFi4JjTf4Dvx2xihDj3Qegnm/ixIiS0CHnt6ZzBFL+jBZBU+Xy
 iCsw==
X-Gm-Message-State: AOJu0YxU1c+FF1C1dhhip56HGrOTo4Msg3JEf6QAEmnATA1hJP4u2EhH
 6oI5fLFBuF/+Pt4IKEpyHEbHZrfKYYE5Pfs5d4vPgaU5NueRQBw+eR72og==
X-Gm-Gg: ASbGncsIYBcfpUSiQaIB/zqVE+vV+89sEVDfGjnf1EosgKxKzzyugFzetRpY81XsY17
 n2xiPIhHmV/8KpLAkhc1yYvRxfw1deehMDnRT6UFmdopd1o4bC2QTwdUiFxjaI18Y7YDDVNiE6K
 BNmos3EV8qUQ39LwWbHzHYqwlNniBN/li6iSkcbCBVwhEeUBo+YAtzp/oc/34THGJl/opYxSl7Z
 nAjqDjEqO9W1mHpNpFgmBEhj/IetxsLrD9UgZfe3q7QRn2sUKpYxkYooO9z3sWBhZKReTGFk/sr
 OUKXMBAGAXDz7FWTq4KlNRl/RSvvi4mYwg==
X-Google-Smtp-Source: AGHT+IHScrTrna1DvRWhaTtgxfLknw76zZ6xuqbMnDvBdkYuc/uqt8/8P+JyEVIaXdd+SPFtMpXciA==
X-Received: by 2002:a05:6512:2509:b0:54e:a23f:82d9 with SMTP id
 2adb3069b0e04-54eac20ec07mr1408909e87.25.1746259885136; 
 Sat, 03 May 2025 01:11:25 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94b176dsm688646e87.14.2025.05.03.01.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:24 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 4/9] hostdisk: Fix cygwin compilation
Date: Sat,  3 May 2025 08:06:52 +0000
Message-ID: <20250503081104.13555-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12c.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogZ3J1Yi1jb3JlL29zZGVwL3dpbmRvd3MvaG9zdGRpc2suYyAgICB8ICA1ICsrKy0tCiBpbmNs
dWRlL2dydWIvb3NkZXAvaG9zdGZpbGVfd2luZG93cy5oIHwgMTAgKysrKysrKysrKwogMiBmaWxl
cyBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9vc2RlcC93aW5kb3dzL2hvc3RkaXNrLmMgYi9ncnViLWNvcmUvb3NkZXAvd2lu
ZG93cy9ob3N0ZGlzay5jCmluZGV4IGFhYTZlMmY4ZS4uNGQzN2Q5ZGIwIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvb3NkZXAvd2luZG93cy9ob3N0ZGlzay5jCisrKyBiL2dydWItY29yZS9vc2RlcC93
aW5kb3dzL2hvc3RkaXNrLmMKQEAgLTY2OSwxMyArNjY5LDE0IEBAIGdydWJfdXRpbF9pc19zcGVj
aWFsX2ZpbGUgKGNvbnN0IGNoYXIgKm5hbWUpCiAKICNlbHNlCiAKLXZvaWQKK2ludAogZ3J1Yl91
dGlsX2ZpbGVfc3luYyAoRklMRSAqZikKIHsKICAgZmZsdXNoIChmKTsKICAgaWYgKCFhbGxvd19m
ZF9zeW5jcykKLSAgICByZXR1cm47CisgICAgcmV0dXJuIDA7CiAgIGZzeW5jIChmaWxlbm8gKGYp
KTsKKyAgcmV0dXJuIDA7CiB9CiAKIEZJTEUgKgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL29z
ZGVwL2hvc3RmaWxlX3dpbmRvd3MuaCBiL2luY2x1ZGUvZ3J1Yi9vc2RlcC9ob3N0ZmlsZV93aW5k
b3dzLmgKaW5kZXggYmY2NDUxYjZkLi5hNzEyMTcwZDEgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9vc2RlcC9ob3N0ZmlsZV93aW5kb3dzLmgKKysrIGIvaW5jbHVkZS9ncnViL29zZGVwL2hvc3Rm
aWxlX3dpbmRvd3MuaApAQCAtNzcsNiArNzcsMTYgQEAgZW51bSBncnViX3V0aWxfZmRfb3Blbl9m
bGFnc190CiAKICNlbmRpZgogCisjaWZkZWYgX19DWUdXSU5fXworI2luY2x1ZGUgPHVuaXN0ZC5o
PgorCitzdGF0aWMgaW5saW5lIHNzaXplX3QKK2dydWJfdXRpbF9yZWFkbGluayAoY29uc3QgY2hh
ciAqbmFtZSwgY2hhciAqYnVmLCBzaXplX3QgYnVmc2l6ZSkKK3sKKyAgcmV0dXJuIHJlYWRsaW5r
KG5hbWUsIGJ1ZiwgYnVmc2l6ZSk7Cit9CisjZW5kaWYKKwogTFBUU1RSCiBncnViX3V0aWxfdXRm
OF90b190Y2hhciAoY29uc3QgY2hhciAqaW4pOwogY2hhciAqCi0tIAoyLjQ5LjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
