Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B1E0D6CFA6
	for <grub-devel@archiver.kernel.org>; Thu, 22 Jan 2026 22:06:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vj2p1-0003bn-Qx; Thu, 22 Jan 2026 17:06:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nine-ball@tutanota.com>)
 id 1vj2p0-0003YS-8R
 for grub-devel@gnu.org; Thu, 22 Jan 2026 17:06:34 -0500
Received: from mail.w13.tutanota.de ([185.205.69.213])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nine-ball@tutanota.com>)
 id 1vj2oy-0002cE-6Y
 for grub-devel@gnu.org; Thu, 22 Jan 2026 17:06:33 -0500
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
 by mail.w13.tutanota.de (Postfix) with ESMTP id 7C40C101D9EE3
 for <grub-devel@gnu.org>; Thu, 22 Jan 2026 23:05:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1769119557; 
 s=s1; d=tutanota.com;
 h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Cc:Date:Date:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:Sender;
 bh=W4RPaBPNklrXvyGCmL214Y5Ebrdfek69coX6nzy+Qqg=;
 b=UK+QKYmfGptk4Rzcs9SBp6fLIYhP2NHG8vQ6cXveruq7TesgV7mlJnzOpBfsrVcS
 tSxIJ54fxk5fVfTVYmeD+C96uZk7RlIT5imypyLes6Q4UTe3jAlkDlk+mCD2Xow/cf8
 nBGqp98OZWiIpYdOY2hve3TrQ7AEmSWcqIVU+v6hGAJpa69uie8NY4otZc+fNxrXe13
 txAdPw3b9iceurSrVYLVUQdgMq9EbjciNO2LDZqoEwaghVlpJComNq3xTBlLrN1u5jM
 wQoLq0kf6Y4E/9BMuM8LOjIkuK7eAwiWDGRNT2TYnAu/654XsudikGUxl/BxQoXvgkP
 e4RvnuJDdQ==
Date: Thu, 22 Jan 2026 23:05:57 +0100 (CET)
To: Grub Devel <grub-devel@gnu.org>
Message-ID: <OjbjXN8--J-9@tutanota.com>
Subject: USB enumeration
MIME-Version: 1.0
Feedback-ID: 0180c8f1f5c20711d53c9f563b419bc57011def044e468d65393574d7ffe0687c92a631e2617a7222710930cad5e8bf7d57b3ed1f1ce0f8569779042ae380c9df4:TurnOnPrivacy!:tutamail
Received-SPF: pass client-ip=185.205.69.213;
 envelope-from=nine-ball@tutanota.com; helo=mail.w13.tutanota.de
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Hustler One via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: nine-ball@tutanota.com
Content-Type: multipart/mixed; boundary="===============4118922949311730021=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4118922949311730021==
Content-Type: multipart/alternative; 
	boundary="----=_Part_41034_1582419552.1769119557503"

------=_Part_41034_1582419552.1769119557503
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I know that this issue might've been reported, but it's relevant as of GRUB 2.14.

GRUB does not, under any circumstance, release handles of USB devices once they're unplugged.
I am using the Coreboot payload and if i plug and unplug the usb i will create an N amount of (usbX) handles.
On Linux, this wreaks havoc, having errors such as: `usb3-portX cannot enable. usb cable bad?`. This **can** lead to a panic if you use a LiveCD for instance.
I also want to comment on the fact that on devices like the T480 USB does not work outright. It works on the X230T. I know that manpower is spread thin around GRUB but you still have a throne as a Coreboot payload.
Cheers.

------=_Part_41034_1582419552.1769119557503
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
I know that this issue might've been reported, but it's relevant as of GRUB 2.14.<br><br>GRUB does not, under any circumstance, release handles of USB devices once they're unplugged.<br>I am using the Coreboot payload and if i plug and unplug the usb i will create an N amount of (usbX) handles.<br>On Linux, this wreaks havoc, having errors such as: `usb3-portX cannot enable. usb cable bad?`. This **can** lead to a panic if you use a LiveCD for instance.<br>I also want to comment on the fact that on devices like the T480 USB does not work outright. It works on the X230T. I know that manpower is spread thin around GRUB but you still have a throne as a Coreboot payload.<br>Cheers.<div dir="auto"><br></div>  </body>
</html>

------=_Part_41034_1582419552.1769119557503--


--===============4118922949311730021==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4118922949311730021==--

