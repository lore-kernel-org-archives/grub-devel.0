Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1347CC71157
	for <grub-devel@archiver.kernel.org>; Sat, 21 Jun 2025 15:51:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uT0Ua-0005zI-BY; Sat, 21 Jun 2025 11:50:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0US-0005yE-Bu
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:50:48 -0400
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uT0UP-0002IA-15
 for grub-devel@gnu.org; Sat, 21 Jun 2025 11:50:47 -0400
Received: by mail-il1-x133.google.com with SMTP id
 e9e14a558f8ab-3ddd1cf40cfso10247405ab.1
 for <grub-devel@gnu.org>; Sat, 21 Jun 2025 08:50:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750521042; x=1751125842; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=bHT81W8iqYVlWLBy0gOd1XEtsfgqB8UxHJ+aUJ4mXWs=;
 b=Zmqoy45JKTWi6zYLAerULwpcgGDemsaBqf/GCTbP3EH0vj08oL4a7Id+FMt5sUUtdC
 8Leke5t1JGJbS6hxzUv37bb6Ia1CoLaCgOPDksztJzL6r7Qd0GV+OMxhCY3WcpjU4WwB
 KrWgFQsf7mfTwOVfE7bHP0EWZ4aUGj+vY8PDHZYd5Nox+/UBFMaJ6pNUDVe67cnmB8mZ
 ePLkFl8ZVzA+/7Akc7igJU3i81MFUND3w++RS2oymqAR6PoDOHMjI1tM1Jz5ehl2ehGj
 H4C7MCsQBVz9+L4w/BVj6OfNhOQxkzhm5Di008YUi5wRb4s0n/qWb6tpPHfXDrCbxN5j
 bZ3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750521042; x=1751125842;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=bHT81W8iqYVlWLBy0gOd1XEtsfgqB8UxHJ+aUJ4mXWs=;
 b=t/h67Qsxv4iUQLx4Z8G9lkbqbfHa9RRfbTCPA6YOAfRvfPQ5iFzTOihxcPEShf+0cf
 QgHK5a/GiPw3W17uiOVGG5EuIgJlG/Jf5QVZRO6XW+FnctLYI/vAzxOEGTG5iJ+f+Ytd
 S5iei8MZiMvWaWvNDqAroY0zeUtuoPvjJgBy/72MvmuUEqNJG6d1NVbJIpIhmEulOpYb
 QCKlh1KMeIop3M3lSrGGRz6HxA/RwouMfSXLS8E3jlRlAvZnXqJTVtU7EIandYYbEuqz
 tJpMpj0LQjZ4WCHu9NB4Oam/GMPevitKlJc732IsBd8x00qnSWvazpqHAcTFxEDrDtnj
 dsnQ==
X-Gm-Message-State: AOJu0YxGC6uDnqQkndcyDC1J5gFux0JkJJwL7yPFThxHDdgzAwn8eNoj
 Kqz6WbAg29rr2IHRhfonR22GPjXIHxo/G/bbT8vtzdsnB8FyPr8N2NzdttgVlA==
X-Gm-Gg: ASbGncu8Cf4D1q8QXo2V4dAyZuoBSkdTIQBPY2aCCQU5mw6BjuHBXBMT0WQor5je49C
 kIWDc1DW56QCFw3hsryQf+HGPgAGPLDSOfQV3UZOCoU8k1i9yM+i2pZ8yEQPZRzq8cfUKyS9QNR
 /vXAKS/2LCKi0wQA+6HBVA+ltJgCkBigY7Lxwx/yWIf7XjvM/Z1E0gQnUERAqeeg5hetigyZMSR
 xmLpdsKi+QdOyAJlcePDP5xBYV9y1JytfZfAYFM5fYK6Myi2Xu6OrAuroz4eB+O6ehKgM8GRnHK
 ODeJ7hFiJQl7t+wwacI5cSqPv4nvJ4ofCO9xl+x0QlL6jqfXgaK3NqGEjm/a8BLfwpKOyCye06D
 NEWmOqFkK44DhnWHyRdVpt0FwZAV9AlUooMAEtNpcs48dfzYhqk08Z0x2LIFJbw==
X-Google-Smtp-Source: AGHT+IHL+ToZvNztzfyg3y/OAzxNhDhq/TIPzDk1FFxkdu5okL/aI3SmimHAG0HNZXhDZ4++1GYQTA==
X-Received: by 2002:a92:c241:0:b0:3dd:dd39:324c with SMTP id
 e9e14a558f8ab-3de38c35458mr68615695ab.9.1750521042520; 
 Sat, 21 Jun 2025 08:50:42 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3de37747770sm14516405ab.59.2025.06.21.08.50.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 21 Jun 2025 08:50:41 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] grub-shell: Correct Test Failures
Date: Sat, 21 Jun 2025 10:50:37 -0500
Message-Id: <20250621155038.146060-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x133.google.com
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

SXQgd2FzIG9ic2VydmVkIHRoYXQgbmV0Ym9vdF90ZXN0IGFuZCBmaWxlX2ZpbHRlcl90ZXN0CmFy
ZSBmYWlsaW5nIGN1cnJlbnRseSB3aGVuIHJ1bm5pbmcgJ21ha2UgY2hlY2snLgpUaGlzIGlzIGJl
aW5nIGNhdXNlZCBieSB0aGUgdG1wIGZvbGRlciBjbGVhbnVwIGZhaWxpbmcKYXQgdGhlIGVuZCBv
ZiB0aGVzZSB0ZXN0cywgZnJvbSBncnViLXNoZWxsLgoKVGhlIGZvbGxvd2luZyBlcnJvciBpcyBz
ZWVuIGluIHRoZXNlIHRlc3QgbG9nczoKInJtZGlyOiBmYWlsZWQgdG8gcmVtb3ZlICcvdG1wL2dy
dWItc2hlbGwuMlZ2c1Y5WmtINic6CkRpcmVjdG9yeSBub3QgZW1wdHkiCgpUaGlzIHdhcyB0cmFj
ZWQgYmFjayB0byB0aGUgY3JlYXRpb24gb2YgYSBzdWJmb2xkZXIKaW4gdGhlc2UgdHdvIHRlc3Rz
IGZvciBuZXRib290LiBVcGRhdGUgZ3J1Yi1zaGVsbC5pbgp0byByZW1vdmUgdGhpcyBzdWJmb2xk
ZXIgd2hlbiBuZXRib290IG9wdGlvbiBpcyB1c2VkLgoKQW5kcmV3IEhhbWlsdG9uICgxKToKICB0
ZXN0czogQ29ycmVjdCBuZXRib290IGFuZCBmaWxlX2ZpbHRlciB0ZXN0IGZhaWx1cmUKCiB0ZXN0
cy91dGlsL2dydWItc2hlbGwuaW4gfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9u
cygrKQoKLS0gCjIuMzkuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
