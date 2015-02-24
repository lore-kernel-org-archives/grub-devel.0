Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQBxS-0007IQ-Hv
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 04:39:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56078)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQBxQ-0007IH-Gr
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:39:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQBxO-0004RL-9Q
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:39:12 -0500
Received: from mail-wg0-x22b.google.com ([2a00:1450:400c:c00::22b]:45678)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQBxO-0004R0-2g
	for grub-devel@gnu.org; Tue, 24 Feb 2015 04:39:10 -0500
Received: by wgha1 with SMTP id a1so4033138wgh.12
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 01:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=KqFKeqKPfNRk9DqoPbBDeCFEwM0yD2LI53rrEmAp6B8=;
	b=D9gPlS4dBLQlTPdPMVjPeMqPcpYP+MZPjqX5OpTfbn2Gxba+tBYU3rru9AGvCni69t
	m1faWLw3MpgQ63hlh4kQ2MRYGQw7+vPTESscTYQbhYnTlETzpZsF8wG5dV8EDAtzhfOp
	Ulq6tC/YPcYiD9lbn3QQgZ1XaIc6u0cOaICZ/71mRX5UVcpEkhXDYde5V4FFvZZvbUL/
	E9KBkCxc9mFz5dmj57GstdaWmBrgXlj9K57j2Wu9svE10XkN8Sn7PPTo0vn0H+PXrENn
	6/ZNZTNVEOFj4U5PJlSQY5Y7iFoFTN8cSV64lJ131RpB1xdyqMHlleyWWTlvCZnixp/d
	hK2g==
MIME-Version: 1.0
X-Received: by 10.194.6.70 with SMTP id y6mr30140214wjy.97.1424770748798; Tue,
	24 Feb 2015 01:39:08 -0800 (PST)
Received: by 10.194.157.232 with HTTP; Tue, 24 Feb 2015 01:39:08 -0800 (PST)
Date: Tue, 24 Feb 2015 10:39:08 +0100
Message-ID: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
Subject: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22b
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
X-List-Received-Date: Tue, 24 Feb 2015 09:39:13 -0000

Any ideas what could slow down the image scaling algorithm?
The only reasons I could think of would either be slow memory or some
compiler problems. Since my Ram is mapped cachable I don't think the
RAM is too slow.

I even forces using the Nearest neighbor algorithm already. It speeds
things up a lot but it's not as fast as you'd expect.

Some technical info:
ARMv7
Linaro GCC 4.9
MMU setup is done by the previous bootloader(I disabled GRUB's (uboot)
MMU setup - it prooved to be faster)

