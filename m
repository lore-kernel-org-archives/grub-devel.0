Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F056EC27C4F
	for <grub-devel@archiver.kernel.org>; Thu, 13 Jun 2024 16:24:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHnFI-0003pV-PT; Thu, 13 Jun 2024 12:24:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maud-lin@gmx.de>) id 1sHmNu-00041b-B8
 for grub-devel@gnu.org; Thu, 13 Jun 2024 11:29:06 -0400
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maud-lin@gmx.de>) id 1sHmNs-0000bJ-3D
 for grub-devel@gnu.org; Thu, 13 Jun 2024 11:29:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1718292540; x=1718897340; i=maud-lin@gmx.de;
 bh=ietROyT/AdlAttcmcRG2cxiYYcN4CO16WOeekvUteFQ=;
 h=X-UI-Sender-Class:Content-Type:Message-ID:Date:MIME-Version:From:
 To:Subject:cc:content-transfer-encoding:content-type:date:from:
 message-id:mime-version:reply-to:subject:to;
 b=Ym/cl7gFX0gjEyjdkrm/EWT7x6OLi6CYVE1Yh5HaCzQNJxwbEJkETaYlhydGJF2D
 /MJ63KIvSrfW8OBxzy/VJYUNZ91Z3OwIdZpVtKs+rqFo06S1L5k1zMvfs9VHktM+X
 ahR9Ao0qDZgtjOEtAGY4kCYXlpJtD6hMEYqfkr3apqvVImQ2YvP9oxfT43cZ/hQbP
 LoGNL7fz9ia6lp4dx9doV6T1LEMo9LQNrUfeEp+uABCpkkImuGEBYW6xOkxiHY3jt
 Ms9OEbFKcSxxmzNrn0tLusB8XBqx/yEhoFjEzn2LGItig74+rSzf7vf87Izl9zmVK
 XaiHcURffnKNyTyIHg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [192.168.2.167] ([91.3.93.179]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N0XD2-1sf4WW1dPo-012Q7T for
 <grub-devel@gnu.org>; Thu, 13 Jun 2024 17:29:00 +0200
Content-Type: multipart/mixed; boundary="------------fgpgw0gpl7wfH8qZT0n1jEsx"
Message-ID: <ff5e13a0-b130-4931-accd-b546a0040e8b@gmx.de>
Date: Thu, 13 Jun 2024 17:28:08 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
Subject: [PATCH] Allow background to be set when theme is set
X-Provags-ID: V03:K1:Wki/YMK3hGWSvEmf2njJqBRo/Nog2t3p4pUM119XY4UiWsBibTQ
 RWIZ7veELK89o+sdjIbHWPe8z0rnK94k/HNbybKq/5ifN9pzTEVYZe/Oag2ttIeMyAzkJHe
 9zqScAf336kl0qK8gBzNomW8KZEJi+9TXQFc5H2R1KUcWFHcLGeGe5aSVwwDn6W7mSqBKc/
 6GNZxBUbO3LH3R9qgt82g==
UI-OutboundReport: notjunk:1;M01:P0:34n+bIaLues=;iFkHeNZnSW365NBBq9i2Pfcs159
 MHz7KhwHZCReaXtlNZ1w/CU+eZWqsAaaAkzZTFvWAVytuVCIKgxKFaPY3G/fAHYMkMx8C+7/j
 e5GWm/x0EJVa8RfctDDe9c8A/Una0+RXCj/RYJ1Ov9/C7UqQh2Mnr9YXe80Sv9N/UgtjUx8yg
 H+C6RPz0sOhf2sjBox+c0mGN6wT0xISnaDGQB9xlXWDV6+EFWlh9ZIUUzTvWKO0Fc9iJo60Cd
 nPWtMHIiB8+P2rrkGnJ2eBFBGBPxomz4tC20eluodRPJh64ETdVyFuVAwvdZYQcAJYK+PHRku
 Qx/ZdKsTFh3okeuFENBFwbwCjBymOdkXDlVTaI/RJleaBy+ZFt81mRsusAs8WpPwv1qBMoRuE
 /7I5Zr6FNfc8rNwPfxKg0/VEYPPEzpxYl7B2Dnqe88Nwg4/TfdkDupvB3KEavCHkIBbLm4HZf
 2B2MXXmKPIe4MlxREeZpRWuShLOb8dPeNxRTJYUI2Q/amGy3nS7Y9flHGTURxnL5DuCHyVn3K
 kwocOYt4DfOF52Nuhut6twwyDa7ZTGaJeeFJaI3ckWewvJIhpnLV0KUfdd0hvKXfb3pL3WfF4
 JYy51r8tQ9rRvNYmkPMb1x+GyiRP1aB7BF86A8D6hN9NYq0KNAtslplOu18l7GvUVNC5eCnMi
 fclbNY074agsLl+4IZklKfMwb8MQP1ReCGcn+riFVA9I7DgoWrxeKqEL0qC3IzDEmImyAE3/H
 VjjURNn4ygTUDjmxEd+jpSUuflXUtRYG7MROsUEGYcnSJ51n6V7Y4ZhcrlnYbQSZ75o7QvoIt
 +wlm1p3hFexrnSp2eNe/qBAVx8c2OOkeD1XmSv2HVa9WE=
Received-SPF: pass client-ip=212.227.17.20; envelope-from=maud-lin@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 13 Jun 2024 12:24:15 -0400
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
From: Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lin <maud-lin@gmx.de>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--------------fgpgw0gpl7wfH8qZT0n1jEsx
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <p>Hello, first time contributor here.<br>
      I'm not experienced with mailing lists and mailing patches so just
      let me know if I do anything wrong :)</p>
    <p>This patch simply allows that if GRUB_BACKGROUND and GRUB_THEME
      is set at the same time, both pieces of code gets generated into
      grub.cfg by grub-mkconfig.</p>
    <p>If a theme is loaded, the background image will be visible inside
      the console.</p>
    <p>Lxtharia</p>
    <p><br>
    </p>
    <p><br>
    </p>
  </body>
</html>
--------------fgpgw0gpl7wfH8qZT0n1jEsx
Content-Type: text/x-patch; charset=UTF-8; name="00_header.in.patch"
Content-Disposition: attachment; filename="00_header.in.patch"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiBiL3V0aWwvZ3J1Yi5kLzAw
X2hlYWRlci5pbgppbmRleCA0ZThmMjU3MDIuLmY4NmI2OWJhZCAxMDA2NDQKLS0tIGEvdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpA
QCAtMjYzLDkgKzI2Myw3IEBAIEVPRgogc2V0IHRoZW1lPShcJHJvb3QpYG1ha2Vfc3lzdGVt
X3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgJEdSVUJfVEhFTUVgCiBleHBvcnQgdGhlbWUK
IEVPRgotICAgIGZpCi0KLSAgICBpZiBbICJ4JEdSVUJfQkFDS0dST1VORCIgIT0geCBdICYm
IFsgLWYgIiRHUlVCX0JBQ0tHUk9VTkQiIF0gXAorICAgIGVsaWYgWyAieCRHUlVCX0JBQ0tH
Uk9VTkQiICE9IHggXSAmJiBbIC1mICIkR1JVQl9CQUNLR1JPVU5EIiBdIFwKIAkgICAgJiYg
aXNfcGF0aF9yZWFkYWJsZV9ieV9ncnViICIkR1JVQl9CQUNLR1JPVU5EIjsgdGhlbgogCWdl
dHRleHRfcHJpbnRmICJGb3VuZCBiYWNrZ3JvdW5kOiAlc1xuIiAiJEdSVUJfQkFDS0dST1VO
RCIgPiYyCiAJY2FzZSAiJEdSVUJfQkFDS0dST1VORCIgaW4gCg==

--------------fgpgw0gpl7wfH8qZT0n1jEsx
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--------------fgpgw0gpl7wfH8qZT0n1jEsx--

