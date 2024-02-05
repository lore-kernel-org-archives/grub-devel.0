Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5D9FBC48291
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:42:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtaa-0003q8-JF; Mon, 05 Feb 2024 02:40:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtaV-0003ok-Iq
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:20 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtaR-0004EV-Vv
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:19 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2d09faadba5so15345801fa.1
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118813; x=1707723613; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=SGSp92g6qDP+8ZNzdX5nLrp9Br+kzhjAuVJHZYGgprn/LMa2vURQsGUV62qDYU4k5T
 Idkg8hyEDGWO3PWle3Z6Pl0miEykCQ2nedJHNXiQnAsDoMUp3WKvWXv6ns2YAj9q/svG
 QvyQ/9KD/DqbSAvNz5AYZyiK5+frzhUHX5xq2z556mzi9CtyQ9cXmbSoXJcdECjNjw63
 IRT3EiwIko6SUyePZDwKuHNMRVqdZONzFCS5A/ZABwHW1c5IgJa8/l4RDXGzKQxSy7JO
 6tDd7AR3pfkkneenbzVgFSv85A6pfEodX/nj3ZxU3Q5MIchXT59unY7kv0iRAJ1CFV4T
 sotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118813; x=1707723613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Nogf5odplOy4mQajNZXWlXqUgIryRbMg2850woYaF+w=;
 b=NzDlSwgRdspKB4OsGKbWu3LQCgD++hBFyfuVoT89zw+01P/3AfgAM+9J9Olr1wOyI9
 /mcAReLIG6FLjhxaQYaa2r/8cO7HArhGch4waGmA9RCmv9PkPKmR3VMV5gkrDFTpBDxY
 PO7SvHPx9URL++TEAGwajKd3Ye9SLMiYCBul0qrtAtL4b+epBdob3f9MMvERkbddHetv
 8rDj8snQ+wUSpEM9nnwyxYC4N5TLRdUhJyyPYLvNSnjX++mICEGIBMg7dvS+AmdWEVoU
 fMd2itdzmXtGaU4mHIvrnn4EnVR88zUvKzHM1wYCDzu4ntjpjxUMEFNWlkxZMIs4VKWi
 Dp1Q==
X-Gm-Message-State: AOJu0Yzp481vnTANu3YSfyK+zNPPioGaGl4Cbdf+jF7qEsD9VR81+XOP
 /dny0rFv5dy/kLPKmMfYwc/V4zaXLgfL7LN+ebqmU75sY6ZNuMIN90NGqlnlAWVO9dCshUa6sHZ
 M
X-Google-Smtp-Source: AGHT+IEh92ycc+d4AYvC6dkDyq3HEgNPC9x1ybO2lM24N+zaSKcz97tGw5nlGeQ2XieHcq271ia4PA==
X-Received: by 2002:a2e:a99b:0:b0:2d0:a758:51b7 with SMTP id
 x27-20020a2ea99b000000b002d0a75851b7mr2176617ljq.7.1707118813544; 
 Sun, 04 Feb 2024 23:40:13 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCU9TSOoRdf+YxUYk5yBTyrZ9ZkDu6QFk1mL06+mi5OvkKLCOpsSikYymn5oobKqmPEWLxHtlNDq61jcLhIXpkIM67tCa1uCvZ6RZjvQ5vCzrNkcEIj5YD/sUqradtrAibpAYtiyLElaERXE0Lg/fYGRTiLBKuga38opEkxyekD8GDX94qTqX285uIpx+694i8qZ4jtJtP+Mjf3TFpwiA9Ap2SqsPf9DTmV0zllfOSf+w2OtVGoEb2Cs0nY+ON/eLAvwtzM2SR4hdvuCP2DXs/wOwsxqHd8sAYjTdo435+C29Xmlbl2VYXaPjxw8M7qd6UjYnbib9INvmKdz/iiFLZ0lAv/TnSJGPF7uFpirKMoTSPBDDE0lxWn7G3UsQs6nQWsBnl0UbOX/pJ95ee1U3xeR7w==
Received: from localhost (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 mf11-20020a170902fc8b00b001d72f6ba383sm5649309plb.224.2024.02.04.23.40.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:40:13 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v9 05/22] libtasn1: compile into asn1 module
Date: Mon,  5 Feb 2024 15:39:38 +0800
Message-Id: <20240205073955.1171-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
References: <20240205073955.1171-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=glin@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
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
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDE1
NzE0MjFkNy4uYjEyOTRlMGY3IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yNTk1LDMgKzI1OTUsMTgg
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
