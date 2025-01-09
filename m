Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59C60E77199
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 03:59:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVjh8-0002mS-4y; Wed, 08 Jan 2025 22:58:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjh6-0002m0-JZ
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:52 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tVjh5-0004j4-3E
 for grub-devel@gnu.org; Wed, 08 Jan 2025 22:58:52 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-5d3d0205bd5so563900a12.3
 for <grub-devel@gnu.org>; Wed, 08 Jan 2025 19:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1736395129; x=1736999929; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RsoiJeXTR0PIuYbwaCcAU+aZOdTN7uOZ4WfMO85WAkQ=;
 b=Jthpp0gJGcK+Nmi1VB4BRLdVQYParHH1uvPAU4iGnYdseUd0FyDGRQAeQ+inAB7LyS
 OAjth5Dr5e9bffib9fK0yoTck81k68OosrasVs67XcOtmCnU7G1jFMRXWUjd/BAM9D3C
 oTXmUoG/mYj6QPcPhPNvyssMScxc3oycwEX/Zc1qRJYlWgamxIudO23czBuRlDKl/dxR
 VEbTCbGXl59pZfWM7URVpHLjXr69mZ4FpN81tWZXKB2pmZZtPwD7DpbBzQHqO30kPoXi
 wx4HfvXIMv7WCEHCItmhP7lqUp4M934/ZG3T4Ncfh8GY/2urwnPj2PY3WCstGkWEyz0g
 F7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736395129; x=1736999929;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RsoiJeXTR0PIuYbwaCcAU+aZOdTN7uOZ4WfMO85WAkQ=;
 b=u8YoJrOuFK5Cd6nR7OEK6PAzQQ0bx1K5GkN85ZZ3pE/+/6e9CZhKZTfWpGed2Qa/T+
 oACd+x/ywVOU0x6URw8GSu3eFtt1/vTeAqO8xpyDAcezJBEqLJs3rp2QpVWhYrd2+sOP
 eFCTgeTN0AX9lzCQs/3HwhDdH+92izAb/zV10RN4IRB//cYoR4vceLWNqBUVYsIelTrE
 IpNSecnCyTKN6g90mkENp7zZ+iXUy9SdKsUN2M3jy4cfKQCsdwgR3aL1GguyKJRyuSV4
 IBuQ3QsQbufqApAAZIAmj/g/q5EgANG1gTcKLz5xSr8EfHicRAe4jGMc77rhY62vXQD4
 zBTA==
X-Gm-Message-State: AOJu0YxzNpIFDiHjxJ00Ya5hP7AWDjoqrRyaCvz/OHvE228E7Ouigggk
 nKM4NQ4QHiWVOnFKxuyRjrxxUSCsQtt7fK8Ee6dMbOAAt1dXcMZyqW+jJyI9JJbpueSw/UgIhC0
 C5qk=
X-Gm-Gg: ASbGnctK8K4iFy5wU77aqWoKqgCg3cYmMsvl+9KeYnagECDpm+f6qnROtILhPT5IhqD
 V1wHxlBsH3VW16apnzKhvJxeP/5VVQdDe+vYNsngMP17XMxHAtpyYcB9mqCR/KGmqqBmrs+fz87
 1Txq1aLBsbtFiu/axCzpZ0O4vi941cYj5bDKY/OY/GZzcwSISiaVoSEu16ryAj9IM/A9g1SWPmg
 83hHZFoaqWR30F6oTq2zE8TzCqN5NfSyGrySxXR5b1vjcKEUtvJzET4nvdQkf77AMaXLBkUajGW
 T0mXCb4wHvs=
X-Google-Smtp-Source: AGHT+IFvQURFbqFc/O+Cisw8nPcQqIf/L755qWpI0zfjxT+J8RWFuIHsRm0ofbJGjjMRLjvosgR0YQ==
X-Received: by 2002:a17:907:7e83:b0:aa6:9eac:4b8e with SMTP id
 a640c23a62f3a-ab2abc6de91mr450682366b.41.1736395129594; 
 Wed, 08 Jan 2025 19:58:49 -0800 (PST)
Received: from localhost (111-240-139-233.dynamic-ip.hinet.net.
 [111.240.139.233]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-72cebdfcd7csm9781842b3a.43.2025.01.08.19.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 08 Jan 2025 19:58:49 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 03/10] docs: Document tpm2_dump_pcr
Date: Thu,  9 Jan 2025 11:58:28 +0800
Message-ID: <20250109035835.22002-4-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250109035835.22002-1-glin@suse.com>
References: <20250109035835.22002-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=glin@suse.com; helo=mail-ed1-x52e.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIHRoZSBkb2N1bWVudGF0aW9uIHRvIGFkZHJlc3MgdHBtMl9kdW1wX3Bjci4KClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTMgKysr
KysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDIwMGU3NDdhZi4uYWJhNDNl
MzVlIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAt
NjQzMyw2ICs2NDMzLDcgQEAgeW91IGZvcmdldCBhIGNvbW1hbmQsIHlvdSBjYW4gcnVuIHRoZSBj
b21tYW5kIEBjb21tYW5ke2hlbHB9CiAqIHRlc3Q6OiAgICAgICAgICAgICAgICAgICAgICAgIENo
ZWNrIGZpbGUgdHlwZXMgYW5kIGNvbXBhcmUgdmFsdWVzCiAqIHRwbTJfa2V5X3Byb3RlY3Rvcl9p
bml0OjogICAgIEluaXRpYWxpemUgdGhlIFRQTTIga2V5IHByb3RlY3RvcgogKiB0cG0yX2tleV9w
cm90ZWN0b3JfY2xlYXI6OiAgICBDbGVhciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yCisqIHRwbTJf
ZHVtcF9wY3I6OiAgICAgICAgICAgICAgIER1bXAgVFBNMiBQQ1JzCiAqIHRydWU6OiAgICAgICAg
ICAgICAgICAgICAgICAgIERvIG5vdGhpbmcsIHN1Y2Nlc3NmdWxseQogKiB0cnVzdDo6ICAgICAg
ICAgICAgICAgICAgICAgICBBZGQgcHVibGljIGtleSB0byBsaXN0IG9mIHRydXN0ZWQga2V5cwog
KiB1bnNldDo6ICAgICAgICAgICAgICAgICAgICAgICBVbnNldCBhbiBlbnZpcm9ubWVudCB2YXJp
YWJsZQpAQCAtODA0NCw2ICs4MDQ1LDE4IEBAIGtleSBhbmQgdW5zZWFsIGl0IHdpdGggdGhlIGdp
dmVuIFBDUiBsaXN0IGFuZCBiYW5rLgogQ2xlYXIgdGhlIFRQTTIga2V5IHByb3RlY3RvciBpZiBw
cmV2aW91c2x5IGluaXRpYWxpemVkLgogQGVuZCBkZWZmbgogCitAbm9kZSB0cG0yX2R1bXBfcGNy
CitAc3Vic2VjdGlvbiB0cG0yX2R1bXBfcGNyCisKK0BkZWZmbiBDb21tYW5kIHRwbTJfZHVtcF9w
Y3IgW0B2YXJ7YmFua31dCitQcmludCBhbGwgUENScyBvZiB0aGUgc3BlY2lmaWVkIFRQTSAyLjAg
QHZhcntiYW5rfS4gVGhlIHN1cHBvcnRlZCBiYW5rcyBhcmUKK0BzYW1we3NoYTF9LCBAc2FtcHtz
aGEyNTZ9LCBAc2FtcHtzaGEzODR9LCBhbmQgQHNhbXB7c2hhNTEyfS4gSWYgQHZhcntiYW5rfQor
aXMgbm90IHNwZWNpZmllZCwgQHNhbXB7c2hhMjU2fSBpcyBjaG9zZW4gYnkgZGVmYXVsdC4KKwor
U2luY2UgR1JVQiBtZWFzdXJlcyBldmVyeSBjb21tYW5kIGludG8gUENSIDgsIGludm9raW5nIEBj
b21tYW5ke3RwbTJfZHVtcF9wY3J9CithbHNvIGV4dGVuZHMgUENSIDgsIHNvIFBDUiA4IHdpbGwg
bm90IGJlIGEgc3RhYmxlIHZhbHVlIGluIEdSVUIgc2hlbGwuCitAZW5kIGRlZmZuCisKIEBub2Rl
IHRydWUKIEBzdWJzZWN0aW9uIHRydWUKIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
