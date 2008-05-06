Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtW6S-0000Ru-1S
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 18:57:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtW6R-0000Ro-04
	for grub-devel@gnu.org; Tue, 06 May 2008 18:57:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtW6P-0000RN-ID
	for grub-devel@gnu.org; Tue, 06 May 2008 18:57:42 -0400
Received: from [199.232.76.173] (port=50708 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtW6P-0000RK-EI
	for grub-devel@gnu.org; Tue, 06 May 2008 18:57:41 -0400
Received: from dd1432.kasserver.com ([85.13.128.96])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <peterle@hottemptation.org>) id 1JtW6P-000664-8R
	for grub-devel@gnu.org; Tue, 06 May 2008 18:57:41 -0400
Received: from [192.168.1.225] (ppp-88-217-87-54.dynamic.mnet-online.de
	[88.217.87.54])
	by dd1432.kasserver.com (Postfix) with ESMTP id EB3D419FAE5
	for <grub-devel@gnu.org>; Wed,  7 May 2008 00:57:38 +0200 (CEST)
From: Peter Weber <peterle@hottemptation.org>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Wed, 07 May 2008 01:00:13 +0200
Message-Id: <1210114813.1721.3.camel@thinkpad.homenetwork>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: grub2 and efi-1.x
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
X-List-Received-Date: Tue, 06 May 2008 22:57:43 -0000

Hello,
I've installed Gentoo-Linux x86_64 with ELILO-3.8 on my MacBook, but
ELILO is not able to load my Linux because ELILO's 64bit-Support is only
designed for UEFI-Systems (EFI-2.x).
Apple uses only EFI-1.x on their hardware :-(

I want use x86_64 with EFI, so here is the big question: Does GRUB2
support EFI-1.x and x86_64?

Thanks for your answers






