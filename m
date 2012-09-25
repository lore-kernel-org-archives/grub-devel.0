Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGaVl-00055S-57
	for mharc-grub-devel@gnu.org; Tue, 25 Sep 2012 15:09:37 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52731)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TGaVi-00055D-RL
	for grub-devel@gnu.org; Tue, 25 Sep 2012 15:09:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TGaVh-0001Ms-IL
	for grub-devel@gnu.org; Tue, 25 Sep 2012 15:09:34 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:27744)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1TGaVh-0001La-BR
	for grub-devel@gnu.org; Tue, 25 Sep 2012 15:09:33 -0400
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q8PJ9UIa021345
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 19:09:31 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q8PJ9T0K004013
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 19:09:30 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q8PJ9TEx020747
	for <grub-devel@gnu.org>; Tue, 25 Sep 2012 14:09:29 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 25 Sep 2012 12:09:29 -0700
Date: Tue, 25 Sep 2012 12:09:16 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: pxe failing on grub 2.00 for files larger than 50KiB
In-Reply-To: <876272dja0.fsf@pip.fifthhorseman.net>
Message-ID: <alpine.GSO.2.00.1209251200280.1611@oretfbsg>
References: <876272dja0.fsf@pip.fifthhorseman.net>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Tue, 25 Sep 2012 19:09:36 -0000

Hi,

  Is it possible that debian mismerged some changes from 2.00?  There is code 
in tftp.c that stalls TFTP responses if >= 50 packets are queued by the 
network driver.  That packet count is increased by one each time 
grub_net_put_packet is called and decreased by one each time 
grub_net_receive_packet is called.  Those packet count changes went into 
revision 4505 (Implement flow control for tftp).

  --S

Quoting Daniel Kahn Gillmor, who wrote the following on Tue, 25 Sep 2012:

> hi grub folks--
>
> i'm using grub 2.00-5 from debian experimental.
>
> I made a pxeboot netdir with grub-mknetdir.
>
> i'm trying to boot from it, and i get:
>
>    error: timeout reading '/boot/grub/i386-pc/normal.mod'.
>
> From the command prompt, i can successfully load smaller modules like
> cat.mod and hello.mod, but trying to do "insmod normal" gives me the
> timeout.
>
> doing a packet capture on the tftp server, i see this:
>
> $ tshark -n -r tftp.pcap
>  1   0.000000 192.168.13.114 -> 192.168.13.1 TFTP 98 Read Request, File: /boot/grub/i386-pc/cat.mod, Transfer type: octet, blksize\000=1024\000, tsize\000=0\000
>  2   0.002586 192.168.13.1 -> 192.168.13.114 TFTP 68 Option Acknowledgement, blksize\000=1024\000, tsize\000=2232\000
>  3   0.002858 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 0
>  4   0.003064 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 1
>  5   0.003741 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 1
>  6   0.003846 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 2
>  7   0.004523 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 2
>  8   0.004618 192.168.13.1 -> 192.168.13.114 TFTP 230 Data Packet, Block: 3 (last)
>  9   0.004901 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 3
> 10   5.189722 192.168.13.114 -> 192.168.13.1 TFTP 101 Read Request, File: /boot/grub/i386-pc/normal.mod, Transfer type: octet, blksize\000=1024\000, tsize\000=0\000
> 11   5.192318 192.168.13.1 -> 192.168.13.114 TFTP 70 Option Acknowledgement, blksize\000=1024\000, tsize\000=110364\000
> 12   5.192602 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 0
> 13   5.192779 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 1
> 14   5.193423 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 1
> 15   5.193537 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 2
> 16   5.194219 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 2
> [...a bunch of TFTP data and acks snipped...]
> 109   5.229248 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 49
> 110   5.229909 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 49
> 111   5.230033 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 50
> 112   5.230699 192.168.13.114 -> 192.168.13.1 TFTP 60 Acknowledgement, Block: 50
> 113   5.230798 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 51
> 114   6.234305 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 51
> 115   8.238690 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 51
> 116  12.243560 192.168.13.1 -> 192.168.13.114 TFTP 1070 Data Packet, Block: 51
> 117  14.821514 192.168.13.114 -> 192.168.13.1 TFTP 60 Error Code, Code: Not defined, Message: closed
> $
>
> any idea what's going on here?  i note that normal.mod is the largest
> module on the system, at 110364 bytes.
>
> also, when i try to "cat test.txt" and test.txt is a large file, it only
> prints about 32767 bytes from the file before hanging, and
> then producing:
>
>> error: timeout reading 'test.txt'
>
> looking at the network, i see that it actually acknowledges the receipt
> of 50 1024-byte chunks, even though only 32 of them are being printed.
>
> So i'd say there's some sort of bug in this version of grub's pxe code
> that makes it unable to fetch anything larger than 50KiB.
>
> This is *not* a problem when pxebooting with grub 1.99.
>
> can i provide any more details that would help track this down?
>
>    --dkg
>

