Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DElJr-0000e0-Ou
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2005 04:41:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DElIK-0000Ye-Gw
	for grub-devel@gnu.org; Fri, 25 Mar 2005 04:40:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DElIE-0000X5-Fv
	for grub-devel@gnu.org; Fri, 25 Mar 2005 04:39:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DElIC-0000JV-UE
	for grub-devel@gnu.org; Fri, 25 Mar 2005 04:39:49 -0500
Received: from [130.104.239.239] (helo=sprbodj.inma.ucl.ac.be)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DEkoL-0001k7-J5
	for grub-devel@gnu.org; Fri, 25 Mar 2005 04:08:57 -0500
Received: from [130.104.239.234] (pc-babaorom.inma.ucl.ac.be [130.104.239.234])
	by sprbodj.inma.ucl.ac.be (Postfix) with ESMTP id 0295119C81FC
	for <grub-devel@gnu.org>; Fri, 25 Mar 2005 10:08:52 +0100 (CET)
Message-ID: <4243D51F.6090604@auto.ucl.ac.be>
Date: Fri, 25 Mar 2005 10:08:47 +0100
From: Vincent Guffens <guffens@auto.ucl.ac.be>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.3) Gecko/20040913
X-Accept-Language: en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <423173E6.2070602@auto.ucl.ac.be>
	<871xamqauk.fsf@student.han.nl>	<4231FAEF.2060606@auto.ucl.ac.be>
	<877jkdf0e7.fsf@student.han.nl>	<42398BD4.1050001@auto.ucl.ac.be>
	<87sm2kvhdp.fsf@student.han.nl>
In-Reply-To: <87sm2kvhdp.fsf@student.han.nl>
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
X-List-Received-Date: Fri, 25 Mar 2005 09:41:28 -0000

Marco Gerards wrote:
> Vincent Guffens <guffens@auto.ucl.ac.be> writes:
> 
> Hi Vincent,
> 
> 
>>I just wanted to make a small update on the network support as I've
>>just had grub2 sending bootp request. Here is the request as seen from
>>my laptop directly connected to my test pc:
> 
> 
> Cool!  nice to hear about this progress.  I am sorry that I am slow
> with my replies.  Please keep hacking, I do care but I just have
> little time.
> 
> 
>>As for now, it compiles with as many warning as there are stars in the
>>sky but it at least, it does something.
>>
>>What I've done is as follows:
>>
>>     *  module : grub_pci
>>           o provided grub command : lspci, lspci_driver
> 
> 
> Is it possible to split this up like I described in a previous email?

basically, I think this is it. The lspci_driver does nothing when you 
load this module but the module exports the pci_register_driver which 
take a pci_driver structure and adds it to a linked list. Then, 
lspci_driver just goes through the list and display the driver name. 
Drivers are not yet inited.

> 
>>     * module : drv_*
>>           o provide grub command : none
>>           o description : driver from etherboot. Uses the
>>pci_register_driver to register itself and do nothing else
>>           o files: depends on the driver
> 
> 
> Would it be later to register other kinds of devices with
> pci_register_driver or is it very specific to NICs?

yes, all the etherboot drivers should just be fine after a small 
modification.

> 
>>     * module : pcimodprobe
>>           o provide grub command : ifconfig
>>           o description : initialises the nic, probes for the config
>>           o files :
> 
> 
> Config files?

Probing for the config here means looking for a dhcp server, obtaining 
an IP address, the gateway and the next-server. It does not yet look for 
the dhcp option-150 for the menu.

Now, at that point, the idea is that when you type a filename looking like

(nd0,tftp)/dir/file or (nd0)/dir/file

grub2 uses its IP address to contact the next-server with tftp to 
download the file /dir/file

For that purpose, I register a netfs file system. When the open method 
of the fs is called, the file is downladed and all the tftp blocks are 
stored in a linked list. The read method simply goes throught these 
blocks and reads a given lenght of data.

The tftp option in (nd0,tftp) is there for the future if we want to add 
some more download protocols like http or nfs as they do in etherboot.


> 
>>
>>The drivers are nearly no modified at all. I just changed
>>printf/grub_printf, added some #include and added the code to register
>>themselves.
> 
> 
> Ok, cool :)
> 
> Thanks,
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


