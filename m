Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X0el0-0000HR-KQ
	for mharc-grub-devel@gnu.org; Fri, 27 Jun 2014 18:36:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49332)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <weweng@gmail.com>) id 1X0eky-0000Gb-Sp
	for grub-devel@gnu.org; Fri, 27 Jun 2014 18:36:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <weweng@gmail.com>) id 1X0eky-0001y9-53
	for grub-devel@gnu.org; Fri, 27 Jun 2014 18:36:32 -0400
Received: from mail-yh0-x232.google.com ([2607:f8b0:4002:c01::232]:64562)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <weweng@gmail.com>) id 1X0eky-0001y3-12
	for grub-devel@gnu.org; Fri, 27 Jun 2014 18:36:32 -0400
Received: by mail-yh0-f50.google.com with SMTP id t59so3501841yho.37
	for <grub-devel@gnu.org>; Fri, 27 Jun 2014 15:36:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=gGMceaMx+ArEpT4sJVFRwPjKKgCWtYJ4eAWzP/3z6pI=;
	b=D5jNmvR/EX5vw2MkxoQ88ZZ36SvaNpu8+WMImIy9KE2Ky1IKRgHJ/JdqrZ+4MZRJvB
	f0mgkguEuAzbBe8bSL3Ds4DcJy7YsqCeH8+t+HFVZrfml82Y+Dcizst3wXk+gBaBUQ6A
	nm5I32+7sdU2dNyZyJQE5JVZMtV4eooy0ct53HKHuPm4reyOmyIv32L8FVMXYVABD1LS
	XaJqysJ4QvDSgSSgA+rfZ2GaJv8HQWf4mIaXMwHcsVG9yYGDZU8E589Tq3rnr2HqO01d
	boVvxa7fuSOUcduxMIZ83lqejWpYa+tCOgiaPMZkSc05tzJMAMvpAHwCNvJk2CaOG5aU
	IK7Q==
MIME-Version: 1.0
X-Received: by 10.236.46.5 with SMTP id q5mr36337740yhb.21.1403908591055; Fri,
	27 Jun 2014 15:36:31 -0700 (PDT)
Received: by 10.170.99.2 with HTTP; Fri, 27 Jun 2014 15:36:31 -0700 (PDT)
Date: Fri, 27 Jun 2014 15:36:31 -0700
Message-ID: <CAL6_ogBF8tmbGzchH_vKw-Tpt2mO0jnKqu3NfgTz_dpBzJZ-9A@mail.gmail.com>
Subject: GRUB 2 design document
From: Wenwei Weng <weweng@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b5d8391ddfd0804fcd8f043
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c01::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Jun 2014 22:36:33 -0000

--047d7b5d8391ddfd0804fcd8f043
Content-Type: text/plain; charset=UTF-8

hello, I'm new to GRUB 2. Since this is re-design totally from scratch, I
wonder where can I find design/architecture document for me to understand
the whole context. Thanks. Wenwei

--047d7b5d8391ddfd0804fcd8f043
Content-Type: text/html; charset=UTF-8

<div dir="ltr">hello, I&#39;m new to GRUB 2. Since this is re-design totally from scratch, I wonder where can I find design/architecture document for me to understand the whole context. Thanks. Wenwei</div>

--047d7b5d8391ddfd0804fcd8f043--

