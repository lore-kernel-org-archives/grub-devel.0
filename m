Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUprk-0003ip-QN
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 19:41:52 -0400
Received: from [140.186.70.92] (port=52709 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUprh-0003hp-TY
	for grub-devel@gnu.org; Fri, 02 Jul 2010 19:41:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OUprg-0004jK-OV
	for grub-devel@gnu.org; Fri, 02 Jul 2010 19:41:49 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:59414)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OUprg-0004jA-JA
	for grub-devel@gnu.org; Fri, 02 Jul 2010 19:41:48 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.105])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1OUprY-0006hQ-NI; Fri, 02 Jul 2010 19:41:40 -0400
Message-ID: <4C2E7941.2050505@isaac.cedarswampstudios.org>
Date: Fri, 02 Jul 2010 19:41:53 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100330 Shredder/3.0.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <63A4C2F2B04E2948B033568534F6C9C578E3D737EE@GVW1095EXB.americas.hpqcorp.net>
	<4C2CEFAB.8090308@gmail.com>
In-Reply-To: <4C2CEFAB.8090308@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: grub2 and hybrid MBR booting
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Jul 2010 23:41:51 -0000

On 07/01/10 15:42, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> After moving of partitions containing it's recommended to reinstall
> bootloader


> But I don't see the need to standartise the interface between MBR code
> and the rest. Standartisation is good only for interoperability between
> different software. But in this case both parts are from the same
> bootloader so it will only reduce flexibility.

Two pieces of software: bootloader (e.g. GRUB 2) and partition 
mover/rearranger (e.g. Parted).

I say it would be nice if on GPT with recommended GRUB install 
(including using BIOS Boot Partition), if we did not "[recommend] to 
reinstall bootloader" but instead promised that everything* would keep 
working without any bootloader reinstall.

*except if partition numbering is rearranged and grub.cfg uses partition 
numbers not UUIDs, then the grub.cfg may need editing, but this is no 
different than a Linux partition's /etc/fstab maybe needing editing.

Is it possible for us to promise that?--what are the disadvantages of 
doing so?

-Isaac

