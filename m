Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EAtYF-0000Us-5r
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2005 14:12:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EAtV6-0008Lj-9k
	for grub-devel@gnu.org; Thu, 01 Sep 2005 14:09:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EAtUq-0008ES-MD
	for grub-devel@gnu.org; Thu, 01 Sep 2005 14:09:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EAtUo-00087F-PE
	for grub-devel@gnu.org; Thu, 01 Sep 2005 14:09:06 -0400
Received: from [194.224.100.132] (helo=smtp1.movistar.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EAtKx-0001tJ-P1
	for grub-devel@gnu.org; Thu, 01 Sep 2005 13:58:56 -0400
Received: from binefar-052219f ([82.213.233.160]) by
	smtp1.movistar.com (Netscape Messaging Server 4.15 smtp1 Mar 14
	2002 21:29:48) with ESMTP id IM5GFR02.5FT for
	<grub-devel@gnu.org>; Thu, 1 Sep 2005 19:55:03 +0200 
Date: Thu, 01 Sep 2005 19:55:03 +0200
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
Message-ID: <jbm.20050901195503.8e8f4d65@binefar-052219f>
X-Mailer: JBMail 3.2
Subject: Re: gsd grub2 option proposal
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
X-List-Received-Date: Thu, 01 Sep 2005 18:12:38 -0000

>First you need to define "Grub Super Disk," because I really don't know 
> what you're talking about...


Floppy image of Grub Super Disk:
http://adrian15.raulete.net/ficheros/gsd_0.87_beta.img
Cdrom image of Grub Super Disk:
http://adrian15.raulete.net/ficheros/sdg_087.iso
Grub Super Disk definition (more or less):
http://lists.gnu.org/archive/html/bug-grub/2005-06/msg00026.html
Screenshots of Grub Super Disk:
http://adrian15.raulete.net/imagenes/sdg/


.. code of menu.lst prototype...


>This might even work now, although obviously you would need to select two 
>entries: some hard disk, and then "Go!". Doesn't seem very convenient to 
me.

But option as a grub command is not implemented in grub2, no?

>If you're just trying to avoid typing that stuff under "Go!", I guess a 
>script function would be useful here.

So in grub2 I will be able to make functions, great.

-Hollis

My question was the following you're in a menu with 3 or 4 options... and I 
want to prompt the user to choose between 4 options more... without having 
to load another configfile (menu.lst), without having to quit the current 
configfile.

Would it be possible with grub2 easily?


adrian15



