Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D30A7CA0EFF
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:39:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqN6O-0006F6-Hh; Sun, 24 Aug 2025 22:38:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6M-0006E2-GW
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:30 -0400
Received: from mail-il1-x132.google.com ([2607:f8b0:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqN6K-0006Hw-GF
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:38:30 -0400
Received: by mail-il1-x132.google.com with SMTP id
 e9e14a558f8ab-3e854d14bdaso38422915ab.1
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:38:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756089507; x=1756694307; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=BeB+a5osTOcu5f//5IyV70NGGJWgYBo7RJ6WVkT3lE2q0NxnsbPSYoaxAFjyM7paYS
 rk5FaklygP7IPPG2YXqfV7JBpqCDKTWLwEjPYXOGoSNpB5Ht+fw2YsUeGrh50szY6Zmt
 R702AqtG6nPrfFfuQAQGPkaLn42X4xCa3t+fMYP95ezp5vuZJmk/mbin7ez+cQ3CsHEW
 zsduE9m00II18eFnWEOEF+cfdDpzUeyozq+2I2y2q4Xlbv03zFQqgCq5k0J/WygIJHNV
 l6eEAIgU+ssborx60rS7T1OQ95DDxVFGt0hBoHRiNfyL4MRoNwivjqajbGTntBrUbCnI
 77gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756089507; x=1756694307;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=OWEgu67lUAjuwFz+ofedNStU2gyvQ0yepyNbMISqobawrjJtQfKCcTKVwPM2fWgzZa
 jevTOmovnLjppmocCtqAHv5ZSYxndop5Go38HJTN6DEXwdjoa/Vcic2+ttRRVybypIeU
 ePGB0VohxXJu87RQnRF8VarGyDrkj+NaR/DvbhynewMMA0DEpx5af5V6sOZzPbZ3eUmd
 YfTZpBtJGDEVK9A3j9rd9dd4F+Gtrp09pmTq9xhPUmaKLVMTK66Ao5MaOws1/PDo6P0b
 LacsfX902Pe2Y0OdPOqJQVUpUbq0bBq+i6u+P9enD5FWkWtPh+AzBIVH34voAARW/Tab
 HtnQ==
X-Gm-Message-State: AOJu0YywLez6uZxtpZpbTP4wsbrlOOyitHklyaQ4C6wU9o+qo51VsJEt
 JCPkWQf02Ja7tCvTLSLfm/w4WJDX+oq2BcDxrk+DX931nH1e24W7d6otmKyhiXtN
X-Gm-Gg: ASbGncs1jpUki2ERPlp95E6E5bntntBlYVp/BmgJg66O23nO69APbjYrbjRQCVIAX1E
 Ls1wkcf1UZAKYRGLcHCZehn4Xqy8E09SrSTAfW2pRBk7zXxyGm3a10tNFsL4pjfByFXE3uFOzdO
 xzt8pSrM5Yo2TGFeZ/tybLz5Wfc7nQcalzMwDXQpJMkBrKdI+yXiR9zKCEy5sCSphxm6jI3nyYS
 azP/fV/sToadwmuGYIaVMpPtAijTNzU5n2iB04leIlzcwrap2FvFhQ/mwFH3ZMAs2rqKamPqHhI
 rVaivUx84AyIXlEQAd9ZVxJhrUr7lZ3NvLbXbNNde3MGY0emWczLZt9RIU8F4OivjSG4d1Aaxo0
 qOMmVW3pcO3J1TCcEAcrr8olmQXnHZMTg3nDjCKPHPSJeRRh5ElW61ncj+9PQPKB01oUBR9vIon
 T/PCVQMS+bM3PzVtlkz3q7M1jkpt8PBn8=
X-Google-Smtp-Source: AGHT+IEXqkUHIYADxoaW1BaXuFR5AKNirnLzxOQG6Z8Rm5wqRd/kH2CKqmwNLFURA0fi1HAciMrcUw==
X-Received: by 2002:a05:6e02:2504:b0:3ed:69d5:f71 with SMTP id
 e9e14a558f8ab-3ed69d513b7mr7406045ab.6.1756089506708; 
 Sun, 24 Aug 2025 19:38:26 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ea4bcb60a2sm42307605ab.6.2025.08.24.19.38.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:38:26 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Sun, 24 Aug 2025 21:38:14 -0500
Message-Id: <20250825023814.128441-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825023814.128441-1-adhamilt@gmail.com>
References: <20250825023814.128441-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x132.google.com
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

Q29ycmVjdCBudWlzYW5jZSBleHQyMzRfdGVzdCBmYWlsdXJlIG9uIG5ld2VyIExpbnV4CmRpc3Ry
b3MuCgpSZWNlbnRseSwgdGhlIG1rZnMuZXh0MiB1dGlsaXR5IHJlbW92ZWQgc3VwcG9ydCBmb3Ig
dGhlCi1yIGZsYWcgdG8gc3BlY2lmeSBvbGQgKHZlcnNpb24gMCkgZm9ybWF0cyBvZiBleHQyLiBB
Cm5ldyBmbGFnIHdhcyBhZGRlZCB0byBhbGxvdyB0aGUgc2FtZSBiZWhhdmlvci4gU3VwcG9ydApi
b3RoIHdheXMgb2Ygc3BlY2lmeWluZyB2ZXJzaW9uIDAgZXh0MiBmaWxlIHN5c3RlbXMKd2hlbiB0
ZXN0aW5nIGV4dDIgaW4gR1JVQi4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dydWIt
ZnMtdGVzdGVyLmluCmluZGV4IDIzZjcyZGQzNS4uYzRhZjE2ZDUxIDEwMDY0NAotLS0gYS90ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIu
aW4KQEAgLTg3NCw3ICs4NzQsMTEgQEAgZm9yIExPR1NFQ1NJWkUgaW4gJChyYW5nZSAiJE1JTkxP
R1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCXhuaWxmczIpCiAJCSAgICAibWtm
cy5uaWxmczIiIC1MICIkRlNMQUJFTCIgLWIgJEJMS1NJWkUgIC1xICIke01PVU5UREVWSUNFfSIg
OzsKIAkJeGV4dDJfb2xkKQotCQkgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAi
bWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJ
Q0V9IgorCQkgICAgaWYgIm1rZnMuZXh0MiIgLXIgMCAyPiYxIHwgZ3JlcCAtRiAidGhlIC1yIG9w
dGlvbiBoYXMgYmVlbiByZW1vdmVkIjsgdGhlbgorCQkJTUtFMkZTX0RFVklDRV9TRUNUU0laRT0k
U0VDU0laRSAibWtmcy5leHQyIiAtRSByZXZpc2lvbj0wIC1iICRCTEtTSVpFIC1MICIkRlNMQUJF
TCIgLXEgIiR7TU9VTlRERVZJQ0V9IgorCQkgICAgZWxzZQorCQkJTUtFMkZTX0RFVklDRV9TRUNU
U0laRT0kU0VDU0laRSAibWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIg
LXEgIiR7TU9VTlRERVZJQ0V9IgorCQkgICAgZmkKIAkJICAgIE1PVU5URlM9ZXh0MgogCQkgICAg
OzsKIAkJeGV4dDRfbWV0YWJnKQotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
