Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A0FCC982FA
	for <grub-devel@archiver.kernel.org>; Tue, 22 Sep 2026 12:20:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x8zUB-0007FU-WE; Tue, 22 Sep 2026 08:20:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kavishoffical20@gmail.com>)
 id 1x8x26-0003HI-3d
 for grub-devel@gnu.org; Tue, 22 Sep 2026 05:43:26 -0400
Received: from mail-lr2-x10.google.com ([2a00:1450:4864:38::10])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kavishoffical20@gmail.com>)
 id 1x8x24-0006j2-I5
 for grub-devel@gnu.org; Tue, 22 Sep 2026 05:43:25 -0400
Received: by mail-lr2-x10.google.com with SMTP id
 38308e7fff4ca-3a2ff15fadfso15433521fa.0
 for <grub-devel@gnu.org>; Tue, 22 Sep 2026 02:43:23 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1790070202; cv=none;
 d=google.com; s=arc-20260327;
 b=EClZXxsi7t9S3MSiLxXdkcSDnP8uuDT3ofm+qZNgE0GNaeojko058h17kYKt2kaBt6
 6ZpOPkE32bBh1/5to1LV+Z8cx7fU51gzdSIPYSuZbiriVapvE14HqjDC2w6UrVQaPEnW
 WUikbyeBQs5PwnNg5x8Pc3tSyDuTCGxPyV5H+Oz2zfi3xCG2srckip0UYdzMK5T6mLxt
 6sgQNOnSLPBXFpmq7k4X690mwJIto+DlObwoGYPlNKUafv3bz2IkwVl8owa/oksJeVcW
 htzAIYnRQB5laZ2FCteR+U9we9Rk9DKeLlbWjn6QXYfNrLgTead6r1XPjDXezJU4FbLC
 ucPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/P3PN4FuKQCs2B3gXWSaA4ZRALjJ2yLLspWbAj/WjOY=;
 fh=dXb8IbwJZ84KrMp9q78qpPal19eqJPUE8LRa1cYSccw=;
 b=I5xK81DdAkj0FzKiqGGJ7WNoSRC07vSNoJmykQxoVUEBXJU/E9tjptnTq0OVFKxkDu
 VubcGRJUg0I1YTSNG08Ss62C7CbgofBo1ryolQAbRjfLhXRVJBDP97z8nFF7iahOU1P7
 6A+WYGnG4ZXkXv5aELFCFjNqwAELbGAcqIvu2zSbQRNDUWnD3oKNo3wRHVb/JtgorDvV
 X0NYN64hdymbY9HvaN+VfVzBS7AXoVmAxM6jK2UQ7YZOyUFU4t4JKHNThOC/BxLcd7Pa
 0SgEz9fYQpEgk1MC6kQWfLr6RmssHGWmXP+k1aDryeNQzoRfiLgGeJrVIzPs0QYD3Lau
 xuZA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1790070202; x=1790675002; darn=gnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/P3PN4FuKQCs2B3gXWSaA4ZRALjJ2yLLspWbAj/WjOY=;
 b=rGA+jm9Srfpyu10OIbx3UG2XQjCdNjiNFaqdx1XW2/tFzIaMXfQejRxWUnjs2MVl7+
 dKt6dMSLGCZL32N+NmgPCWrYN3E+fEnKnxkkyOfoBUUUvyeBBQsAvzlBND3IXinGzkYm
 rm19OczdjnjrRTb0ESfpZ0x2jZc/vAhw1GleKXpIOyYSu6P8R3hozqhBafh1F6KdAS45
 dfd7oqjL2/r6a58WjgA1hYwUsUZy3Xtw1iBGpP/R9T9bg7rUQxBb2FK0TOongEx4uxsJ
 mmCIMQJUZjlfPegYL7VF719rZPluAnooqcd9iPmjm5NPntHgF/+no+8kEyYoSpxdmA0y
 DAQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1790070202; x=1790675002;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/P3PN4FuKQCs2B3gXWSaA4ZRALjJ2yLLspWbAj/WjOY=;
 b=bvVm0jBhCUXHcL03mLdz8YW9rnxmnEunhjTNKiSR8D4I+csNthd/9f2wFPi6HGTPBZ
 SvkVENtuadRBRakIF0hbZyNHBaJgzHBI1R4vzevxQexBPFbRXlDAtNifD1mEcRmDFV+S
 UbfqTv95LgVSU1Uvl/+IkaE21fMSYrNPPfYeZBhhOn0y7NFuMR+PYFkffsO4Fios49wv
 EkYklOeutaYTI6djr0lg3PtS3ko/l7UcAbpntBDeCpTdy/ZWSMU+D8rt6bNK24bbZKhR
 BRVSmQ/tCGXsL6ykZ3RcByKqJlPhF/E3omggGRi6bVq25kmpG5QI3Af+xTcBm07SvQdF
 1PEg==
X-Gm-Message-State: AFuF++lPDPTWvfwU+uoN6aZjjfLKkhWCh/O0K0p0ywKlYXze0HKNPWOy
 3DzRqQ6edGKoGb8+M8gLJHXTfRVHtocSE+1TOhWf6wgQFcb/+0Ynik2oivSQLSkDXi3vATaxLC9
 NKRCdSgNILKq3xZqBpJlujhpPtP7wIsirUQ==
X-Gm-Gg: AYBFou0qTQiWLMk+9agfIJ7jskix49lC5BxMkoZaF4iUvqM6XZWMDbAQxOWNT/xLyrE
 YjVdbn8Gco9Pst8kdy8QDY8tBvWEkVeEgNH/i0kU8tw6DQ47YT7Hv6/2HPaG9acypK5faVb+EmG
 DNaUcQd5JcXohytiNEeku14etR0yII69dh1II18pjfHIBrWzQzPffzVHNIOkJ3YrE8N2siroSRn
 PRQ6Y1hMauLNbZQhxBbQlL0IVHny6DHBwl3lJEOGyzOlF3T/UzQj4/0CPIWrzp6XSU1YLV/+dg3
 s4jugwyybKPxGV0ebnqO4xm63moL659LNv6s+xhUJMU5/6HMIA5W7Mv76TE9ybSZWffuHNStsch
 ew3yOixmoRGLPWzM=
X-Received: by 2002:a05:651c:1474:b0:3a4:9881:8de0 with SMTP id
 38308e7fff4ca-3a624d01d43mr5139451fa.7.1790070201469; Tue, 22 Sep 2026
 02:43:21 -0700 (PDT)
MIME-Version: 1.0
From: Kavish Jain <kavishoffical20@gmail.com>
Date: Tue, 22 Sep 2026 15:13:08 +0530
X-Gm-Features: AcwNN1WRlHr2_iO9NzJ66qUPe-dxirp51RKn__psmqfZs-ZwqEHe4MEfyYwOKMM
Message-ID: <CAByapDUMTtX9ccZeQtr5tyEXXuo_o+Fy1pZZUCzo=f79rgEXvA@mail.gmail.com>
Subject: Delete GRUB 6.18. And give back GRUB 0.97!
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:38::10;
 envelope-from=kavishoffical20@gmail.com; helo=mail-lr2-x10.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Sep 2026 08:20:31 -0400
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
Content-Type: multipart/mixed; boundary="===============1042713496493139784=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1042713496493139784==
Content-Type: multipart/alternative; boundary="0000000000007b4ffe065c0f32fc"

--0000000000007b4ffe065c0f32fc
Content-Type: text/plain; charset="UTF-8"

Hello GRUB Maintainers,

I am from Chittorgarh, Kavish Jain. Developer of InfinityOS 11.0 and 12.0.

GRUB 2.12 / 6.18 is 412 lines, always gives grub rescue>.

We want simple like GRUB 0.97:

timeout 5
kernel /boot/vmlinuz
initrd /boot/initrd

That was 50 bytes and 0% rescue. Please bring back menu.lst simplicity,
or we are moving to SYSLINUX permanently.

- No insmod
- No search --fs-uuid
- No DO NOT EDIT THIS FILE

Thank You,
Kavish Jain, Official.

--0000000000007b4ffe065c0f32fc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello GRUB Maintainers,<div dir=3D"auto"><br></div><div d=
ir=3D"auto">I am from Chittorgarh, Kavish Jain. Developer of InfinityOS 11.=
0 and 12.0.</div><div dir=3D"auto"><br></div><div dir=3D"auto">GRUB 2.12 / =
6.18 is 412 lines, always gives grub rescue&gt;.</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">We want simple like GRUB 0.97:</div><div dir=3D"au=
to"><br></div><div dir=3D"auto">timeout 5</div><div dir=3D"auto">kernel /bo=
ot/vmlinuz</div><div dir=3D"auto">initrd /boot/initrd</div><div dir=3D"auto=
"><br></div><div dir=3D"auto">That was 50 bytes and 0% rescue. Please bring=
 back menu.lst simplicity,</div><div dir=3D"auto">or we are moving to SYSLI=
NUX permanently.</div><div dir=3D"auto"><br></div><div dir=3D"auto">- No in=
smod</div><div dir=3D"auto">- No search --fs-uuid</div><div dir=3D"auto">- =
No DO NOT EDIT THIS FILE</div><div dir=3D"auto"><br></div><div dir=3D"auto"=
>Thank You,</div><div dir=3D"auto">Kavish Jain, Official.</div></div>

--0000000000007b4ffe065c0f32fc--


--===============1042713496493139784==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1042713496493139784==--

