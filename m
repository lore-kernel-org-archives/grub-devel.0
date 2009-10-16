Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MytmE-0008HB-8o
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 16:51:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MytmC-0008Gq-41
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:51:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mytm6-0008GG-JU
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:51:50 -0400
Received: from [199.232.76.173] (port=50188 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mytm6-0008GD-E1
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:51:46 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:39424)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1Mytm5-0003Nv-U1
	for grub-devel@gnu.org; Fri, 16 Oct 2009 16:51:46 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9GKphhU021451
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 13:51:43 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRM00L00KCP8500@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	16 Oct 2009 13:51:43 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRM00IEOKM6JVA0@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 16 Oct 2009 13:51:43 -0700 (PDT)
Date: Fri, 16 Oct 2009 13:51:42 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <200910162012.47463.pisa@cmp.felk.cvut.cz>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: grub-devel@gnu.org
Message-id: <alpine.GSO.2.00.0910161341560.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1v5gigbdqmfw5@woodstock> <4AD85FBB.6010507@gmail.com>
	<200910162012.47463.pisa@cmp.felk.cvut.cz>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Using network informations from PXE as grub2 enviroment
	variables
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
X-List-Received-Date: Fri, 16 Oct 2009 20:51:52 -0000

Hi,

Quoting Pavel Pisa, who wrote the following on Fri, 16 Oct 2009:

>>> Nobody can't use options 150 from DHCP, because GRUB2 don't have any
>>> driver for network adapters. Network task are done only through
>>> adapters PXE firmware. PXE passes informations only about IP
>>> addresses, but no DHCP options.

   Not true -- all DHCP options are available by inspecting the cached DHCPACK 
that is available from a call to PXE firmware.  This is a stable interface and 
works quite well.  In fact, we enhanced the Legacy GRUB we use in Solaris to 
pass the entire DHCPACK via the multiboot structure (albeit in a non-standard 
way -- and I'd like to rectify that by including the DHCPACK in the multiboot 
structure explicitly) so it can be used by the kernel.  Note also that the 
EFI PXE wrapper also provides access to the cached DHCPACK.

>>
>> I let someone more familiar with PXE than me to answer this.
>
> The 150 option would be usesfull a lot, but I do not know PXE
> good enough to support that. The PXE firmware seems to be
> problematic (high probability of bugs and diversity) to me anyway
> so we want to use as small subset as possible.

   In our experience (booting Solaris using PXE firmware), for our uses, the 
firmware has been quite stable.  The trick it to ensure that you're using APIs 
that Microsoft uses -- that's the only way these APIs will be stable enough 
for general use.  This is the same story as with the multitude of BIOS calls 
-- as time has progressed, the only stable set of calls you can 100% rely 
on are that set that are used by Windows.

  We've been using DHCP Option 150 extensively without a problem.  In fact, we 
made modification to Legacy GRUB to go a bit beyond Option 150, which includes 
a search order for finding the appropriate GRUB menu.  The search order is as 
follows (see the `solaris_config_file' in OpenSolaris's grub source base): 
(1) We look for DHCP option 150; (2) We look for menu.lst.01<MAC>  using the 
MAC address of the PXE-booted NIC; (3) We look for menu.lst.<BootFile> (but if 
BootFile is "pxelinux.{X}" we just use {X} for <BootFile>; (4) Finally, if 
those fail, we fall back on plain-old "menu.lst".

  This allows a significant amount of customization, either at the DHCP server 
level, or based on the MAC of the requesting client.  Our install-server 
preparation scripts create the appropriate files automatically.

   Since our customers have come to rely on this behavior, we will continue to 
offer these options (obviously, with different menu filenames, though).  It 
would be nice to include this functionality for all other GRUB2 users as well.

   Thanks,
  --S


