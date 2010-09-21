Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy33X-0001bV-NQ
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 09:38:47 -0400
Received: from [140.186.70.92] (port=54787 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy33U-0001Zh-Q5
	for grub-devel@gnu.org; Tue, 21 Sep 2010 09:38:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy33O-0002R9-JG
	for grub-devel@gnu.org; Tue, 21 Sep 2010 09:38:44 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:33909)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy33O-0002Qi-Eg
	for grub-devel@gnu.org; Tue, 21 Sep 2010 09:38:38 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oy33N-0000aG-4p
	for grub-devel@gnu.org; Tue, 21 Sep 2010 13:38:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oy33M-00055r-00; Tue, 21 Sep 2010 14:38:36 +0100
Date: Tue, 21 Sep 2010 14:38:36 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100921133835.GN21862@riva.ucam.org>
References: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
	<4C98854C.6030002@zetam.org>
	<AANLkTinTYFrij1QiE95EXE+DT7AB7DUWeXdzvKeHGc3-@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinTYFrij1QiE95EXE+DT7AB7DUWeXdzvKeHGc3-@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 bzr mainline make error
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
X-List-Received-Date: Tue, 21 Sep 2010 13:38:46 -0000

On Tue, Sep 21, 2010 at 04:32:35PM +0530, KESHAV P.R. wrote:
> gcc -E -DHAVE_CONFIG_H -I. -I..  -Wall -W -I./include -DGRUB_UTIL=1
> -DGRUB_LIBDIR=\"/usr/lib/grub\" -DLOCALEDIR=\"/usr/share/locale\"
> -DGRUB_MACHINE_EFI=1 -DGRUB_MACHINE=X86_64_EFI
> -DGRUB_FILE=\"grub_script.tab.h\" -I. -I.. -I. -I.. -I../include
> -I./include -I./grub-core/gnulib -I../grub-core/lib/libgcrypt_wrap   \
>   -D'GRUB_MOD_INIT(x)=@MARKER@x@' grub_script.tab.h grub_script.yy.h
> ../util/misc.c ../grub-core/kern/misc.c ../grub-core/kern/emu/mm.c
[...]
> ../grub-core/script/argv.c > libgrub.pp || (rm -f libgrub.pp; exit 1)
> ../util/misc.c:47:22: fatal error: progname.h: No such file or directory
> compilation terminated.
> make: *** [libgrub.pp] Error 1
> 
> and a minor issue in util/grub-install.in
> 
> --bootloader_id=*)
>       bootloader_id=`echo "$option" | sed 's/--bootloader_id=//'` ;;
> 
> should be --bootloader-id not --bootloader_id .

All fixed, and I've tested an out-of-tree build of x86-64_efi now.
Please try revision 2839.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

