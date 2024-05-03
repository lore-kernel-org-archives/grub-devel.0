Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37D67C4345F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:50:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mk3-0008ES-R9; Fri, 03 May 2024 02:49:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjP-0007sy-Ud
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:21 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjN-00040A-P0
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:19 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2dcc8d10d39so101424691fa.3
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718956; x=1715323756; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Rl1JdVVB4/ZBCVffIppnSwenORjSMpHXl7rlQgavENM=;
 b=DZpTigJj/VKdSRKBQei4XEqEeK2jyjk7NYbLT7pE8iIqfTkZ5BdYrOKNea3emtpMEn
 zz3sYBUxlQXusSgB2tzHL8dqGnNJsJGnu0bhFGzJCXj4BUGGLWn57uJx4k5gH3BCqAUm
 u0Wh/Fo1ZfBAyWkq1A++cRO3rEFpG9eRwTCQaxJLzH6yoc45oyrVjO1LJYcAjpp6e6Vo
 eEXekmTSqQ9ADm8UvXyU5yx7l2ZrWrZlDbHdQPbwzVL0aTDYTHMMprcth0NrNZveHbor
 vyYmw9GRWVJJscC1Ya6pASLs9HoHTQqPrZGlSVRxsUt9S9xNjmvQNvLLrGRlSc2zbqQ/
 ShSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718956; x=1715323756;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Rl1JdVVB4/ZBCVffIppnSwenORjSMpHXl7rlQgavENM=;
 b=anOaBZ/EYE5K2QnjWbInH5rZRsdgtg9LkPyAIiWbMUaWR+Vb1gQWtKo2XgoIeXzbQE
 x3CTITm0XBt0LHfzc4GZIPCefdHjHwmE2/FCUfgAFDReAvcpwCVYa9EoBoFfTEcHPCo0
 5l0eNWuSL18glIYSn2rtjBdRNT/iy5JkAWYzxIwM7YkARS72XDKMZndi+77Boil8dLLc
 oBxYDpcxfi3nCLY6Nl09mY8GAveuZ9SG8DAVwfqj2nfNxRlmTJZXeQ1QCyGqOFqHcZKw
 1IFJE7D2qF3XP5sja1dYNW9KQ3s+h0YABDrCzGGXWtlmzTit7xI/aSBn0ggxY5yyuMiK
 UG+Q==
X-Gm-Message-State: AOJu0Yz0jDR5L6qzytLYn0kn25Vz7IPclO6+o+LPPdAn1eL9QgzGgKtG
 EvwS4qH1R+cFAYMtHLgS78dGqaClwxa4T8+qwM11CDUDi8DfzG9AO2Umlvr82MX+lpYY4L9cvZP
 4
X-Google-Smtp-Source: AGHT+IFUJ+OFXbo1YE4qXlS2VcOJ2sAvJIyblRuJQonspohP7xvGDDywHa2XRqQ6uEXaWPrjKIwXvw==
X-Received: by 2002:a2e:a4d2:0:b0:2e1:a8da:fa33 with SMTP id
 p18-20020a2ea4d2000000b002e1a8dafa33mr953925ljm.29.1714718956033; 
 Thu, 02 May 2024 23:49:16 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 d6-20020a056a0010c600b006ed048a7323sm2372996pfu.86.2024.05.02.23.49.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:15 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 06/20] libtasn1: compile into asn1 module
Date: Fri,  3 May 2024 14:48:42 +0800
Message-Id: <20240503064856.840-7-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=glin@suse.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpDcmVhdGUgYSB3cmFwcGVyIGZp
bGUgdGhhdCBzcGVjaWZpZXMgdGhlIG1vZHVsZSBsaWNlbnNlLgpTZXQgdXAgdGhlIG1ha2VmaWxl
IHNvIGl0IGlzIGJ1aWx0LgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVu
cy5uZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8IDE1ICsrKysrKysrKysrKysrKwogZ3J1Yi1jb3Jl
L2xpYi9saWJ0YXNuMV93cmFwL3dyYXAuYyB8IDI2ICsrKysrKysrKysrKysrKysrKysrKysrKysr
CiAyIGZpbGVzIGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBn
cnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDAw
N2ZmNjI4ZS4uOTMyNzRiYmFmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNTk5LDMgKzI1OTksMTgg
QEAgbW9kdWxlID0gewogICBlZmkgPSBjb21tYW5kcy9ibGkuYzsKICAgZW5hYmxlID0gZWZpOwog
fTsKKworbW9kdWxlID0geworICBuYW1lID0gYXNuMTsKKyAgY29tbW9uID0gbGliL2xpYnRhc24x
L2xpYi9kZWNvZGluZy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2NvZGluZy5jOwor
ICBjb21tb24gPSBsaWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYzsKKyAgY29tbW9uID0gbGliL2xp
YnRhc24xL2xpYi9zdHJ1Y3R1cmUuYzsKKyAgY29tbW9uID0gbGliL2xpYnRhc24xL2xpYi9wYXJz
ZXJfYXV4LmM7CisgIGNvbW1vbiA9IGxpYi9saWJ0YXNuMS9saWIvZ3N0ci5jOworICBjb21tb24g
PSBsaWIvbGlidGFzbjEvbGliL2Vycm9ycy5jOworICBjb21tb24gPSBsaWIvbGlidGFzbjFfd3Jh
cC93cmFwLmM7CisgIGNmbGFncyA9ICckKENGTEFHU19QT1NJWCkgJChDRkxBR1NfR05VTElCKSc7
CisgIC8vIC1Xbm8tdHlwZS1saW1pdHMgY29tZXMgZnJvbSBsaWJ0YXNuMSdzIGNvbmZpZ3VyZS5h
YworICBjcHBmbGFncyA9ICckKENQUEZMQUdTX1BPU0lYKSAkKENQUEZMQUdTX0dOVUxJQikgLUkk
KHNyY2RpcikvbGliL2xpYnRhc24xL2xpYiAtV25vLXR5cGUtbGltaXRzJzsKK307CmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xX3dyYXAvd3JhcC5jIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMV93cmFwL3dyYXAuYwpuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAu
LjYyMmJhOTQyZQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjFfd3Jh
cC93cmFwLmMKQEAgLTAsMCArMSwyNiBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDIwIElCTSBDb3Jwb3JhdGlvbgorICoK
KyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRp
b24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0
aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0
aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJS
QU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRB
QklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICog
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisgKgorICogIFlv
dSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251
Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNsdWRlIDxncnViL2RsLmg+CisKKy8qCisgKiBs
aWJ0YXNuMSBpcyBwcm92aWRlZCB1bmRlciBMR1BMMi4xKywgd2hpY2ggaXMgY29tcGF0aWJsZQor
ICogd2l0aCBHUEwzKy4gQXMgR3J1YiBhcyBhIHdob2xlIGlzIHVuZGVyIEdQTDMrLCB0aGlzIG1v
ZHVsZQorICogaXMgdGhlcmVmb3JlIHVuZGVyIEdQTDMrIGFsc28uCisgKi8KK0dSVUJfTU9EX0xJ
Q0VOU0UgKCJHUEx2MysiKTsKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
