Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrAQX-0003zI-4c
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 10:06:05 -0400
Received: from [140.186.70.92] (port=49868 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrAQP-0003lS-I6
	for grub-devel@gnu.org; Thu, 02 Sep 2010 10:05:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Christian.Franke@t-online.de>) id 1OrA4n-0002Jq-E2
	for grub-devel@gnu.org; Thu, 02 Sep 2010 09:43:38 -0400
Received: from mailout03.t-online.de ([194.25.134.81]:34983)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Christian.Franke@t-online.de>) id 1OrA4n-0002JP-9Q
	for grub-devel@gnu.org; Thu, 02 Sep 2010 09:43:37 -0400
Received: from fwd10.aul.t-online.de (fwd10.aul.t-online.de )
	by mailout03.t-online.de with smtp 
	id 1OrA4j-0000wc-F3; Thu, 02 Sep 2010 15:43:33 +0200
Received: from localhost
	(bLsK1TZQZhVaoNkh3CsjjfCp-nZfX-ctmsiL66c7bUmGc3YzJPQENO1OBCqxsw6wMb@[172.20.101.250])
	by fwd10.aul.t-online.de
	with esmtp id 1OrA4W-0AtdAG0; Thu, 2 Sep 2010 15:43:20 +0200
MIME-Version: 1.0
Received: from 194.45.13.131:46882 by cmpweb31.aul.t-online.de with HTTP/1.1
	(Kommunikationscenter V9-3-0-10 on API V3-6-7-5)
In-Reply-To: <COL109-W2217A1655065CCD602265DFF8C0@phx.gbl>
References: <COL109-W2217A1655065CCD602265DFF8C0@phx.gbl>
Date: Thu, 02 Sep 2010 15:43:20 +0200
To: "The development of GNU GRUB" <grub-devel@gnu.org>
X-UMS: email
X-Mailer: TOI Kommunikationscenter V9-3-0-10
From: "Christian Franke" <Christian.Franke@t-online.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Message-ID: <1OrA4W-0AtdAG0@fwd10.aul.t-online.de>
X-ID: bLsK1TZQZhVaoNkh3CsjjfCp-nZfX-ctmsiL66c7bUmGc3YzJPQENO1OBCqxsw6wMb@t-dialin.net
X-TOI-MSGID: 3892af09-76f8-4169-8534-a68d266e739d
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Wrong format of kernel.img if build on Cygwin (was: no subject)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Sep 2010 14:06:00 -0000

lode leroy wrote:
>      I tried compiling grub from bzr on cygwin.
> 
> grub-mkimage failed with the following error:
> 
> ~/grub/build/grub-core $ ../grub-mkimage -v -O i386-pc -d . -o
> core.img biosdisk part_msdos fat ntfs
> ../grub-mkimage: info: getting the size of ./biosdisk.mod.
> [...]
> ../grub-mkimage: info: getting the size of ./kernel.img.
> ../grub-mkimage: error: invalid ELF header.
> 

In the past (1.98), kernel.img was a raw binary. Now it is an ELF file
which requires extra conversion if build on Cygwin.

I will provide a patch to fix Cygwin build for 1.99.


> I found that the problem can be solved by replacing the following
> line in the Makefile
> 
> strip -v -R .rel.dyn -R .reginfo -R .note -R .comment  -o kernel.img
> kernel.exec.exe
> 
> by
> 
> strip -Felf32-i386 -v -R .rel.dyn -R .reginfo -R .note -R .comment 
> -o kernel.img kernel.exec.exe
>

Did the core.img actually work as expected then?


Thanks for the problem report.

-- 
Regards,
Christian Franke




