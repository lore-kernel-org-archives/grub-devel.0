Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DBvhq-0005Ua-5W
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2005 09:10:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DBvhg-0005RQ-63
	for grub-devel@gnu.org; Thu, 17 Mar 2005 09:10:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DBvhQ-0005KG-FO
	for grub-devel@gnu.org; Thu, 17 Mar 2005 09:10:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DBvhQ-0005Jc-6n
	for grub-devel@gnu.org; Thu, 17 Mar 2005 09:10:08 -0500
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DBvRM-0000kr-OK
	for grub-devel@gnu.org; Thu, 17 Mar 2005 08:53:33 -0500
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 6509B19C8230
	for <grub-devel@gnu.org>; Thu, 17 Mar 2005 14:53:28 +0100 (CET)
Message-ID: <42398BD4.1050001@auto.ucl.ac.be>
Date: Thu, 17 Mar 2005 14:53:24 +0100
From: Vincent Guffens <guffens@auto.ucl.ac.be>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.3) Gecko/20040913
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <423173E6.2070602@auto.ucl.ac.be>
	<871xamqauk.fsf@student.han.nl>	<4231FAEF.2060606@auto.ucl.ac.be>
	<877jkdf0e7.fsf@student.han.nl>
In-Reply-To: <877jkdf0e7.fsf@student.han.nl>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-ucl-inma-MailScanner-Information: Please contact the ISP for more information
X-ucl-inma-MailScanner: Found to be clean
X-MailScanner-From: guffens@auto.ucl.ac.be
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
X-List-Received-Date: Thu, 17 Mar 2005 14:10:31 -0000

Hi,

I just wanted to make a small update on the network support as I've just 
  had grub2 sending bootp request. Here is the request as seen from my 
laptop directly connected to my test pc:

14:39:44.915056 0:c0:9f:16:f6:4c Broadcast ip 590: 0.0.0.0.bootpc > 
255.255.255.255.bootps:  xid:0x9f16f945 [|bootp]

and it gets its address back as can be seen from the next frame:

14:39:44.915423 0:c0:9f:16:f6:4c Broadcast ip 590: muskar.bootpc > 
255.255.255.255.bootps:  xid:0x9f16f945 [|bootp]


As for now, it compiles with as many warning as there are stars in the 
sky but it at least, it does something.

What I've done is as follows:

     *  module : grub_pci
           o provided grub command : lspci, lspci_driver
           o description : loads the core pci routine, initiliases the 
pci_device list (dev_list), export the symbols need to register new drivers
           o files: grub_pci.c, pci_io.c, i386_timer.c, timer.c


     * module : drv_*
           o provide grub command : none
           o description : driver from etherboot. Uses the 
pci_register_driver to register itself and do nothing else
           o files: depends on the driver


     * module : pcimodprobe
           o provide grub command : ifconfig
           o description : initialises the nic, probes for the config
           o files :


The drivers are nearly no modified at all. I just changed 
printf/grub_printf, added some #include and added the code to register 
themselves.


Cheers,


Marco Gerards wrote:
> Vincent Guffens <guffens@auto.ucl.ac.be> writes:
> 
> 
>>yes but I was just thinking about other people who would like to work
>>on it meanwhile. As I have never done that before, it might take some
>>time and I might not be able to do it at all. But, ok it is a good
>>start to have this lspci working. I go back to work and see how it
>>goes.
> 
> 
> Yeah, cool.  I am looking forwards to a patch.  If you need any help
> or testers, feel free to contact me over email or IRC.
> 
> --
> Marco
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
				Vincent Guffens
				PhD Student UCL/CESAME
				tel:   +32 10 47 80 30
Value your freedom, or you will lose it, teaches history.
"Don't bother us with politics," respond those who don't want to learn.
	      	-- Richard M. Stallman


