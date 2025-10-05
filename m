Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55199CAC5B8
	for <grub-devel@archiver.kernel.org>; Sun,  5 Oct 2025 20:16:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v5V9S-0000I3-QH; Sun, 05 Oct 2025 16:16:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aprilgrimoire@gmail.com>)
 id 1v5Uq3-0003Km-Dp
 for grub-devel@gnu.org; Sun, 05 Oct 2025 15:56:11 -0400
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aprilgrimoire@gmail.com>)
 id 1v5Uq1-0002aV-Ci
 for grub-devel@gnu.org; Sun, 05 Oct 2025 15:56:11 -0400
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-77fac63ba26so13998607b3.3
 for <grub-devel@gnu.org>; Sun, 05 Oct 2025 12:56:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759694167; x=1760298967; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=9bkGwPy78t7R+LmdpeuPGP244md+8geEC0LKoAHL1cA=;
 b=gBTuZtV00Gl0kP3xSopPT2ZkJJqmm2w04mTBqPHbLHzzbFfEebrSCCETKokKQ1F9w9
 ym0wXFHE5EzsLw3+P1PhUkwwLcFvHcyo/DCfB9JnurbikYStT762is2TrZoApqF6Ezck
 rEPdqk0Ee51SR/yLGCfl872g0MUY1a2poGAICb/TxKEfrr6IfPonWNOieyMR+EIAcRZU
 S6DvqpnwdPOuIPCCwetjoNbIgDTB6kS7de7hy849XK4vLH5ZHyhCfyH9JdeZt76ZrpuW
 e41R0QoSbcZPIR0p8UkNAGQ+KID1is8g/HO4CThtEpvA0U3HS2F+6tbrecK4TeqUZaOS
 Pxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759694167; x=1760298967;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9bkGwPy78t7R+LmdpeuPGP244md+8geEC0LKoAHL1cA=;
 b=H03rfkj+tqZqwyV7L8H/FYE9k0xGJLNBlXt1uZTcD/9dAZgp3Ltp0Jv48Iv/7B5DRH
 phA4SAv/oHiS5IJbBqdZmUCr9Lqsi0vJ43U6lZ0hc4f2oW3+DI2LBssuRoW7cquu741w
 WX0gWALrqmbyRjmlXoGz37Qb1hAlxeubji2d5V8L+BAFj83ap4tkfjg9ebIFlWP4zHJB
 8GrVoxvlxTP4V9lwAO7FNbzAZA3+N0km5/Bjt+7gwqL9pgr0FFHyL9Ft5yyqqWs/d/4I
 Ps+AG96Dxuy51O5V9vi9VdD0hSSfMqBsoGg3EuybGm+Kf3ajXUi8P+/SpTvmbNfsAzGQ
 Pk3g==
X-Gm-Message-State: AOJu0YwCQZhwMVElrlkitVBqldSkqSDgCSrEFhrYbGbRBIaHJgtVRNf9
 68mgZNXLfReuP1f6h7pl+65jv8fKAl9Au52Xg8TZHuaRAcFbYRPgCWJxu8XaTbgHb2qZ89yrjJR
 dP78QTwgmxMnQYFL6iMnc23uJZfwQ+z6KZaz9aOM=
X-Gm-Gg: ASbGncuclMG7/W9IpW5em0Ywp98vTPrUKZzJZhbe4VlwqNXA/0Iu1F6ZhOL/+ku+X5V
 8JsbqR8y40UvZwHp32Hql9A3U3Q5CQ2pRw9xglqrKkRq7ms9Q7F9VsaGlKkdtr7lBzqs2k7p/wR
 KS4tZIErnFSEwuuU7N1jscfWHw5fiw5ZzBD/ppxcz3rvd2aUxyDZDoqlziUaAnxxesStQAlq5eW
 uSyOQUJWQKHvH/RxnpGg+NuAB43wA==
X-Google-Smtp-Source: AGHT+IGieyk7vPYiSxTdGYp6goPiEXLA9V7W88oT6qdfvys13QeFyShAFkhfDBO2bvRDyZSE/Vcam8s4qU76HMWepNs=
X-Received: by 2002:a05:690e:1590:10b0:63b:7aa3:bb3c with SMTP id
 956f58d0204a3-63b9a0e60ccmr9857484d50.28.1759694167279; Sun, 05 Oct 2025
 12:56:07 -0700 (PDT)
MIME-Version: 1.0
From: Grimoire April <aprilgrimoire@gmail.com>
Date: Mon, 6 Oct 2025 03:55:56 +0800
X-Gm-Features: AS18NWA85iIZb3vWHxl3jDE-mgZtyrYnnwdg3r9sdKJqyIaAHAqVEG3iS6osqdY
Message-ID: <CAAhaqxoxRae=JPi7GwnfbwMPxSLP7AyCJSrn=sBDuVHE+yu0Cg@mail.gmail.com>
Subject: Feature request: Option to only password-protect grub shell and
 editing.
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=aprilgrimoire@gmail.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 05 Oct 2025 16:16:10 -0400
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

SGkhCgpJIHVzZSBncnViIHdpdGggc2VjdXJlLWJvb3QgZW5hYmxlZCwgYW5kIGdydWIgZW5mb3Jj
ZXMgc2lnbmF0dXJlCmNoZWNrcyBmb3IgZmlsZXMgaXQgbG9hZHMuIEkgYWN0dWFsbHkgd2VudCB0
aHJvdWdoIGEgbm90LXNvLXNob3J0CnRyaWFsLWFuZC1lcnJvciBwcm9jZXNzIHNpZ25pbmcgYWxs
IHRoZSBmaWxlcyBjb3JyZWN0bHkuIEhvd2V2ZXIsIGlmIEkKZG9uJ3QgZW5hYmxlIHVzZXIgYXV0
aGVudGljYXRpb24gZm9yIGdydWIsIHNvbWUgbWFsaWNpb3VzIHVzZXIgY2FuCnNpbXBseSBwcmVz
cyAnZScgYW5kIGFkZCAnc2V0IGNoZWNrX3NpZ25hdHVyZXM9bm8nLgpTbyBJIHdlbnQgb24gdG8g
c2V0dXAgYXV0aGVudGljYXRpb24gb2YgYSBncnViIHVzZXIuIEhvd2V2ZXIsIHdpdGgKdXNlcnMg
cHJlc2VudCwgYW55IGFjdGlvbiBuZWVkcyBhdXRoZW50aWNhdGlvbiwgZXZlbiBqdXN0IGJvb3Rp
bmcgd2l0aAphbiBleGlzdGluZyBlbnRyeS4gSSBiZWxpZXZlIGl0IG1ha2VzIHNlbnNlIHRvIGhh
dmUgYW4gb3B0aW9uIHRoYXQKc2V0cyBldmVyeSBlbnRyeSB0byB1bnJlc3RyaWN0ZWQsIHNvIHNl
Y3VyZS1ib290IHVzZXJzIHdvbid0IG5lZWQgdG8KaGFjayBpbnRvIHNjcmlwdHMgc2hpcHBlZCBi
eSBkaXN0cmlidXRpb25zLgoKVGhhbmsgeW91IQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
