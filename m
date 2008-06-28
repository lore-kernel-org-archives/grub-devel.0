Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCY2H-00074e-24
	for mharc-grub-devel@gnu.org; Sat, 28 Jun 2008 06:52:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCY2F-00073R-EJ
	for grub-devel@gnu.org; Sat, 28 Jun 2008 06:52:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCY2D-000735-NL
	for grub-devel@gnu.org; Sat, 28 Jun 2008 06:52:02 -0400
Received: from [199.232.76.173] (port=56673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCY2D-00072y-7i
	for grub-devel@gnu.org; Sat, 28 Jun 2008 06:52:01 -0400
Received: from mta31.charter.net ([216.33.127.82]:60713)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KCY2C-00073o-MN
	for grub-devel@gnu.org; Sat, 28 Jun 2008 06:52:00 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080628105151.WFKA2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Sat, 28 Jun 2008 06:51:51 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080628105151.BTJ4495.aarprv04.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sat, 28 Jun 2008 06:51:51 -0400
Message-ID: <486617C1.3040705@isaac.cedarswampstudios.org>
Date: Sat, 28 Jun 2008 06:51:45 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>	<48616E3E.5010508@isaac.cedarswampstudios.org>	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
In-Reply-To: <ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sat, 28 Jun 2008 10:52:03 -0000

Bean wrote:
> Perhaps command line is not passed to loader correctly, you can verify
> it with the OSX loader:
> 
> set root=(hd0,2)
> chainloader /System/Library/CoreServices/boot.efi -- -v
> boot
> 
> Please try this out, if parameter -v is passed to the loader, you will
> see console screen before switching to GUI.

That 'chainloader' didn't work at all: It seems GRUB2 here isn't 
understanding the HFS+(journaled) filesystem at all.  Neither in EFI nor 
BIOS grub2 can I see anything on that partition, even though I have 
module hfsplus loaded (I think - but lsmod in grub takes up more than 
the whole screen, so I can't see them all - is there any way to get 
around that?).

Also I decided to play around and try a few other commands in grub2.
cpuid (efi or pc) -- finishes instantly without outputting anything
lspci (efi) -- hangs (but it works properly in pc)
reboot (efi) -- hangs (but it works properly in pc)

> 
>> every time I've tried Ubuntu with a different kernel... it has problems.  Ubuntu has a fancy initrd, modules, lots of patches, Upstart as init, >and who knows what assumptions about the boot process... but maybe.  I could use the kernel from the Ubuntu development branch, if I >had any idea how to use APT to upgrade just a few specific things from an unstable package-source and not my whole system (the kernel >binary obviously doesn't depend on system libraries, so it should be uniquely easy to do this...).  Do you know about debians -- if that's >possible?
> 
> In debian, all I have to do is to add the sid line to
> /etc/apt/source.list, apt-get update, then apt-get install
> linux-image-xxx. Ubuntu is based on debian, the process should be
> similar.

yes it is similar (and I'd probably try and use the Ubuntu development 
branch for the next release, "intrepid") : however, what bothers me is 
that this seems to make the whole apt repo, not just the part I want, be 
a first-class citizen; so that if it contains a newer version number of 
any package on my system, it will install that if I ask to install the 
package, or it will offer to upgrade to that version if it's already 
installed (so I can't even begin to pick out which are the Ubuntu-stable 
updates).  I hope I'm missing some option that lets me avoid this risky 
nuisance, while still keeping tabs on the unstable linux-image packages?

-Isaac


