Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DEnrO-0006E9-Ah
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2005 07:24:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DEnrK-0006D2-0D
	for grub-devel@gnu.org; Fri, 25 Mar 2005 07:24:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DEnrD-0006CS-KD
	for grub-devel@gnu.org; Fri, 25 Mar 2005 07:24:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DEnrD-0006CO-Eu
	for grub-devel@gnu.org; Fri, 25 Mar 2005 07:24:07 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DEnap-0007YG-RS
	for grub-devel@gnu.org; Fri, 25 Mar 2005 07:07:13 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CBA3891CA
	for <grub-devel@gnu.org>; Fri, 25 Mar 2005 13:07:10 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 25838-03 for <grub-devel@gnu.org>;
	Fri, 25 Mar 2005 13:07:07 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id EF2DF96C4
	for <grub-devel@gnu.org>; Fri, 25 Mar 2005 13:07:06 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A7968C047
	for <grub-devel@gnu.org>; Fri, 25 Mar 2005 13:07:06 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <423173E6.2070602@auto.ucl.ac.be> <871xamqauk.fsf@student.han.nl>
	<4231FAEF.2060606@auto.ucl.ac.be> <877jkdf0e7.fsf@student.han.nl>
	<42398BD4.1050001@auto.ucl.ac.be> <87sm2kvhdp.fsf@student.han.nl>
	<4243D51F.6090604@auto.ucl.ac.be>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 25 Mar 2005 13:07:06 +0100
In-Reply-To: <4243D51F.6090604@auto.ucl.ac.be> (Vincent Guffens's message of
	"Fri, 25 Mar 2005 10:08:47 +0100")
Message-ID: <877jjwszdh.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: network support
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
X-List-Received-Date: Fri, 25 Mar 2005 12:24:16 -0000

Hi Vincent,

>> pci_register_driver or is it very specific to NICs?
>
> yes, all the etherboot drivers should just be fine after a small
> modification.

What does this have to do with etherboot drivers?

I was not too clear with what I meant, sorry.  GRUB 2 is very
portable.  For example there is a powerpc port already, but it will be
ported to other architectures.

It would be very nice if the PCI driver would work alike on every
architecture.  So you will have a pci bus driver like you have.  The
lspci tool is separate so it works on every arch without modification.

On some architectures we need to write our own video drivers and
perhaps even IDE drivers.  Those drivers also rely on PCI.  That's why
I asked about the support for other kinds of drivers from the PCI
interface.

Linux has a file to lookup which module should be used for which PCI
device.

(from /lib/modules/2.6.10-4-amd64-generic/modules.pcimap: )

# pci module         vendor     device     subvendor  subdevice  class      class_mask driver_data
snd-ymfpci           0x00001073 0x00000004 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-ymfpci           0x00001073 0x0000000d 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-ymfpci           0x00001073 0x0000000a 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-ymfpci           0x00001073 0x0000000c 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-ymfpci           0x00001073 0x00000010 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-ymfpci           0x00001073 0x00000012 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-vx222            0x000010b5 0x00009050 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-vx222            0x000010b5 0x00009030 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
snd-trident          0x00001023 0x00002000 0xffffffff 0xffffffff 0x00000000 0x00000000 0x0
...

We could do the same, I think.  In this case to map the PCIID, etc to
GRUB module names.  pcimodprobe could probe for modules when it is
started, load them and of course the module itself has to do the
(cheap) check again to be sure.


>>
>>>     * module : pcimodprobe
>>>           o provide grub command : ifconfig
>>>           o description : initialises the nic, probes for the config
>>>           o files :
>> Config files?
>
> Probing for the config here means looking for a dhcp server, obtaining
> an IP address, the gateway and the next-server. It does not yet look
> for the dhcp option-150 for the menu.

Okuji, I have seen a discussion about this option 150 on bug-grub.
How should this work for GRUB 2?

> Now, at that point, the idea is that when you type a filename looking like
>
> (nd0,tftp)/dir/file or (nd0)/dir/file
>
> grub2 uses its IP address to contact the next-server with tftp to
> download the file /dir/file
>
> For that purpose, I register a netfs file system. When the open method
> of the fs is called, the file is downladed and all the tftp blocks are
> stored in a linked list. The read method simply goes throught these
> blocks and reads a given lenght of data.
>
> The tftp option in (nd0,tftp) is there for the future if we want to
> add some more download protocols like http or nfs as they do in
> etherboot.

Can't you just the tftp server for the block grub_file_read wants?
This would save some memory I think.

Thanks,
Marco



