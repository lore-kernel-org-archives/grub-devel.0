Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 417C4CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:47:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKnB-0004UL-VP; Tue, 02 Sep 2025 02:46:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmh-0003zt-Eb
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:28 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKme-0001IE-RJ
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:26 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3d965477dc0so492279f8f.2
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795583; x=1757400383; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=J3v4XvYoi6uV9anJrV2XohvwKO28SOv1oRVljb1pmGo=;
 b=DyjQrEPgIMu0lAyN30uULbw3VRL1MRSUDQ2DuJz+Ws7w1dkXIAati57hH1R47Rz7pW
 xxLgxVNXlQnX5knTt+OQXHwFgGtWkTgYeRjhwK8gDQ0vVSHHhBHNhzJJEZk50E06jmVI
 xZqGPw8Nht4rjmUFBeav+09dy0UEDF1IHNNy0Bmq7ZLg3HkcO9w2mBibef5uKnCgnI3O
 F9bxqTQN7id1rUdO1BJi7LWjgP6x1QF/8xQMr0IDNMswZGZ3aT6tEILg5w4rTcKBbmmn
 ibtZ1I40Gd4MB16eOFs6YGQf81oU5hGYWq5owOQcxH/37yt32ywAevT2W8D8TKZX2Nzi
 aWaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795583; x=1757400383;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=J3v4XvYoi6uV9anJrV2XohvwKO28SOv1oRVljb1pmGo=;
 b=dxvxrXJdNPI0gxe7CtbwtfF/NjF2h9vfEQjIY76jTARVvi7CRgPXrz66TBiadGDWaM
 BJpQPRcF3Y/ZB+2zJh6ifnIEPMxMclQ8nJdo+FZ2xc/V/POrluX6ejVjtJv18B27yr7b
 j9gyTnntTTyzSw5z7Q2AXYKO3OX1j7+bILrfaWjN963OQAkvKORI6TflOLOtUHitzyV3
 AFL6O9u4oJWp7bZGeuT4lWOFOzsnAvba8bGaI/PV+R3F2ciZI9/7P4GgXzE0yfWuw+IJ
 6VRXSShElQuV2oVcd11wDDY51GBWuJENJaV7PJL+Olh5OPXBlAZxhKIFpWAiww5NeHjz
 B8tA==
X-Gm-Message-State: AOJu0Yz7CTqBLgYVAs6qpOjfIS/ntF01X/WCKJ9bOJwHBod9VWY3MJnL
 J20IxM60kOLcNzSPeFz3tdy+Lc1ZdPLaUC24mx+PIz58DiaWPWn8N1DoC/PLqvzNtd9P9Uy7Az5
 vconn
X-Gm-Gg: ASbGncuf9zZMnvsoLwZBOO+FFKRUdX+zhi+fG3NyU+/TG8rZQ9XZGA+tnpscP2FiY+L
 2U18DSm8m7ykqKezWWNj1lY5plFTYOnvVmjxtJJoYa9zzq7zoTW4Ka6JZdLpksFD0aZdQ/axt2R
 yqeqozU7Fhr/yyjJSbpKNwZDjUyU3FPpDPpXyu8QGshSADYUFbyMBm9D0BhxiTLpCU0Tl9oz/2X
 jq9z07bqPDwkB2MjDXoE0DVlUqc3hEM75JcrQ/xEHob8QX/d7H2F6FDw9SUNCxDNkXZ93wcON7t
 ml7mwRD/gOxsNB/oAg5mj4Dl8ooy+CjpTEIuadhD7B50OWN0UiZMkZRZXJK0j2KNSjoWalLzrn1
 sDa473kCJ+go7GUOyUkh4TXkhIrFnuYVg8vfaNEiphZlCanbnOkYwDJMVSHGD+U9Jo6LrJAvm1d
 PxJlLgsDu3Y3sKOk0=
X-Google-Smtp-Source: AGHT+IFJ+m+6TMrqBdPTFDKgzzqC9UDE2mWTK9rS5yC4/z2Sg4CjSXV7PcqYYn/9FbTzMV+a8meekA==
X-Received: by 2002:a05:6000:3110:b0:3cc:29e8:d52f with SMTP id
 ffacd0b85a97d-3d1dea86a76mr7750005f8f.38.1756795582719; 
 Mon, 01 Sep 2025 23:46:22 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24905da1b35sm123105875ad.84.2025.09.01.23.46.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:22 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 5/8] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Tue,  2 Sep 2025 14:46:01 +0800
Message-ID: <20250902064605.206895-6-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcyBzbyB0aGF0IHJlbW92YWxzIGFyZSBh
bHNvIGFwcGxpZWQgdG8KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gaXQgaXMg
cHJlc2VudC4gVGhlIGNvZGUgb3BlbnMgdGhlCmV4dGVybmFsIGJsb2NrLCBkZWxldGVzIHRoZSBz
YW1lIG5hbWVkIGtleXMgdGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0aGUKZXh0ZXJuYWwgYmxvY2sg
YmFjayB1c2luZyBmc19lbnZibGtfd3JpdGUuIFRoZSBmaWxlIGJhc2VkIGVudmJsayBpcwpzdGls
bCB1cGRhdGVkIGFuZCB3cml0dGVuIGFzIGJlZm9yZS4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEz
QGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVudi5jIHwgMTQgKysrKysrKysrKysrKysK
IDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnVi
LWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggY2EzNzg3Yzk4Li5iMmFhYzhl
MWYgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnViLWVkaXRl
bnYuYwpAQCAtNDczLDE4ICs0NzMsMzIgQEAgc3RhdGljIHZvaWQKIHVuc2V0X3ZhcmlhYmxlcyAo
Y29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKICAgZ3J1Yl9lbnZi
bGtfdCBlbnZibGs7CisgIGdydWJfZW52YmxrX3QgZW52YmxrX2ZzID0gTlVMTDsKIAogICBlbnZi
bGsgPSBvcGVuX2VudmJsa19maWxlIChuYW1lKTsKKworICBpZiAoZnNfZW52YmxrICE9IE5VTEwp
CisgICAgZW52YmxrX2ZzID0gZnNfZW52YmxrLT5vcHMtPm9wZW4gKGVudmJsayk7CisKICAgd2hp
bGUgKGFyZ2MpCiAgICAgewogICAgICAgZ3J1Yl9lbnZibGtfZGVsZXRlIChlbnZibGssIGFyZ3Zb
MF0pOwogCisgICAgICBpZiAoZW52YmxrX2ZzKQorCWdydWJfZW52YmxrX2RlbGV0ZSAoZW52Ymxr
X2ZzLCBhcmd2WzBdKTsKKwogICAgICAgYXJnYy0tOwogICAgICAgYXJndisrOwogICAgIH0KIAog
ICB3cml0ZV9lbnZibGsgKG5hbWUsIGVudmJsayk7CiAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZi
bGspOworCisgIGlmIChlbnZibGtfZnMpCisgICAgeworICAgICAgZnNfZW52YmxrLT5vcHMtPndy
aXRlIChlbnZibGtfZnMpOworICAgICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsa19mcyk7Cisg
ICAgfQogfQogCiBzdGF0aWMgaW50Ci0tIAoyLjUwLjEKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
