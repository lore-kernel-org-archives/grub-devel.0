Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPzIF-0007ZP-1o
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 09:40:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPzIC-0007V7-Q2
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:40:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPzI8-0007NZ-30
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:40:36 -0400
Received: from [199.232.76.173] (port=44860 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPzI7-0007ND-TQ
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:40:31 -0400
Received: from c60.cesmail.net ([216.154.195.49]:5362)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MPzI7-0000J0-BZ
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:40:31 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 12 Jul 2009 09:40:30 -0400
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 12 Jul 2009
	09:40:29 -0400
Message-ID: <20090712094029.zi59tpedog4sco8k-cebfxv@webmail.spamcop.net>
Date: Sun, 12 Jul 2009 09:40:29 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<20090704201846.GD27480@thorin>
	<ca0f59980907042013r468ae1a6g668110fcf3f0c4e1@mail.gmail.com>
	<20090707183933.GA14645@thorin> <1247033954.2895.9.camel@ct>
	<20090710171145.GB17114@thorin> <4A57B252.7080805@earthlink.net>
	<ca0f59980907102353n68fbad0fta5575b9a421ae4af@mail.gmail.com>
In-Reply-To: <ca0f59980907102353n68fbad0fta5575b9a421ae4af@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Sun, 12 Jul 2009 13:40:37 -0000

Quoting Bean <bean123ch@gmail.com>:

> IIRC, os-prober is a collection of shell script to detect os, but grub
> already have them in util/grub.d. This method is based on linux, so
> you need to enter linux in order to update the menu. On the other
> hand, lua script generate the menu inside grub, there is no need to
> enter any os.

I imagine most distros would want tight control over what appears in  
the menu.  Nobody would want their distro appear last in the list.  So  
osdetect.lua is a great thing, but it's not for everyone.

> Another problem is the drive number. It's impossible to decide bios
> drive number from inside linux, so we can't insert the correct
> drivemap command required to boot DOS/Windows from secondary drive.
> This information must be gathered at boot time.

It should be possible to find the partition using uuid or a unique  
file.  drivemap accepts partitions as arguments (it did last time I  
checked).

-- 
Regards,
Pavel Roskin


