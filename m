Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9F87CA0FF0
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 21:55:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ur1cs-0001VR-Kl; Tue, 26 Aug 2025 17:54:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cp-0001UD-N8
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:43 -0400
Received: from mail-io1-xd34.google.com ([2607:f8b0:4864:20::d34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1ur1cn-0004wi-Px
 for grub-devel@gnu.org; Tue, 26 Aug 2025 17:54:43 -0400
Received: by mail-io1-xd34.google.com with SMTP id
 ca18e2360f4ac-88432daa703so230480839f.1
 for <grub-devel@gnu.org>; Tue, 26 Aug 2025 14:54:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756245280; x=1756850080; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=mWd82/CSa+bQw+y2cFbfoUj0s9BgH51kMpZEN4Go8qhe7UAemyXgYWDpqOaloPIN/v
 hmjMtOrZhnADhLs6nxQvGcF6y57TYWUuRfrTlIOnJ52o0ir1+KLTR3bIS9uZDWyIDOPi
 Uar7ToZU/gG+B4YasYquFIT8BqsGNT2zFAk0OuNUiM30aSNMSBqEXjzuXYhfx4jKAXMR
 EfHAD8hx3mTef0C+sKaTPwSsR9LKb6GGrWH6jkciyE0EHC/k0BruRruw+F4dCpVdmWQN
 68tRnLi2kZVaRFy+15Qejo+q47h43nSaQAGtL1zZoh/8+1T5a0+2yGxBy00Ej+p/N0rg
 4iSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756245280; x=1756850080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7vm1xvosCdHYQzyqjzPSpXWhBuNXziTE2TT+SB2i/jo=;
 b=HORXIslLOcAbSxdhqqAobgd+IZGmLBeQejC5jDG9lk/KvkxiXXP0hyuJeHiV0SUq0a
 Z+XMThvmlt1K9wX6AksxuXMZyJxdZm8bMK58nbWPALP0kwABDmvNlgeIhwQGQr0yzeDw
 Bk8FLHZ5wrVaNJ/ahzB0Ae55icdD74FhBCkI5gTnwfUWb2CLlWN7cER6ItkjXcBBK3Bi
 uLV4vjC5oK2d0F4idJuTyzIQMozh0/8VvxGKZmFZT3xjeXbW0Fk1VQoeEd214EWLCShc
 EaGaMkHiJlBbGr663NWWDxETHFdsrZke6DWokp3JEE/5vPwL4h1BVY6IIr9EcISpAMti
 tSYw==
X-Gm-Message-State: AOJu0Yz/OBcLw/7e8QJHHKUs350plTjYvrMqTBgBQnnxdJA60vhn9CF3
 ZnHz3HQFDmOzcVQXgJgtdY/Ut2yWy5mBiuvTVCKp0vsRxfQFEy3QNAMOOdcLyiXA
X-Gm-Gg: ASbGncvevQil9Z4cm92CZMLfoPwqm1+busjX1L6miFj0/fBfCxTbamqEAlOC+iVf/ZK
 hrAuYRNdryLVVnr6OubiaSPdQyxiTV9q39+gYcv8jqplyjG0geaIh4BPKicUEJ1kNhk4B0K6hEu
 rawRtNVobeHAqF7mu0RwE2omIaVMJofHjKWAwQJrQz2iATucG/4BMiyNuYiMBtdwL1GCKODdLVF
 OhV1g5h6Lz8alolNlfSvnRKRDzagfdSF7nPby6RpgyjBGZ76hH2Q89uqykmYd6VnuCfOx+wrBPH
 0nt9DzNCCq+7Ojhw6HGDCJiY06yLRaug25U0w8F28hPOw0rKGIYrHwE8T8jJuRKrbICcpElbCt0
 Wo8vIH9neVVjUOfn/RRl94hWA1/hoKYgvycxFAX3OkSn33khL3LdELuQrzSOgTBmlgzWk+4TZ1t
 4lmjSogYJ5LQ==
X-Google-Smtp-Source: AGHT+IHI+NTFqQrdtjK70AOAtwULpHX20O3T3OB4Vys6xU30lkJcOG0DEqEKSJ2YIAhGKhytkmUT5g==
X-Received: by 2002:a5d:8ad1:0:b0:881:864c:3c33 with SMTP id
 ca18e2360f4ac-886bd2008cdmr2347603639f.13.1756245279718; 
 Tue, 26 Aug 2025 14:54:39 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886d8779b31sm501878239f.6.2025.08.26.14.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 26 Aug 2025 14:54:39 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v3 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Tue, 26 Aug 2025 16:54:28 -0500
Message-Id: <20250826215430.12865-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826215430.12865-1-adhamilt@gmail.com>
References: <20250826215430.12865-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d34;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd34.google.com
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
