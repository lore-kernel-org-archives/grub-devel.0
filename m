Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37643C48BF6
	for <grub-devel@archiver.kernel.org>; Mon, 26 Feb 2024 10:51:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1reYZJ-0002sf-0L; Mon, 26 Feb 2024 05:50:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1reYZ7-0002hv-6Z
 for grub-devel@gnu.org; Mon, 26 Feb 2024 05:50:34 -0500
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1reYYy-0003xt-Jp
 for grub-devel@gnu.org; Mon, 26 Feb 2024 05:50:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.de; s=s31663417;
 t=1708944613; x=1709549413; i=ml.lawnick@gmx.de;
 bh=sBRm/Ck9vswIXt5BfTAtKk8655ZesxfDnUlrwfsKftE=;
 h=X-UI-Sender-Class:Date:From:Subject:To;
 b=PKOA/GitDl81hzl5t+X3THMBaDwRpHZxvQmdeNWcGgzZm8EVXCXqVg5qILbvzNjM
 7qW8nWZ2mUPBAniScNW/6JPUp3tCBkwnTwoKzrEklc51xw/mah/JGUpmsBMcZoQ+x
 krfIO4uXxcm1fqgzvI2bb3jFjlemcHD9v3w2YHxI+KHhrZV+ORPkBlu56sXC/rdSO
 r/gwauWa+VP3r70zZvGi21ga6pTb3MuIyCXHqCb+IUFawLNwTVEzJWDgGlqn1qnZ0
 aV29H71vw1MuSNM8lx3Js15uOyQkLVEzwJnKh1TVSzOJ9+BhsflzqUDTCvBJDgyR7
 Vru1vzG5ud3Etwa6rQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from [172.30.9.7] ([131.228.32.167]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MHG8m-1riwGz2oYy-00DJHx for
 <grub-devel@gnu.org>; Mon, 26 Feb 2024 11:50:13 +0100
Message-ID: <3de0a942-cf6d-45d6-b60e-031a09b15bb4@gmx.de>
Date: Mon, 26 Feb 2024 11:50:12 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Need help: alternative module inclusion - duplicate symbols
To: grub-devel@gnu.org
Content-Language: en-GB
X-Provags-ID: V03:K1:5MUpHqS6AsR2KnYtMtqIx0bPJEtwPxg7bSwZqFtYk35A2n43tN5
 rnAujZqejo8Zjy5a1i3Db7qXQurjP/qpRlcML17x/IJXp+W7Lf9Fh7CotDrn7CDNbMe8fe3
 I+XgIV5rTGNgDJZJKk0y44HYgMk8Ejv6pHyCr5ILQZHy+uRnvTPWOx2Q51u5JL8ERFGve4h
 fpwulA0FsBDS1LYNUaZ+w==
UI-OutboundReport: notjunk:1;M01:P0:fCk/NJQhbUk=;n5UPI+t8bJYzAVwIjo+TUZj8hGA
 HvGC0JV0oXyuhv0+YAFArMNhQW84P1lUSDChIsnUhXgH+oLwqlHFx+HEJRe2ilfFhuRZep8z2
 t9GBsy1Ssve9nb3SACwJ2TE+3sNnFTA7H5Hxmz4fnT9X8Cdh0SF5S7G6QWBc3EWZeA8A9DnMO
 dAtgr3P7FCvTmY5rNfB9Zg0W9oVsudEzbYsCIlZNGIF0v3B35DzID6hv40vS4sVmvZl5fl9sq
 EZa8M98AjPUuXYTE8MQyEmSUifPABlJetcA3YZ4+CRHnFZSZWSDTrUVs6p0JCXvG4IT/J7ICb
 HyXDMqGt/031ff+8anq9WHMEBXgq/FCvLXVhvC8H/nxEw34GTDCNmXzoQqMe9pBQUOeEtlEG5
 5/ynIqdGQIPjOSJbgRL6O1BCahxnlyHMKzaE0gxoKjn3LaEyMX39AuXhuZFdNlzf15wzAKZXy
 O9+L6D8d8O7dLO7RZs5zow0LpxVpIgbOtv58fqn4V8Aoxqa/7xdD6NZTVvemtT4b5PNPaNSF+
 LZuoI9Jr3vK0++R1YfaRvAqXb63MFxwSO5MXOlSZbl70teE9LNS7gs8AXJ4cMLlTvLvm4QIWt
 VGMf03LM5Lg6OCtcuL/1yAeDsVqDglrUmfZonoHuXgbrRZkilMgmunO1J58Lv8/PdWULJiGj1
 moJSYAmxsl9vk9il4qBC0e3NsyIrj9XVMrN39m4uoP4/KgLVbnQQjzY/4yDmZYgZlDKro7I/p
 GY1FENLNYclwrSLs3/GxVNbubC48I+RDj7G+L5kn/dmJMb7+KyENlKj31VKuGGeNlwzKBJJPU
 ZXfKkPmxVnaOCBlHYrooW0RkxUawmwPMrIbe5m1vB6FDg=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Michael Lawnick via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Lawnick <ml.lawnick@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgZ3JvdXAsCgpob3BlIHlvdSBjYW4gaGVscCBtZToKSSBoYXZlIG1vZHVsZXMgcGNpX2ZwZ2Eu
YyBhbmQgcGNpX2ZwZ2FfZW11bC5jIHdpdGggc2FtZSBmdW5jdGlvbnMgaW4KdGhlbSBidXQgZGlm
ZmVyZW50IGltcGxlbWVudGF0aW9uLCBvbmUgZm9yIHRoZSByZWFsIGRldmljZSwgdGhlIG90aGVy
Cm9uZSBpcyBqdXN0IGVtdWxhdGluZy4KCldoYXQgSSBub3cgd2FudCBpcyBiZWluZyBhYmxlIHRv
IGluY2x1ZGUgb25lIG9mIGJvdGggdmVyc2lvbnMgdGhyb3VnaApidWlsZCBjb21tYW5kLiBJIHN0
YXJ0ZWQgd2l0aCB0aGlzOgoKTWFrZWZpbGUuY29yZS5kZWY6Ci4uLgptb2R1bGUgPSB7CiAgbmFt
ZSA9IHBjaV9mcGdhOwogIGNvbW1vbiA9IHN0YXJ0bGliL2JvYXJkL3BjaV9mcGdhLmM7CiAgZW5h
YmxlID0gZWZpOwp9OwoKbW9kdWxlID0gewogIG5hbWUgPSBwY2lfZnBnYV9lbXVsOwogIGNvbW1v
biA9IHN0YXJ0bGliL2JvYXJkL3BjaV9mcGdhX2VtdWwuYzsKICBlbmFibGUgPSBlZmk7Cn07Ci4u
LgoKYnV0IHRoZW4gSSBnZXQgZHVwbGljYXRlIHN5bWJvbHMgZXJyb3IgZXZlbiB3aXRob3V0IGdp
dmluZyBwY2lfZnBnYSBvcgpwY2lfZnBnYV9lbXVsIG9uIHRoZSBidWlsZC4KCkZvciB1c2luZyBk
aWZmZXJlbnQgcGFja2FnZXMgdGhhbiAnY29tbW9uJyBsaWtlIHRoaXMKbW9kdWxlID0gewogIG5h
bWUgPSBwY2lfZnBnYTsKICBwY2lfZnBnYSA9IHN0YXJ0bGliL2JvYXJkL3BjaV9mcGdhLmM7CiAg
ZW5hYmxlID0gZWZpOwp9OwpJIGNvdWxkIG5vdCBmaW5kIG1lYW5zIHRvIGdldCBwY2lfZnBnYSBp
bmNsdWRlZC4KClNhbWUgcHJvYmxlbSBpZiB0cnlpbmcgdG8gYXBwcm9hY2ggaXQgdmlhIGRpZmZl
cmVudCBlbmFibGUgZmxhZzogSG93IHRvIGRvPwoKQ2FuIGFueWJvZHkgaGVscD8gSW4gZG9jcyBJ
IGNvdWxkbid0IGZpbmQgdXNhYmxlIGhpbnRzLgoKLS0KS1IKTWljaGFlbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
