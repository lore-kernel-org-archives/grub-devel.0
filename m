Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D23EFD7F9F
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 12:01:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvwWE-0003OS-Hn; Fri, 27 Feb 2026 07:00:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vvwWA-0003O3-Ew
 for grub-devel@gnu.org; Fri, 27 Feb 2026 07:00:28 -0500
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vvwW7-0000TB-6I
 for grub-devel@gnu.org; Fri, 27 Feb 2026 07:00:26 -0500
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-7d4c12ff3d5so2022542a34.2
 for <grub-devel@gnu.org>; Fri, 27 Feb 2026 04:00:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772193621; cv=none;
 d=google.com; s=arc-20240605;
 b=jfEgfyNT41hGX3wHNmcSx+lbIJZV2uheqQ87ramameLf+CA33Y/uGikjygQf8iukDB
 Lowds+YCHabVbUdY+cnw0Zwpg6aLpoelTn/mogJgCFDa79bB9Khf1x++XjPmBHesFtPH
 7PV0illKUthSRFXdmCg+iq5By8fazzGEhuGTr3seyBAlBv5lLn5XJCEXLbkbmptTe2cI
 0WSoNzw0/26FlDpT7bkTOplYPLgEUKEHTfDrrxaNN+5Phj27wbX3R0jEifH8Uoj8wwVi
 CqqqLowFDPak+0mcSNZJETzaB/K+NF87ubhmwH1um/DgrKJsaOz+sM4JalEXKj0i4P79
 Vy7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=bW1USZiklVI2V79KHtm9mccVhOuUVKIvL7NhRLIqYh4=;
 fh=0/mV3AsWt5uyi5QvQsn/nBkL6qbSFsD/UpFu3BQX6Fo=;
 b=Vryb1R0PWLjMWH9t0fRFpTGqsW3lZEBYU+pAcwHso4/kaWjy4zmudNgkOE2rhKdEHs
 t9JbEnujfBVifjMJWc1LDEGQapZcaL06GRzaNPhnKBA3dUmKeYbSnoeyUgm1ljm7v1oV
 4+VawPTXyuSaeLjMW4qQvDxomr2yazOtLBJb/EIHF7eplbDfUunZiwefE5qLk0vT6dwJ
 FY2OuskBe7B0lUOGieU85FCdFD1F0Nut+78vyUkzYQV2L0ImLKimJVigedfSIuFsbVH5
 LLvv6aXkRCWuCI7CtfHg+lXbHcM6ysZGaJvCcqsbYFPX4a45g1nIdMAv+/okXAozdoCK
 T11Q==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772193621; x=1772798421; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=bW1USZiklVI2V79KHtm9mccVhOuUVKIvL7NhRLIqYh4=;
 b=G6U+2g/ozB7nL2Bo4Y4S228i/qdPvx2Hvt3qZuA6067MKmfT7KmARXPBAHra3mI+mY
 wOzbuVc06qf/4kPurnZn+VOhiGkSwlhUYIypjGCdLq7Z/BdThc0vOexhz9BhV/uqaW78
 d9q4meLpiH6zGCiYaPsFp+VnxKzxcgpXY9rRlGdoi1G6+/H091CiBo5wCbo7WVi7EE2T
 W8NEeO6YaQoXOcnusE73rG9easpzV8f91cJpgaksW4DUS8/QEAxD1s7exCyY+QDAiOr4
 H+Gx5zgPLdOTqgzV220fiYp7i8KLXBFpDwWC5ISy2VRzxdfmSQ1qRQhxUccaEpbh/Lv5
 ocWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772193621; x=1772798421;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=bW1USZiklVI2V79KHtm9mccVhOuUVKIvL7NhRLIqYh4=;
 b=IE6qvcPEPcqyBhbvvlEfR7AIvToacC/TYGLCu05eKOlkgiOj0uahcZrYWkwfHoEAnF
 zowQSbEguspdXadJPc2FSjQ7SX+lQRslXU1+ngTynWQyXkr6cQmpfX778wyTmVBIrsWC
 jISehFe55aEWav0Wu7D6bBdxVhcj9PSGbRPH23jgf+H+A33s8pbPQ+GMYhQ5U06JESnp
 aZgfbFn58dhzSkFrzGCOnNVWmKs70Alkb7ZJ2KSYD0b0MLeZWty1nQIAPmGvAhUAQeCZ
 /gqe21meJ8GIOzFb09/TWkGohZY7Xg68CqLBQWqfyT+pR9c44OE4x6+/HyPdS+V5+3PR
 +0ww==
X-Forwarded-Encrypted: i=1;
 AJvYcCV+cp9Jq5XjFxTIy3pgDsj8OUwVivfz2w9XWqWka2AhPtVxVb+9OKIQ+L7CaB4xU9KeJC+GOy3C2bgy@gnu.org
X-Gm-Message-State: AOJu0YxQn0QhZbxSFdPmHNK9R8JbUZdV2R+tFvC/v1/xFBbnZeOHFhk7
 jhPmfemrgOW7oYMaIWr7jTKeJaChJpI0IOJagRcrEyxCCadoMLTnE+kflmUlux9hwmFnpssk2SE
 72GhhGt4BfGqww+ZmOkYEb0b38DDV+f0=
X-Gm-Gg: ATEYQzx9AIn3Z7APqQjU4OuzvNFUXrHYIk+FcD537dulH7Ggwd6GgmQPgz0Z29F0zNc
 fDimlh++FJemDNFkw8U0wcBfqmAio/P/j2SuKxzaWkruZv0R+xlR+1e/QbeBi8GuXchBR2TAOdy
 Uksxm516VjCChUUwWumD8nk+oJgKImFB5433A9YsNRIkcly2TMNMEX6gDrTcogkwJyM9afxEy7P
 W9K2B2ZvKUGrkaxaeF30uZio1b5X4gONI5hc8mmLpAyjZxY3AirSnxzNvUJfED8af39QrHs4KD0
 DcxdciVnU0p2jG1vw00VTUIQ1GudCiJkRstckruYo1D0wpRMWq6KlaoPMal2keHiqOMq2yr46Bi
 5AoD7V9988vHdZPwNgNvKdRDhdOg=
X-Received: by 2002:a05:6830:3696:b0:7d1:91a7:8e15 with SMTP id
 46e09a7af769-7d591c1e4c5mr1562257a34.33.1772193619730; Fri, 27 Feb 2026
 04:00:19 -0800 (PST)
MIME-Version: 1.0
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 27 Feb 2026 06:59:43 -0500
X-Gm-Features: AaiRm52qY2AHMEv5CQMMFEdX5e9-nXE5WlusYu5_MJo3tIsZCwzeGaEUtYc3Lvs
Message-ID: <CAEg-Je-f=LSXBnVJjBUKBHp+Zph5D0U9o-QYdROGG=EkTu_akw@mail.gmail.com>
Subject: "efi" command support in blscfg?
To: Alec Brown <alec.r.brown@oracle.com>
Cc: Marta Lewandoska <mlewando@redhat.com>, Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::335;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x335.google.com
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

SGV5IGZvbGtzLAoKSSB3YXMgd29uZGVyaW5nIGlmIHRoZXJlIHdlcmUgcGxhbnMgdG8gaW1wbGVt
ZW50IHN1cHBvcnQgZm9yIHRoZSAiZWZpIgpjb21tYW5kIGluIHRoZSBibHNjZmcvYmxzdWtpIG1v
ZHVsZT8gRm9yIHNvbWUgcmVhc29uIEkgaGFkIHRob3VnaHQKdGhpcyB3YXMgaW1wbGVtZW50ZWQg
d2hlbiB0aGUgYmxzY2ZnIG1vZHVsZSB3YXMgZXh0ZW5kZWQgdG8gc3VwcG9ydApVS0lzLCBidXQg
dXBvbiByZS1yZXZpZXcsIGl0IGlzbid0IGFjdHVhbGx5IHRoZXJlLgoKSXQgd291bGQgYmUgdXNl
ZnVsIHRvIGhhdmUgdGhpcyBmb3IgYmVpbmcgYWJsZSB0byBvZmZlciBkcm9wLWluIGZpbGVzCnRv
IGNoYWlubG9hZCB0aGluZ3MgbGlrZSBtZW10ZXN0ODYrIG9yIG90aGVyIEVGSSB1dGlsaXRpZXMg
ZnJvbSBHUlVCLgpPciBldmVuIGNoYWlubG9hZCBhbm90aGVyIGJvb3QgbWFuYWdlciAoZm9yIGUu
Zy4gV2luZG93cy9SZWFjdE9TIG9yCnNvbWV0aGluZyBlbHNlIG9kZCkuCgpUaGFua3MgaW4gYWR2
YW5jZSBhbmQgYmVzdCByZWdhcmRzIQoKLS0gCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8g
QWx3YXlzLCB0aGVyZSdzIG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
