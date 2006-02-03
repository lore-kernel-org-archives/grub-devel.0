Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F56He-00038Y-G3
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2006 14:07:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F54yf-0006kP-Gn
	for grub-devel@gnu.org; Fri, 03 Feb 2006 12:44:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F514p-0001rG-Kd
	for grub-devel@gnu.org; Fri, 03 Feb 2006 08:35:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F4zyB-0003QT-6z
	for grub-devel@gnu.org; Fri, 03 Feb 2006 07:23:21 -0500
Received: from [193.144.10.37] (helo=relay3.udl.es)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1F4zx9-0000TO-5P
	for grub-devel@gnu.org; Fri, 03 Feb 2006 07:22:15 -0500
Received: from jupiter.udl.net (jupiter.udl.net [172.16.2.2])
	by relay3.udl.es (8.13.4/8.13.4) with ESMTP id k13CJgND019951
	for <grub-devel@gnu.org>; Fri, 3 Feb 2006 13:19:48 +0100
Received: from eps33-13 (eup33_13 [172.16.2.112])
	by jupiter.udl.net (8.11.7p1+Sun/8.11.6) with ESMTP id k13C6te04835
	for <grub-devel@gnu.org>; Fri, 3 Feb 2006 13:06:56 +0100 (MET)
Date: Fri, 03 Feb 2006 13:06:56 +0100
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
Message-ID: <jbm.20060203130656.5c42a492@eps33-13>
X-Mailer: JBMail 3.2
X-Virus-Scanned: ClamAV 0.88/1273/Fri Feb  3 10:07:04 2006 on relay3.udl.es
X-Virus-Status: Clean
Subject: booting grub, loading kernels and unloading kernels question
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
X-List-Received-Date: Fri, 03 Feb 2006 19:07:48 -0000

A question. It may be stupid but I have to ask it.

Can we boot grub
and boot linux
so that
linux don't write on grub reserved memory (let's say first 640k)
And then make an special halt command
that halts linux and boots again grub? (without rebooting)

I think this has a lof of possibilities for using OSes as a grub module
in live cds but I do not know if it is feasible.

Currently I want an easy way of showing an image with a lot of colours in 
grub without having to code vesa and all of that. (Talking about grub 
legacy, as always ;) ) 

If this works... I will need to know how to patch the kernel and how to 
strip gnu/linux distro to have only the display command or equivalent to 
show images in framebuffer or equivalent.



adrian15



