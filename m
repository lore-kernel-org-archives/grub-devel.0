Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA7E4CCF9F8
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 04:05:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGrF4-0002ha-7D; Wed, 05 Nov 2025 23:04:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrF2-0002gl-64
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:56 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrF0-0000iV-Qi
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:55 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-4ed7024c8c5so4436981cf.3
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 20:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762401893; x=1763006693; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yxQa26v0yWZsgA3xhA8oz7G8lH0TKkk2t/3lIkNkdwo=;
 b=UJO3ZV20A3Lpjvb+r4/XF6Xx+ig4J47cy7+TPjH/MnDv3/toGhmQgYeHsbLgy4IAnF
 VH3bR2v4EVeJFN7RDC6KN8cjvmGcLfV+kNTcd2v9BHgS1BcsdWj+++FSnZ5+LPbbR2EA
 Xj84kipHAx8zAcFuHcwNFJpOi88lAi4jSanNUoo2Kqg760AzxU7W4I2s+QXqYPYY8WE/
 pULXjPX3wM6kW75LGSbxRZEXWi+ytrba/5xIeBSeNb1axYeJkLfbqFE8oQHFPlRXo7yw
 eLtL9vvn4s/MRkgL/CASX0A1DsZcW960L1YnSx+k9Jr5dJ46ditXYaUgvk9sGH4FiMe7
 bqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762401893; x=1763006693;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=yxQa26v0yWZsgA3xhA8oz7G8lH0TKkk2t/3lIkNkdwo=;
 b=QoxkqtOZwyA6muHrK2zdOS2We4wi3r+OWXGeOdmU63gbW2OQHtuQVIkS7ZEDq8dQRV
 Lr/N+y9MGsIlFCwbxfwrj19GHf8cFt1j/W246WZjuhyee0VwOwDoUpA2pteFqkkmdjMP
 0JBvbk14cUpp98TQ5T6obgzKvEt1qxONg2ufUelQgVdBkODlung8SnQL6mTVkMcBzPs4
 Jnpm6rZDbbWNPiOj3SxUmwU+Zj7wAhBIv0t3iUijOZ3yI97Mv7MWoj4sqDruwDvJC4o6
 H2G41Aaml3Vxq7ZDkOZkL0u7u+x8Zn/p7/FWYd59PEosN/3Du/eiuIC5oOyMifnwPAiq
 8LHg==
X-Gm-Message-State: AOJu0YxVS7zK6m/YOraTc6GmQctl3ITWmoRkMgkiPJRKzHe5SYn+bjj3
 MKfgqPkZpUs+OBVIcgGp1B73RZY2ehsWiMn4LyoAEjdL+Fx9o2x40ZLqszXeH3pp
X-Gm-Gg: ASbGncu3SUenKAr8wPUZOIOGModmRTjKCoCqGMxpYHawaky4+KEsO/utkcH+9BqmXLq
 EGUzlGNa8seIx2al5bAhluSKKct/CxGPwSX6ekRY04sugZgKG7D5jQYrNg3aHVwJoV9DGP3jG9J
 xK4l3+/odnHEpubjNahN4PkgY96nlDTlDO73kSNnuLQUzp5/kD+2VxgRfEK2Z2yTfhlRsJmwXOH
 L8DsRQqK+T7jLBUL3R7iZUwjUpZkhzavooo75wyy8UfyVkKnsethYI9JGWvls4NXAFn5rHNDt5X
 EvEZlsjBPmuL2Z/Nw/EwE8790lsd+QgamQq5okDqFaRAVgx2euVSH+j2r2jwvUniLP5u3FpQQRQ
 et6iwOoP3Jo6f2FBK1txiKWsZqRfAt+xFNDLtr2tcvGTCqe4t9NU03trsx3+TWq98LuipTEjeOw
 RLO1O2JU4FZilHix4OZ7y1DUYXaWD7Hmh7JNLXZDCBEUqC34HMgU7o9Z3ROX4U9vjEnXI=
X-Google-Smtp-Source: AGHT+IHgOImUPpNiVtiuRZxP2jHqduKjh6rZqV+CxEnWzx/p23WuNKZQqXOmobNIyKtKfHUqyGacqw==
X-Received: by 2002:a05:622a:1cc9:b0:4e8:b478:66 with SMTP id
 d75a77b69052e-4ed72673eaamr71084891cf.82.1762401893175; 
 Wed, 05 Nov 2025 20:04:53 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-880829f7a3asm11293346d6.40.2025.11.05.20.04.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 20:04:52 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Wed,  5 Nov 2025 22:04:27 -0600
Message-ID: <20251106040435.146539-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106040435.146539-1-adhamilt@gmail.com>
References: <20251106040435.146539-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x832.google.com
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
ZnMtdGVzdGVyLmluCmluZGV4IDIyZTgzODY0Yi4uZGI2NDhiYjU5IDEwMDY0NAotLS0gYS90ZXN0
cy91dGlsL2dydWItZnMtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIu
aW4KQEAgLTg4MCw3ICs4ODAsMTEgQEAgZm9yIExPR1NFQ1NJWkUgaW4gJChyYW5nZSAiJE1JTkxP
R1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCXhuaWxmczIpCiAJCSAgICAibWtm
cy5uaWxmczIiIC1MICIkRlNMQUJFTCIgLWIgJEJMS1NJWkUgIC1xICIke01PVU5UREVWSUNFfSIg
OzsKIAkJeGV4dDJfb2xkKQotCQkgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAi
bWtmcy5leHQyIiAtciAwIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJ
Q0V9IgorICAgICAgICAgICAgICAgICAgICBpZiAibWtmcy5leHQyIiAtciAwIDI+JjEgfCBncmVw
IC1GICJ0aGUgLXIgb3B0aW9uIGhhcyBiZWVuIHJlbW92ZWQiOyB0aGVuCisgICAgICAgICAgICAg
ICAgICAgICAgICBNS0UyRlNfREVWSUNFX1NFQ1RTSVpFPSRTRUNTSVpFICJta2ZzLmV4dDIiIC1F
IHJldmlzaW9uPTAgLWIgJEJMS1NJWkUgLUwgIiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0i
CisgICAgICAgICAgICAgICAgICAgIGVsc2UKKyAgICAgICAgICAgICAgICAgICAgICAgIE1LRTJG
U19ERVZJQ0VfU0VDVFNJWkU9JFNFQ1NJWkUgIm1rZnMuZXh0MiIgLXIgMCAtYiAkQkxLU0laRSAt
TCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIKKyAgICAgICAgICAgICAgICAgICAgZmkK
IAkJICAgIE1PVU5URlM9ZXh0MgogCQkgICAgOzsKIAkJeGV4dDRfbWV0YWJnKQotLSAKMi40My4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
