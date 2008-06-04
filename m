Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3seh-00062v-Ll
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 09:03:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3sef-00062H-F7
	for grub-devel@gnu.org; Wed, 04 Jun 2008 09:03:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3sed-000625-M4
	for grub-devel@gnu.org; Wed, 04 Jun 2008 09:03:52 -0400
Received: from [199.232.76.173] (port=59552 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3sed-000622-FR
	for grub-devel@gnu.org; Wed, 04 Jun 2008 09:03:51 -0400
Received: from mta31.charter.net ([216.33.127.82]:61787)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K3sed-0007XI-1Y
	for grub-devel@gnu.org; Wed, 04 Jun 2008 09:03:51 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080604130340.BLDA2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Wed, 4 Jun 2008 09:03:40 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080604130340.LQMY3194.aarprv06.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Wed, 4 Jun 2008 09:03:40 -0400
Message-ID: <484692AC.8080904@isaac.cedarswampstudios.org>
Date: Wed, 04 Jun 2008 09:03:40 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4840123A.5020003@isaac.cedarswampstudios.org>	<48419F91.3070408@isaac.cedarswampstudios.org>	<20080531192640.GA25920@thorin>	<4841C728.5070008@isaac.cedarswampstudios.org>	<ca0f59980806022306s18ce9fc2y32aff0f645aea128@mail.gmail.com>	<48457141.3020405@isaac.cedarswampstudios.org>	<ca0f59980806031128q3753f536s72bf3cb3d90ac1a5@mail.gmail.com>	<48467600.9090203@isaac.cedarswampstudios.org>	<ca0f59980806040408v47d389dfr4993b11f1958fde3@mail.gmail.com>	<48467C1D.5000204@isaac.cedarswampstudios.org>
	<ca0f59980806040435g2568dac2qdf7727ce172bb2e7@mail.gmail.com>
In-Reply-To: <ca0f59980806040435g2568dac2qdf7727ce172bb2e7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: macbook EFI experiences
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
X-List-Received-Date: Wed, 04 Jun 2008 13:03:54 -0000

Bean wrote:
> Use -l option in patch to ignore space. If it still not work, you can
> make the changes manually, it's quite simple:

/naive me thanks you for mentioning -l

> Ok, I can basically make everything else work, even chainloading OS X,
> but it just don't boot Linux. Kernel and initrd loads properly, but it
> hangs when boot. I start to wonder if this is the kernel's fault. I
> apply the patches from mactel-linux.org, not working either. And elilo
> also fails to load linux.

same here, initrd loading looks to be working properly now with your 
patch, and Linux seems to get equally stuck even when I boot a kernel 
that doesn't need/have an initrd (despite all with CONFIG_EFI=y, and 
other _EFI_ things on too; in particular, it wasn't on the network when 
I had ethernet cable plugged in, and it normally would be, so that's my 
evidence that it definitely didn't boot). (though I didn't try 
chainloading OSX).  So it seems your patches improve matters; but we're 
not in paradise yet :-), and may not be for a while, so the patches 
should probably go into grub and the symptoms documented?

-Isaac


