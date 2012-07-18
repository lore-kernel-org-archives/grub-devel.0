Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SrWFO-0005n9-04
	for mharc-grub-devel@gnu.org; Wed, 18 Jul 2012 11:33:06 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52085)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SrWFI-0005hm-3K
	for grub-devel@gnu.org; Wed, 18 Jul 2012 11:33:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SrWFC-0008AY-77
	for grub-devel@gnu.org; Wed, 18 Jul 2012 11:33:00 -0400
Received: from smtp.volny.cz ([62.44.29.27]:60798)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1SrWFC-00082h-0j
	for grub-devel@gnu.org; Wed, 18 Jul 2012 11:32:54 -0400
Received: from [192.168.6.161] (unknown [193.86.90.90])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by smtp.volny.cz (Postfix) with ESMTP id CC58CC0458
	for <grub-devel@gnu.org>; Wed, 18 Jul 2012 17:32:51 +0200 (CEST)
Subject: Re: EHCI driver
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CADoB5KHrc-aKeHix6_Sqwvy3enOQV7by6pFHqwbLWiHYLTYJYA@mail.gmail.com>
References: <CADoB5KHrc-aKeHix6_Sqwvy3enOQV7by6pFHqwbLWiHYLTYJYA@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-2"
Date: Wed, 18 Jul 2012 17:32:50 +0200
Message-ID: <1342625570.2494.11.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 62.44.29.27
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Jul 2012 15:33:05 -0000

Hi Frank,

You are probably right - it might be the problem with PCI bus master
settings! The same problem was solved in UHCI driver for coreboot by
Rock some time ago.

Try this patch, please:

@@ -533,6 +533,11 @@ grub_ehci_pci_iter (grub_pci_device_t de
 			"EHCI grub_ehci_pci_iter: registers above 4G are not supported\n");
 	  return 0;
 	}
+
+      /* Set bus master - needed for coreboot or broken BIOSes (and
VMware?) */
+      addr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
+      grub_pci_write_word(addr,
+          GRUB_PCI_COMMAND_BUS_MASTER | grub_pci_read_word(addr));
       
       grub_dprintf ("ehci", "EHCI grub_ehci_pci_iter: 32-bit EHCI OK
\n");
     }

BR,
Ales


yanxiang fang wrote:
> Hi, Ales.
>  
> I studied linux ehci driver which can work well in vmware. But found
> nothing useful, mybe because it is too complex. So I turned to
> other simpler OS to find some useful thing.
>  
> I don't know anything about PCI. Do you think this problem having
> something to do with PCI configuration?
>  
> BR,
>  
> frank
>  
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



