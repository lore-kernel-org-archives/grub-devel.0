Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fyl8R-0000cY-NE
	for mharc-grub-devel@gnu.org; Fri, 07 Jul 2006 03:52:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fyl8O-0000b0-SI
	for grub-devel@gnu.org; Fri, 07 Jul 2006 03:52:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fyl8M-0000ZB-EI
	for grub-devel@gnu.org; Fri, 07 Jul 2006 03:52:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fyl8L-0000Yn-Df
	for grub-devel@gnu.org; Fri, 07 Jul 2006 03:52:17 -0400
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fyl8i-0004H6-1F
	for grub-devel@gnu.org; Fri, 07 Jul 2006 03:52:40 -0400
Received: by meta.morph.sk (Postfix, from userid 1018)
	id 69BA4736; Fri,  7 Jul 2006 09:52:01 +0200 (CEST)
Date: Fri, 7 Jul 2006 09:52:00 +0200
From: Lubomir Kundrak <lkundrak@skosi.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060707075200.GE22970@meta.morph.sk>
Mail-Followup-To: Lubomir Kundrak <lkundrak@skosi.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
References: <e8l31m$be6$1@sea.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e8l31m$be6$1@sea.gmane.org>
User-Agent: Mutt/1.4.2.1i
Subject: Re: Problem with diskless boot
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
X-List-Received-Date: Fri, 07 Jul 2006 07:52:21 -0000

Hello!

As manual[1] says, format of the T150 tag is "(nd)/path/to/menu.lst".
Surely, to access (nd) device you have to have networking facilities
compiled in.

[1] http://www.gnu.org/software/grub/manual/html_node/Diskless.html

Regards,
Lubo

On Fri, Jul 07, 2006 at 09:39:10AM +0200, Rainer M Krug wrote:
> To: grub-devel@gnu.org
> From: Rainer M Krug <rmk@krugs.de>
> Date: Fri, 07 Jul 2006 09:39:10 +0200
> Message-ID: <e8l31m$be6$1@sea.gmane.org>
> Subject: Problem with diskless boot
> 
> Hi
> 
> If this is the wrong newsgroup to ask, could you please direct mi to a
> better one? Thanks for that.
> 
> My Problem:
> 
> I am trying to boot a diskless client (at the moment a virtual machine
> in VM) via the network (DHCP server and tftp server on the host). My
> system: SuSE 10.1
> 
> the tftp sever is setup and running and has the image pxegrub available.
> The DHCP server is setup, assigning static IP to the VM and has the
> option "option filename "pxegrub"" set. I exported the directory where
> the kernel, GRUB menu config file, ... are located as read write access
> for the machine VM machines. I checked, and host VM resolves to the IP.
> I also tried to supply this option to this machine, but this is where
> the problem comes in.
> In addition, an "option T150" is defined with the tag 150 as required by
> GRUB to pass the location of the  configuration file for the manu
> (menu.lst). Whenever I try to boot the VM, the GRUB shell comes up and
> not the menu. My guess is, I need a special way to give the path to the
> GRUB menu config file. I tried
> 
> option T150 "192.168.0.1://exportedfolder/path/to/menu.lst"
> and
> option T150 "/exportedfolder/path/to/menu.lst"
> 
> but the VM only opens the GRUB shell.
> 
> I am stuck.
> 
> Do I have to compile GRUB with the network options enabled?
> 
> 
> (with the struggle of loading the kernel, I will deal later!)
> 
> Any help welcome,
> 
> Rainer
> 
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
4.3 BSD UNIX #1: Fri Jun  6 19:55:29 PDT 1986

Would you like to play a game?

Lubomir Kundrak <http://skosi.org/~lkundrak/>
NetBSD.sk <http://netbsd.sk/>
Slovak Open Source Initiative <http://skosi.org/>


