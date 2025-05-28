Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01CD7C54ED1
	for <grub-devel@archiver.kernel.org>; Wed, 28 May 2025 03:47:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uK7kY-0007Ax-4b; Tue, 27 May 2025 23:46:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sumeet4linux@gmail.com>)
 id 1uK7kU-0007AV-1i
 for grub-devel@gnu.org; Tue, 27 May 2025 23:46:38 -0400
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sumeet4linux@gmail.com>)
 id 1uK7kS-0008B4-Dm
 for grub-devel@gnu.org; Tue, 27 May 2025 23:46:37 -0400
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-70e3e0415a7so5402447b3.0
 for <grub-devel@gnu.org>; Tue, 27 May 2025 20:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748403994; x=1749008794; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=+lieNnT2byHaR7vpvYXscut3yZbHDTJaiRnOKB3Ny6s=;
 b=YWdzBucKEDZKuibD50hg3JPkXf4ipQcv6DepFs1gokoYYlm0/0+3rkXbYZejnctLIV
 VIs0JS6uidsVCr03RMWGYUZufVnkJP2FkB9cHcVjH0UveT5LeSCI88qUqaznx1VUHr23
 I7BHD8dZ+zhZXMbhYdmwzVGBKN7NfEba7TovwdaiB+Fo18FcKav9UN9FdO8NK5NLfPJ/
 +U0XgKAn0pfAEdUyKYH3XGfoLIjpFYHZ1irBWEvdeljJ9lzq9y6qNzsa35rQn8c/RBuT
 Z9DzS8JsZoo3WyPczDKC8DK7e40KjSsO+ss8EScVO4X3b7Lm0ygAyetIBg0biKRvhfeV
 8NPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748403994; x=1749008794;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+lieNnT2byHaR7vpvYXscut3yZbHDTJaiRnOKB3Ny6s=;
 b=bWHowniDJL9cYLeRJ/zmqlWM7vreBDlm1V6RGtnjuBNK2f7Y/QIbsjb6JCwULrA/My
 tUCq95NIIlfYbInrYj1q0QXGwUJnpadqqQhfB2a/uWRsk3EockSPkNapQdUXECKPgHWh
 jTBsU6pfrCYrqFq2k7h0NW4mXmP4qkLjWa7reecRi4zsICAexOgC8kcEzfKD4LO146x2
 HIMH1HWPdeYyRGeJH8NhN4lEA4ohjnOVazVqsboNvlWGhTqEufgHpXKyPD/YdW3M3gY1
 IFHcrmSi6rmk+jbbgDSrsmRK2pKVJXQDMJTij4fKHZ69i1cfPqpfffS14AB8G3764Vh8
 853A==
X-Gm-Message-State: AOJu0YwwJdrQ/jUnvwt3bX8FJjPYZslRa0uYMOZxGYIXSVuZvrV9BQXR
 PiKU9dzzunIagb9Z3+w7c9pBbWSO+EzFVueJMZVj1B+HWgiuQXXYK7hdJhByAY7qE7LLp2Ky3qu
 iz69LCW0CJjKfGKYDGHH7xdFfEoL8K3cG7XSX
X-Gm-Gg: ASbGncs0vrkokGauLuVaDJ6EEuS/dKyZ8vqGGB0iN1HoY5IHQqc6mRuj8hoGVOzgbk2
 W80NG3oO6xLKk/C9Jcpp6Ae7WM1ZeXddt4VJK2sIwQsnn9Hn2xXyvpkphZ8kLw08rep7VzNl9eL
 CHO3g1WVHe4ClddQSyweN79XXe8s4xwuF3cw==
X-Google-Smtp-Source: AGHT+IHC4+8Ifh8xX8wiE22cwCyoC6N+5Dnd9VDjTQMZOk+is1PHD2XDKE8AXwoLidyYv9SZNbXtvcyJMcoNua8Rwy4=
X-Received: by 2002:a05:690c:f8d:b0:70e:77df:f2f9 with SMTP id
 00721157ae682-70e834b6b4cmr46894487b3.15.1748403994507; Tue, 27 May 2025
 20:46:34 -0700 (PDT)
MIME-Version: 1.0
From: "Sumeet R.P." <sumeet4linux@gmail.com>
Date: Wed, 28 May 2025 09:16:21 +0530
X-Gm-Features: AX0GCFtruq2Mp2qP2g-Tfppr3FfedE51ONIzr-tXx5ToyutGRsZPHB0mFlNDcA4
Message-ID: <CAJ9orWSDc+VVEcWwZ0TFBJToXQErPdQXhkHGpcibn0UmJZCcpQ@mail.gmail.com>
Subject: Load single binary under grub
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=sumeet4linux@gmail.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============6070976532405751707=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6070976532405751707==
Content-Type: multipart/alternative; boundary="000000000000043bef06362a07d8"

--000000000000043bef06362a07d8
Content-Type: text/plain; charset="UTF-8"

Hi,

Can we pass and load the single binary under grub with UEFI support?
This single binary contains the vmlinuz and initrd images.

Thanks,
Sumeet.

--000000000000043bef06362a07d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br></div><div>Can we pass and load the single bin=
ary under grub with UEFI support?=C2=A0</div><div>This single binary contai=
ns the vmlinuz and initrd images.=C2=A0</div><div><br></div><div>Thanks,</d=
iv><div>Sumeet.=C2=A0</div></div>

--000000000000043bef06362a07d8--


--===============6070976532405751707==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6070976532405751707==--

