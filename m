Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VFiq2-00087a-Qy
	for mharc-grub-devel@gnu.org; Sat, 31 Aug 2013 06:55:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFipw-00080Q-PP
	for grub-devel@gnu.org; Sat, 31 Aug 2013 06:55:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFipr-0001CV-DN
	for grub-devel@gnu.org; Sat, 31 Aug 2013 06:55:24 -0400
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:52260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1VFipr-00018b-35
	for grub-devel@gnu.org; Sat, 31 Aug 2013 06:55:19 -0400
Received: from [192.168.6.11] (unknown [193.86.90.90])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: starous@volny.cz)
	by smtp.volny.cz (Postfix) with ESMTPSA id 94E6D260AE7
	for <grub-devel@gnu.org>; Sat, 31 Aug 2013 12:55:16 +0200 (CEST)
Message-ID: <5221CB9F.2070809@volny.cz>
Date: Sat, 31 Aug 2013 12:55:27 +0200
From: =?windows-1252?Q?Ale=9A_Nesrsta?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130806 Thunderbird/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C424@corpappl747.corp.saab.se>
	<522127F7.3050903@volny.cz>
In-Reply-To: <522127F7.3050903@volny.cz>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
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
X-List-Received-Date: Sat, 31 Aug 2013 10:55:30 -0000

Hi again,

probably did you mean SD card reader instead of smart card reader?

In this case:

1) SD card reader is PCI device, not USB device:
lspci
...
03:01.2 SD Host controller: Ricoh Co Ltd R5C822 SD/SDIO/MMC/MS/MSPro 
Host Adapter (rev 21) (prog-if 01)
...
AFAIK, it needs SDHCI PCI driver.

2) Similarly as smart card reader, SD reader is also usually not
recognized by BIOS (it is not possible to boot from this device - at
least on my notebook - but I did not check if there exists some BIOS 
settings which can enable another behavior).


BR,
Ales


> Hi,
> what do you mean exactly by "GRUB does not detect this device"?
> 1) Do you mean it is not listed by "usb" command?
> 2) Or do you mean it is not listed by "ls" command as disk?
>
> In the case 2) it is most probably caused by this: Such device is not
> mass storage class device. I.e., it probably needs some additional
> special driver.
> You can check this by lsusb -v
> Mass storage device should have something like this (important are
> values in last three rows):
> ...
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        0
>        bAlternateSetting       0
>        bNumEndpoints           2
>        bInterfaceClass         8 Mass Storage
>        bInterfaceSubClass      6 SCSI
>        bInterfaceProtocol     80 Bulk-Only
> ...
>
> I have Dell Latitude E6500 - there is also smart card reader (connected
> directly to UHCI controller) and its interface descriptor unfortunately
> looks like this:
> ...
>      Interface Descriptor:
>        bLength                 9
>        bDescriptorType         4
>        bInterfaceNumber        0
>        bAlternateSetting       0
>        bNumEndpoints           3
>        bInterfaceClass       254 Application Specific Interface
>        bInterfaceSubClass      0
>        bInterfaceProtocol      0
> ...
>
> Additionally - this smart card reader device is (AFAIK) also usually not
> recognized by BIOS (it is not possible to boot from this device - at
> least on my notebook).
>
>
> BR,
> Ales
>
> Dne 29.8.2013 09:10, Melki Christian (consultant) napsal(a):
>> Hi,
>>
>> Is there a known problem with these devices in GRUB?
>>
>> I have a core i7 based Dell Latitude 6430 with an integrated broadcom
>> smart card reader. The devices looks like it is a USB 1.0/1.1 device,
>> probably sitting behind some hub to the EHCI-controller.
>>
>> As far as I can tell, this machine does not have a companion UHCI
>> controller at all.
>>
>> GRUB does not detect this device. I had a older machine with the same
>> broadcom smart card reader but sitting on a companion controller UHCI.
>> That worked just fine.
>>
>> Regards,
>>
>> Christian
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

