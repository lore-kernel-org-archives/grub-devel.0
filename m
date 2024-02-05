Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50E94C48292
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:42:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtb8-0004KM-Kt; Mon, 05 Feb 2024 02:40:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtb5-0004Ew-68
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:55 -0500
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtb3-0004PL-CP
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:40:54 -0500
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2d04c0b1cacso51219151fa.0
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118851; x=1707723651; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GHzx2RUjAH/LRodr9jmVf5c9n8cGfYgqdOJ7sJUQuRI=;
 b=FQv9xs63bN7pDLHlAjn6iQuLggbBeIV/2GR29xUGoPE2xvekQY9APbKZy+yBEXqvc3
 WKE6Vq9Q4fjPZfSTVycG+S9Drfe00I/ECjAgr6HSw+TjoCbVOawqto0ns8p0KqCSPqbs
 uweN0IhuH7bprjlDPJeOVPFtC+7ugLJav6gV537ed3gLNMnaKdpuBYg42k0i3uavS4ib
 MkL7qZPS1oGzgYAoPt1rZskx+hGaATUkbnTiKEPkAnpKTnPZXzT+pq9lfNPPpvgxBmtv
 D4Zp8W994jw677wvnFnR5pU1dusLV2SHOuuxlbzEa/6KbCJACgerXA/rL3L3Nuvcj/Me
 NPvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118851; x=1707723651;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GHzx2RUjAH/LRodr9jmVf5c9n8cGfYgqdOJ7sJUQuRI=;
 b=uI6AraMrEN9Oro6/TS5+uvC9qSdTwzIZczVlLk7VnBZHkkMTKIcH9d6kmjkrwJWoEO
 oxfnkJ6of5yT6c/cFTbR63KqyxVybamr7Wlgiiu+5JH27+NoLwUmiNgGBcFMW5f2lFLT
 6AmeLA5JCW0MvLbT4g881ejchs2SjUWtZeCAeYz3pgVcMDFcnwrxeGgjLZd7WjrIchJk
 9kjeQ2/9C9vrobR/QLz5XfpeuW+/9LX4iffXJVG1optIr6wODmEBPSEvEQcqhbUQiauw
 GcxqkoKWLiNX8aShXMJHWp8sOQUewMNPDU+jNseBvwUSXinFEd3v3HP3FBTbkcmrJnwV
 UU/Q==
X-Gm-Message-State: AOJu0YyBRemIMq31Fr5oI/bL/m11oUx2HJ+Do/bGXWZviFbfKY1EOeo4
 a8qLsJy+2WiGMot3x/mN/glYwhEAmlFOz1BUK5quoohEl7c+ALtsVK5LRvpE3lik9qnKtKQRRFK
 u
X-Google-Smtp-Source: AGHT+IEf2qUism/LRBuTxCweGCLDF2dr6FBcc4OxPCYlGRZw3pcEJgffuddH0jqUYGLQXNPjKuvGPw==
X-Received: by 2002:a05:651c:201:b0:2d0:a3ff:33c4 with SMTP id
 y1-20020a05651c020100b002d0a3ff33c4mr2031963ljn.16.1707118850991; 
 Sun, 04 Feb 2024 23:40:50 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCUFASQRCj6nZrqKoDyyFMP7cdwHzgRGuCqbsa72NPuG42oSdGHrVebGAj470vklY4JdfDvR9vgEPYz6H7x+l94AG77DoioSrULerf5pNXcXVLU/Dy+1rgMfpmz9n3OH3oVmkGn89ayf9pYfmcfqhj41sa1gX3tS4VOVGIvr6gczVduT1e5ofxJSJn7PTFdNctmCEsMGL4Fz94GVfiDPfXj7R3VLVpc89tibQPNyFI989CqblF5FDgEs48pz8/tTnBvlxT/RZklmv982sBuD4KiQmB4HwtIObpx6+Ortt4RKARxTRonEeGfqlfPORLyUzHisc6xz5MkFCduqC1gXJYdkcsTm0CGizyz5k03exNHOt7Xic5U8lErOXPG/7LRcdfKDto8hd9Ft0fohtVzhcUGiEC/c2/qhwA==
Received: from localhost (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 d9-20020a056a0010c900b006dddad3589asm5921076pfu.195.2024.02.04.23.40.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:40:50 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v9 17/22] tpm2: Implement NV index
Date: Mon,  5 Feb 2024 15:39:50 +0800
Message-Id: <20240205073955.1171-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
References: <20240205073955.1171-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::232;
 envelope-from=glin@suse.com; helo=mail-lj1-x232.google.com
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
 Patrick Colp <patrick.colp@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMWEyZDQ0NTMxLi44
NjYyNzUwNDQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC04MzQsMTIgKzgzNCwyNyBAQCBzdGF0aWMgZ3J1Yl9lcnJf
dAogZ3J1Yl90cG0yX3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9jb250ZXh0ICpjdHgsCiAJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3Np
emVfdCAqa2V5X3NpemUpCiB7Ci0gICh2b2lkKWN0eDsKLSAgKHZvaWQpa2V5OwotICAodm9pZClr
ZXlfc2l6ZTsKKyAgVFBNX0hBTkRMRSBzZWFsZWRfaGFuZGxlID0gY3R4LT5udjsKKyAgdHBtMmtl
eV9wb2xpY3lfdCBwb2xpY3lfc2VxID0gTlVMTDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgLyog
Q3JlYXRlIGEgYmFzaWMgcG9saWN5IHNlcXVlbmNlIGJhc2VkIG9uIHRoZSBnaXZlbiBQQ1Igc2Vs
ZWN0aW9uICovCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEg
KGN0eCwgJnBvbGljeV9zZXEpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgZ290
byBleGl0OworCisgIGVyciA9IGdydWJfdHBtMl9wcm90ZWN0b3JfdW5zZWFsIChwb2xpY3lfc2Vx
LCBzZWFsZWRfaGFuZGxlLCBrZXksIGtleV9zaXplKTsKKworICAvKiBQb3AgZXJyb3IgbWVzc2Fn
ZXMgb24gc3VjY2VzcyAqLworICBpZiAoZXJyID09IEdSVUJfRVJSX05PTkUpCisgICAgd2hpbGUg
KGdydWJfZXJyb3JfcG9wICgpKTsKKworZXhpdDoKKyAgVFBNMl9GbHVzaENvbnRleHQgKHNlYWxl
ZF9oYW5kbGUpOwogCi0gIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9OT1RfSU1QTEVNRU5U
RURfWUVULAotCQkgICAgIE5fKCJOViBJbmRleCBtb2RlIGlzIG5vdCBpbXBsZW1lbnRlZCB5ZXQi
KSk7CisgIGdydWJfdHBtMmtleV9mcmVlX3BvbGljeV9zZXEgKHBvbGljeV9zZXEpOworCisgIHJl
dHVybiBlcnI7CiB9CiAKIHN0YXRpYyBncnViX2Vycl90Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
