Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MMuN9-0005I5-5p
	for mharc-grub-devel@gnu.org; Fri, 03 Jul 2009 21:48:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MMuN7-0005Ho-SA
	for grub-devel@gnu.org; Fri, 03 Jul 2009 21:48:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MMuN3-0005HY-88
	for grub-devel@gnu.org; Fri, 03 Jul 2009 21:48:57 -0400
Received: from [199.232.76.173] (port=46722 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MMuN3-0005HV-2c
	for grub-devel@gnu.org; Fri, 03 Jul 2009 21:48:53 -0400
Received: from mail-px0-f200.google.com ([209.85.216.200]:58856)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MMuN2-0005aQ-Jx
	for grub-devel@gnu.org; Fri, 03 Jul 2009 21:48:52 -0400
Received: by pxi38 with SMTP id 38so1583850pxi.14
	for <grub-devel@gnu.org>; Fri, 03 Jul 2009 18:48:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=Ez8eHQeDCaBWmMbdWQUmdHSpAMfVeFpWnNi1QqzrYaA=;
	b=Za+Y6KIx3dzU69zsV4vct6z2iBFM7Z0eCMpZLxD7fJhMitJCgGtaBkJyT/vuNqe4xC
	eq3fwOt8x9bhD6DPn36y7UkMinEy9C6Im6ylB5uVPzb4QohZcxr+n6+BbomWU6d/eSc8
	VUaC04lTu56OShdhq52Gou1ppuMX1+cyGf3Og=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=C5FyvGllgdUSUu4qoY+wZvNA60E24U06j8njoE4rAkgnQcqAaa8slWWPkJPGVUdRT9
	IEJCyVyvlDKVuj7YGwDQ+U9iowtIvdaI0uZQLc8xFfYMDldTfXcmDP5xkr6qS9WHOdMK
	/TlUr+PUSYnQ3LsYxzYu8UIAOSOY91IaIhg68=
MIME-Version: 1.0
Received: by 10.114.149.2 with SMTP id w2mr2996475wad.182.1246672130213; Fri, 
	03 Jul 2009 18:48:50 -0700 (PDT)
Date: Sat, 4 Jul 2009 09:48:50 +0800
Message-ID: <ca0f59980907031848w249e1f4o3c790c13648c3216@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: idea: library support for grub2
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
X-List-Received-Date: Sat, 04 Jul 2009 01:48:58 -0000

Hi,

Library is an archive file that contains unlinked object files. We can
use library function both statically or dynamically. In the former
case, we link the objects together to form an executable image, in the
later case, we load the object at runtime and resolve symbols, much
like the modules.

With library, the size of kernel can be reduced dramatically. Now, the
kernel only contains platform specific function. To build a kernel
image, we link the kernel and other required module, then link any
unresolved function from the library, this way, only the function that
are actually used is in the kernel.

As native library format of the building os could vary, we should use
a format that's specific to grub, perhaps something similar to cpio.

-- 
Bean


