Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FbeEC-0007Ph-77
	for mharc-grub-devel@gnu.org; Thu, 04 May 2006 09:50:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FbeEA-0007Ma-7A
	for grub-devel@gnu.org; Thu, 04 May 2006 09:50:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FbeE8-0007Ky-Sa
	for grub-devel@gnu.org; Thu, 04 May 2006 09:50:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FbeE8-0007Kr-LV
	for grub-devel@gnu.org; Thu, 04 May 2006 09:50:44 -0400
Received: from [155.198.5.114] (helo=mr4.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FbeEk-0005JU-Gq
	for grub-devel@gnu.org; Thu, 04 May 2006 09:51:22 -0400
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr4.cc.ic.ac.uk with smtp (Exim 4.51) id 1FbeE3-000098-22
	for grub-devel@gnu.org; Thu, 04 May 2006 14:50:41 +0100
Received: from [155.198.117.83] ([155.198.117.83]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Thu, 4 May 2006 14:49:47 +0100
Message-ID: <445A067B.2060602@imperial.ac.uk>
Date: Thu, 04 May 2006 14:49:47 +0100
From: vincent guffens <v.guffens@imperial.ac.uk>
User-Agent: Debian Thunderbird 1.0.7 (X11/20051017)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <63DA313E79D4B947ABC7AE6DDC9CC309040E9E@srv2003.bladefusion.com>
In-Reply-To: <63DA313E79D4B947ABC7AE6DDC9CC309040E9E@srv2003.bladefusion.com>
X-Enigmail-Version: 0.93.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-OriginalArrivalTime: 04 May 2006 13:49:47.0955 (UTC)
	FILETIME=[9BA78830:01C66F81]
Subject: Re: GRUB2 netboot development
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
X-List-Received-Date: Thu, 04 May 2006 13:50:46 -0000

Rudy Attias wrote:
> Hey, 
> 
>  
> 
> I'm interested to know, how to add drivers to the new pluggable
> architecture (grub2_netboot_7.tgz) from etherboot sources? 
> 
>  
> 
> Also wanted to say that you guys do great job with this boot loader! Now
> it needs to learn to boot from RAID and make coffee and  its perfect!
> 
>  
> 
> Rudy Attias
> 

Hi!

Adding a driver from etherboot (I used 5.4.1) to this version of grub2
should be easy. Note that I have only tried the ns8390 driver so far so
it is likely that the process of addind news drivers requires more
manual interventions for the moment. The idea is that it could be made
completely automatic but it is not yet done. Also note that according to
a previous post, this mechanism which allows importing etherboot drivers
will not make it to the official grub2. The netboot support wil be based
on pxe and undi instead.


Anyway, here are the steps:


1) Copy the drivers files from the driver you want from Etherboot to
grub (Look where ns8390.c and ns8390.h are).

2) Edit the c file and add the following code at the begining of the file:

/* Added for GRUB support */
#include <ether_glue.h>
/* Added for GRUB support */


3) locate in the c code the structure (probably at the bottom) marked
with  __pci_driver. It must be called something like NAME_driver.


4) At the end of the c file, add the following code where NAME should be
replaced appropriately:

/* Added for GRUB support */

grub_ether_declare_probe(NAME);
grub_ether_declare_driver_struct(NAME);

GRUB_MOD_INIT(NAME)
{
  (void)mod;      /* To stop warning. */

  grub_ether_fill_driver(NAME);
  grub_register_pci_driver(&NAME_grub_driver);
}

GRUB_MOD_FINI(NAME)
{
  grub_unregister_pci_driver(&NAME_grub_driver);
}

/* Added for GRUB support */



5) You now have to instruct the building process to compile a module for
your new driver. This is done by modifying the file  conf/i386-pc.rmk.
Do a search for ns8390.mod and notice that it is assigned to a variable
called pkgdata_MODULES. Add your module, i.e add NAME.mod to the list of
modules assigned to this variable.

6) Do a search for ns8390.mod again and add these lines, changing what
needs to be changed

# For ns8390.mod
ns8390_mod_SOURCES = drivers/net/ns8390.c
ns8390_mod_CFLAGS = $(DRIVERS_NET_CFLAGS) $(COMMON_CFLAGS) $(DRIVERS_CFLAGS)
ns8390_mod_LDFLAGS = $(COMMON_LDFLAGS)

7) This is it, autoconf && ./configure && make and see how it goes

In order to test your news driver, you have to use the modules pci,
pci_etherboot, as well as your new module. You can use the command lspci
to check if pci support list your card and lspci_driver to see if your
driver was added properly.  To probe fo your card, use scan_pci_device.

If everything goes well, you can then use tx_test to check for the
successfull transmission of a test frame.

Good luck, let me know how it goes!












