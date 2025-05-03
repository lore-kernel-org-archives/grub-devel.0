Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72C88C369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7yA-0006JS-Vl; Sat, 03 May 2025 04:11:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y9-0006Iu-6C
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:33 -0400
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y7-0001MR-6C
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:32 -0400
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5499614d3d2so1183847e87.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259888; x=1746864688; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JvBKSjeue+tFzPu2NNFGIjoCYLBwtjgMUjxfOGr1zgY=;
 b=TX2Twymqt/FYxH6QojsYhv7nNXxSgonaGXGh3PEGOhg/kOkYQVkP64qB8r/52vHJDb
 F8IK6fmWVKAQt7pnMGHZ1AfGh6vztcfIwIN15NDxI6LM4Alr3Cpd/DNYx2sf0PDWMCho
 UIOt51ioR1CBJMN8JnbVAOY304QGq2Ytc83V0qUIhyW5b445DkkHdOuqNNA4/EkD20rK
 H7tIZKth8FtuvR/y95KFiwF/Kf/V+tZNowPvnWV44WXpfBTa4w+Hy+HE3doDhDQI+LyC
 uxMDHQYERPKWmxKnmgFpqOP2MSwe8bJ5koseTDqT1IR9phzEfLI7tLUAfUg+whm/Kmje
 RH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259888; x=1746864688;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JvBKSjeue+tFzPu2NNFGIjoCYLBwtjgMUjxfOGr1zgY=;
 b=T/J5xReA3f8pIwpzwqTXWoxs78FznyyWzO1fFtVDzV9i51GiiIsA/Sp+b48QDHVde0
 rY2Zuby5D+2mLVQCXakNs0h3/P5cOJ74MHiNcKMCeVyjZ0sXlJ4nYeDxtvUeJ8K3dtM+
 uyLINOhliMRBZd99a5OqfgAV8kJnTF/qGXhzsLw72rVc4IiMpRPYMP1KViDQpuwrsCmB
 8h58Z5GdR9vs7U1s1RVJeyd1QllgN6gxbqn25lEhWIin4HAv5y1z5gYvJLRnHJCV3CoC
 yW+t7jRM42Lu8AQ2UMyahm3tEYUpAvSR8XTsSpPoG7blD4ImlFCseocS0A0Ib4mZPuyb
 rqlA==
X-Gm-Message-State: AOJu0Yw1qSmq0cxEeO7qkDokpMjB4Sjv4VgWodW6LGrJ4hioCGdVzleR
 Y187G2efCws2o5YJ2BB9paDR54XyzqdmL25z2gmiiXOl7tz5aO8aJMBsFg==
X-Gm-Gg: ASbGncsXmFv0+Baa+vDDB0WBePvZ1JPzhy4Whk13ylgRRw865JbXrkfEfEL5SiWy9Nn
 cZ6aOOtnEaXKByATIjN4hnADCDDVL62gGY4Oj4mfucMsrEhlDCVKBCvJ5TLR8pvXeVmPkTRn54L
 7hn9GalyHlVn+1rlMOyr4ysqM54ODul8f+HFGM98vqC+E3GMX3FlVq9JF5ORWzJ0GLxoVJHaP99
 CJEKdYEkjqL/yEdBVx5CLYg6ohWCf/qdNrpwRoVA3d6U0wqG0SfCO7X/4M+GVrVKaJoABKfojB3
 cxiTS1ygbz/aI0p3lxmIa2GS/ibsAtfUYA==
X-Google-Smtp-Source: AGHT+IF5agt8RuaMb9fTswErqPOuCsIRWSqQDyW1ARqpMDMFM1kGRyjzjgbYFLPleRQHCfN6acrdnQ==
X-Received: by 2002:a05:6512:2305:b0:549:86c8:1134 with SMTP id
 2adb3069b0e04-54f9efd7379mr109355e87.33.1746259888163; 
 Sat, 03 May 2025 01:11:28 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94f6affsm689718e87.242.2025.05.03.01.11.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:27 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 5/9] Add cygwin path to unifont
Date: Sat,  3 May 2025 08:06:53 +0000
Message-ID: <20250503081104.13555-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x131.google.com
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
LQogY29uZmlndXJlLmFjIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmlu
ZGV4IGU5YzZhZDhjYy4uODQxN2NlMDA5IDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIv
Y29uZmlndXJlLmFjCkBAIC0xOTI1LDcgKzE5MjUsNyBAQCBBQ19BUkdfV0lUSChbdW5pZm9udF0s
CiBpZiB0ZXN0ICJ4JHdpdGhfdW5pZm9udCIgPSB4OyB0aGVuCiAgICMgc2VhcmNoIGluIHdlbGwt
a25vd24gZGlyZWN0b3JpZXMKICAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRm
IHR0Zi5neiBvdGYgb3RmLmd6OyBkbwotICAgIGZvciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3No
YXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdW5pZm9udCAvdXNyL3NoYXJlL2Zv
bnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250
cy9taXNjIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3IvbG9jYWwvc2hhcmUvZm9u
dHMvZ251LXVuaWZvbnQgL3Vzci9sb2NhbC9zaGFyZS9mb250cy91bmlmb250OyBkbworICAgIGZv
ciBkaXIgaW4gLiAvdXNyL3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUv
Zm9udHMvdW5pZm9udCAvdXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0
eXBlL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy9taXNjIC91c3IvcGtnL3NoYXJlL2ZvbnRzL1gx
MS9taXNjIC91c3IvbG9jYWwvc2hhcmUvZm9udHMvZ251LXVuaWZvbnQgL3Vzci9sb2NhbC9zaGFy
ZS9mb250cy91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvb3BlbnR5cGUvdW5pZm9udDsgZG8KICAg
ICAgIGlmIHRlc3QgLWYgIiRkaXIvdW5pZm9udC4kZXh0IjsgdGhlbgogICAgICAgICBtZDU9IiQo
bWQ1c3VtICIkZGlyL3VuaWZvbnQuJGV4dCJ8YXdrICd7IHByaW50ICQxOyB9JykiCiAgICAgICAg
ICMgUENGIGFuZCBCREYgZnJvbSB2ZXJzaW9uIDYuMyBpc24ndCBoYW5sZWQgcHJvcGVybHkgYnkg
bGliZnJlZXR5cGUuCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
