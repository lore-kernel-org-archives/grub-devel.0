Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32131EF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:07:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr46d-0007BW-9B; Fri, 13 Feb 2026 20:05:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46b-0007BL-Oz
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:05:53 -0500
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr46a-0004Mr-GH
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:05:53 -0500
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-896f632d206so42723306d6.0
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031151; x=1771635951; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+5jIm5uijvGt7OWyNSZEi2KQp1LHBGa9b12kTPD9mUc=;
 b=HjTZAlxjhhSVUlY42LEbG5p5NaJX+BO0SMhM0HH4vROoHYL/7wZV+/ob4Bzw3ee3rd
 dqvtHS+VKL7qLJ+Pt9AI/iEEBI50MkBIexcp+uV0gnJ/rTAdD70QeGUGZU+mzsS1fJUn
 NUSuWv2YsXWf2G/syt6n2mOaAxQmkW9zgclURrKsNbQUeKWulisIuQUvYnUCS4pPx3ae
 u7IXNWv4UaIeAgYvK176htcT4synrZZ+FVD5cWU/e3fPbi3iKOdZDJgsOdTTi0dPZG1n
 Nzr2oVSNhbF26EuzQRdw4cxVckICufvcab768WbK+zvrP28kUwvrcVLTrucwmfFo+mh0
 T7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031151; x=1771635951;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=+5jIm5uijvGt7OWyNSZEi2KQp1LHBGa9b12kTPD9mUc=;
 b=ZO/8QOXtvefNiPXbXdOVsm9R08ZHPjNXVuAQ2ZwyVS+ggRgJjhRa+ha3YHfkNmDotc
 ZKsBrQ1EPDp/RWqm5HAmBA1e+48QYTWi46HOin2+3qgg+3IXOJoZ3YLbBVQDZPY+FZUj
 8A6+a6qwZ1EEMaek1MXAsvqgEpANzMmz2zvQ7asvSTcJg2QNZY5ZuUu9dFF740Ni66DI
 6MJ0uoT/IpxK5V8f2rztyQluWG6faT+UqFJQwmZEP6smBuXanrFWEfvd+BLoXOkevkdj
 JqY7qbESmYbYU0TI4yvPbwDXk8h117eB+GiexK9T3V5aDWN8xxbimTNsH1/9ZqGVQLKR
 julA==
X-Gm-Message-State: AOJu0YyXTb63UT/d504hc5AKFEvw6SKXlnnzS+pIavtLQrxZoQHFUz6o
 TdcxXU+SBf72uvzHYKYjqDyPWj2Rt5w5LpivY/Mgizw7Ryuo7zvgmOhAT3jdLw==
X-Gm-Gg: AZuq6aJ1QOnRPh0VYIrpywm2TIXbBb44546jN4prnzGrLm51WI84A+ZevVwA3yQbAn+
 h7XvhgEFj2VdRQUFuOaG+1iKd//RAX/mQBAX5Aa9ibRrEBa7fD/x6NvxseVCBNYHKF0CnhDGktY
 lXxUgmjig6irPS9LDp9KUbZp+oOQqMmgV+N8TXDaFebSCxXuwLvxbi119dzSplfC21/mpNRlIYh
 uUJOG1Q92+KsrCaxAJuxl94ZAW0Uc7NZnsZy+VIaijo3opfNDqBgw+yHUUf8ksjCTVnRw4GVTxP
 5PbHszjJ13FH+EeL7MfENMrHzQwzE4CQj37k75Mf2y+PUnQD+fP4vzoeP23OuFpfJES4S/OXlc0
 uGHNMddWJKgXCCBtBZcQ3SpvwaZQKqwAJHXunjJpykyP0E1zj1+yX7RBYmGrwFpLLGg3MdlyihU
 wW7eq733LtwU2gQfNL4iQfSXapkQsdsA3Owus=
X-Received: by 2002:a05:6214:2466:b0:880:51c6:bee8 with SMTP id
 6a1803df08f44-8973f2fc8ccmr29059486d6.20.1771031151326; 
 Fri, 13 Feb 2026 17:05:51 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8971cd8ca6esm74241426d6.33.2026.02.13.17.05.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Feb 2026 17:05:51 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org,
	dkiper@net-space.pl,
	floppym@gentoo.org
Cc: Nicholas Vinson <nvinson234@gmail.com>
Subject: [PATCH v3 1/9] i386/pc/int.h: conditionally apply regparm attr.
Date: Fri, 13 Feb 2026 20:05:01 -0500
Message-ID: <54819ca3d7dc0f5e76ea2ca5187fa431d2f8fbcf.1771028573.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771028573.git.nvinson234@gmail.com>
References: <cover.1771028573.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf29.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

TW9kZXJuIGNvbXBpbGVycyBhcmUgYmVjb21pbmcgbW9yZSBzdHJpY3QgYW5kIGFyZSBzdGFydGlu
ZyB0byB3YXJuIHdoZW4KY2VydGFpbiBhdHRyaWJ1dHMgYXJlIGlnbm9yZWQuIFRoZSByZWdwYXJh
bSBhdHRyaWJ1dGUgaXMgc3VjaCBhbgphdHRyaWJ1dGUuCgpVcGRhdGUgdGhlIGNvZGUgc28gdGhl
IHJlZ3BhcmFtIGF0dHJpYnV0ZSBpcyBvbmx5IGFwcGxlZCB3aGVuIGJ1aWxkaW5nCmFnYWluc3Qg
aTM4NiB0YXJnZXRzIGFzIHRoYXQgaXMgdGhlIG9ubHkgc2NlbmFyaW8gd2hlbiBpdCBpcyBub3QK
aWdub3JlZC4KClNpZ25lZC1vZmYtYnk6IE5pY2hvbGFzIFZpbnNvbiA8bnZpbnNvbjIzNEBnbWFp
bC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmggfCA1ICsrKystCiAxIGZpbGUg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2kzODYvcGMvaW50LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9wYy9pbnQuaAppbmRl
eCBhNjAxMDQwMDEuLjRiNTY5Y2EyNSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvcGMv
aW50LmgKKysrIGIvaW5jbHVkZS9ncnViL2kzODYvcGMvaW50LmgKQEAgLTI0LDcgKzI0LDEwIEBA
CiAKIHZvaWQgRVhQT1JUX0ZVTkMgKGdydWJfYmlvc19pbnRlcnJ1cHQpIChncnViX3VpbnQ4X3Qg
aW50bm8sCiAJCQkJCXN0cnVjdCBncnViX2Jpb3NfaW50X3JlZ2lzdGVycyAqcmVncykKLSAgICAg
X19hdHRyaWJ1dGVfXyAoKHJlZ3Bhcm0oMykpKTsKKyNpZiBkZWZpbmVkKF9faTM4Nl9fKSAmJiAh
ZGVmaW5lZChfX3g4Nl82NF9fKQorICAgICBfX2F0dHJpYnV0ZV9fICgocmVncGFybSgzKSkpCisj
ZW5kaWYKKzsKIAogI2lmZGVmIEdSVUJfTUFDSElORV9QQ0JJT1MKIGV4dGVybiBzdHJ1Y3QgZ3J1
Yl9pMzg2X2lkdCAqRVhQT1JUX1ZBUihncnViX3JlYWxpZHQpOwotLSAKMi41My4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
