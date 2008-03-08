Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JXxhl-0000T2-7v
	for mharc-grub-devel@gnu.org; Sat, 08 Mar 2008 06:59:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JXxhj-0000Qx-J2
	for grub-devel@gnu.org; Sat, 08 Mar 2008 06:59:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JXxhh-0000OU-Op
	for grub-devel@gnu.org; Sat, 08 Mar 2008 06:59:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JXxhh-0000OM-HC
	for grub-devel@gnu.org; Sat, 08 Mar 2008 06:59:05 -0500
Received: from va27-cr1.mx.dnspark.net ([216.22.50.27])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <al@chilibi.org>) id 1JXxhh-0008Uq-50
	for grub-devel@gnu.org; Sat, 08 Mar 2008 06:59:05 -0500
Received: by va27-cr1.mx.dnspark.net (Postfix, from userid 45)
	id 41E31F7408; Sat,  8 Mar 2008 05:59:02 -0600 (CST)
Received: from msi.lan.chilibi.org (84-74-219-33.dclient.hispeed.ch
	[84.74.219.33]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by va27-cr1.mx.dnspark.net (Postfix) with ESMTP id DADCBF7381
	for <grub-devel@gnu.org>; Sat,  8 Mar 2008 05:59:01 -0600 (CST)
Received: from localhost ([127.0.0.1] ident=6hDOOhXA)
	by msi.lan.chilibi.org with esmtp (Exim 4.69)
	(envelope-from <al@chilibi.org>) id 1JXxhc-0001AN-4I
	for grub-devel@gnu.org; Sat, 08 Mar 2008 12:59:00 +0100
From: Alain Greppin <al@chilibi.org>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Sat, 08 Mar 2008 12:58:58 +0100
Message-Id: <1204977538.598.43.camel@msi.lan.chilibi.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
Content-Transfer-Encoding: 7bit
X-Sanitizer: DNS Park mail filtering.  For more information see
X-Sanitizer: http://www.dnspark.com/services/mailProtection.php
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: RDB partition tables in AROS
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 08 Mar 2008 11:59:07 -0000

Hello,

I'm participating in the AROS project which is an Amiga like system but
on PC (some other machines also).

To allow AROS be installed beside Linux and others, we needed to embed
the RDB tables into the PC MBR, and this is the only way for AROS to
boot from a PC BIOS.

I've made some changes to GRUB2 to allow this. Can I have access to your
source code repository ?

Thanks,
Alain Greppin



