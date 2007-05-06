Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hkc18-0007d9-5J
	for mharc-grub-devel@gnu.org; Sun, 06 May 2007 04:22:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hkc16-0007VI-7c
	for grub-devel@gnu.org; Sun, 06 May 2007 04:22:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hkc14-0007Px-NQ
	for grub-devel@gnu.org; Sun, 06 May 2007 04:22:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hkc14-0007Pp-KP
	for grub-devel@gnu.org; Sun, 06 May 2007 04:22:50 -0400
Received: from nz-out-0506.google.com ([64.233.162.232])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <benwilber@gmail.com>) id 1HkbuE-00033m-6e
	for grub-devel@gnu.org; Sun, 06 May 2007 04:15:46 -0400
Received: by nz-out-0506.google.com with SMTP id 12so1284669nzp
	for <grub-devel@gnu.org>; Sun, 06 May 2007 01:15:45 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:user-agent:mime-version:to:subject:x-enigmail-version:content-type:content-transfer-encoding;
	b=QWTa/UJElRh8X0ktDBAZczqvr3E6pRXYIgpyEWwpOd9ukMXswBOrpADFACjh6IlScuqOUPG+SV1ap3iJXmNt9ydW42obhCzXcC4eQOsk7QhieGWlxlsJ8HYwydJDakGY8FM6HDclBdgo1qk6y76RK+J6p1JGUSyxfxRb5HyOZmM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:user-agent:mime-version:to:subject:x-enigmail-version:content-type:content-transfer-encoding;
	b=V28UDA1MFQtCuQsUSRfSkBfoqi2JDYt1800gb3WBLeYHsqGgZM+DyK8XWFsrjiGWYGLhGoFIG0ThfGkKt1Fx5+jkoMVMxhf7VeTqyQUshQLg6rjMu+318krleFoSWPUs17LU7dL3JWIPra6Q6AWr4pIBv7niT/ijf77Mz2BkQpM=
Received: by 10.114.73.1 with SMTP id v1mr1630005waa.1178439344783;
	Sun, 06 May 2007 01:15:44 -0700 (PDT)
Received: from ?10.0.0.102? ( [71.197.165.27])
	by mx.google.com with ESMTP id q20sm7671947pog.2007.05.06.01.15.42;
	Sun, 06 May 2007 01:15:43 -0700 (PDT)
Message-ID: <463D8EAE.6030307@gmail.com>
Date: Sun, 06 May 2007 01:15:42 -0700
From: Ben Wilber <benwilber@gmail.com>
User-Agent: Thunderbird 1.5.0.10 (X11/20070403)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.94.2.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: GRUB2 to boot MacBook in pure EFI/GPT mode.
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
X-List-Received-Date: Sun, 06 May 2007 08:22:52 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hello,

	I am interested in using GRUB2 to boot my Ubuntu installed on a
first-generation Apple MacBook with Intel Core Duo.  I have been
successful with a tri-boot setup using LILO and rEFIt and a single boot
with just GRUB.  It is my understanding that rEFIt merely sycronizes the
GPT with the protected MBR block on the GPT disc(?).  I would like to do
away with having to use any BIOS emulation/MBR voodoo altogether.

First, is it possible?  I have a 32bit kernel installed
(2.6.20-15-generic).  I tried ELILO but when I apt-get installed elilo
it also pulled down efibootmgr.  However, when I try to run efibootmgr I
get a error about the module efivars not being loaded.  In fact, efivars
does not exist in my kernel.  So, is that my first problem? simply that
my kernel is not EFI-aware?  Ive been reading over some of the Debian
discussions and it seems that EFI support was in the standard ia32
kernels since last year.

Any help to get going in the right direction would be great.

Thanks!

Ben
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iD8DBQFGPY6qPD9skDksVDYRAodfAJ9SLdCZnXlw8jzDnvNj1S0U+rHcOwCfVd4C
dtbntcg0DIEOx8XhCk5FI60=
=MkNG
-----END PGP SIGNATURE-----


