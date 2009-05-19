Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6YvE-0006Jm-Ez
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 19:40:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6YvC-0006Ja-T7
	for grub-devel@gnu.org; Tue, 19 May 2009 19:40:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6Yv8-0006Iw-CB
	for grub-devel@gnu.org; Tue, 19 May 2009 19:40:34 -0400
Received: from [199.232.76.173] (port=52550 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6Yv7-0006It-9x
	for grub-devel@gnu.org; Tue, 19 May 2009 19:40:29 -0400
Received: from qw-out-1920.google.com ([74.125.92.147]:22577)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joseph.e.mcdonagh@gmail.com>) id 1M6Yv6-0003fU-Sl
	for grub-devel@gnu.org; Tue, 19 May 2009 19:40:29 -0400
Received: by qw-out-1920.google.com with SMTP id 4so81726qwk.24
	for <grub-devel@gnu.org>; Tue, 19 May 2009 16:40:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=qIu7akQXLHzgMrv07Nlg/iIKk79WYu34TIlk1A6nChY=;
	b=wPukRsN0vApvH3NCODj2HZ3SgA25U0zcugnsSLJMntgSL4pmWy35OmOOHj+ybUkkHk
	JBUI3LPOtYXIX3hcBvAxf3hYG+UkDaPsu+f9RExV/F8mcpKXAbFwLUSWOwNP3zmq0Rx2
	YA/mjtHlF/GK4W711x+ufGswXfdQbMie1wXxI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=PLMDDoOKBHliOSRxElw+2QacUZbOwcbmUNODCI39Pqen3+UCUpi7oP8p5kMOk3egTG
	pHNKten86hNNnwhDXKjBhxvPK/oov1KJV8Wr7Iue2rtw6cfREAHS6a6T5kIqzwRu/mwW
	JydE9JaPP7+szCPuq25u0URbR0FMGhmywCaxI=
Received: by 10.224.6.79 with SMTP id 15mr705697qay.208.1242776427265;
	Tue, 19 May 2009 16:40:27 -0700 (PDT)
Received: from ?10.1.90.110? (67.110.140.194.ptr.us.xo.net [67.110.140.194])
	by mx.google.com with ESMTPS id 4sm668539qwe.37.2009.05.19.16.40.26
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 19 May 2009 16:40:26 -0700 (PDT)
Message-ID: <4A134342.6000808@gmail.com>
Date: Tue, 19 May 2009 19:39:46 -0400
From: Joe McDonagh <joseph.e.mcdonagh@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090409)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: pxegrub not loading on broadcom undi pxe-2.1 v9.4.5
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
X-List-Received-Date: Tue, 19 May 2009 23:40:35 -0000

Hi all, I am having a rough time getting pxegrub to boot on a silicon 
mechanics whitebox. I compiled the source from grub-1.96, and tried the 
svn version, both with the same results. I haven't yet tested any other 
systems, however this is what I see from tcpdump on the server (there is 
only one client on this specific network):

[/srv/tftp] > sudo tcpdump -vvvi eth0
tcpdump: listening on eth0, link-type EN10MB (Ethernet), capture size 96 
bytes
19:02:59.971032 arp who-has 192.168.4.52 tell 192.168.4.1
19:03:43.177172 IP (tos 0x0, ttl 20, id 0, offset 0, flags [none], proto 
UDP (17), length 576) 0.0.0.0.bootpc > 255.255.255.255.bootps: 
BOOTP/DHCP, Request from 00:30:48:5e:55:2c (oui Unknown), length 548, 
xid 0x495e552c, secs 4, Flags [Broadcast] (0x8000)
      Client-Ethernet-Address 00:30:48:5e:55:2c (oui Unknown) [|bootp]
19:03:43.177675 IP (tos 0x10, ttl 64, id 0, offset 0, flags [none], 
proto UDP (17), length 328) 192.168.4.1.bootps > 255.255.255.255.bootpc: 
BOOTP/DHCP, Reply, length 300, xid 0x495e552c, secs 4, Flags [Broadcast] 
(0x8000)
      Your-IP 192.168.4.52
      Server-IP 192.168.4.1
      Client-Ethernet-Address 00:30:48:5e:55:2c (oui Unknown) [|bootp]
19:03:47.144381 IP (tos 0x0, ttl 20, id 1, offset 0, flags [none], proto 
UDP (17), length 576) 0.0.0.0.bootpc > 255.255.255.255.bootps: 
BOOTP/DHCP, Request from 00:30:48:5e:55:2c (oui Unknown), length 548, 
xid 0x495e552c, secs 4, Flags [Broadcast] (0x8000)
      Client-Ethernet-Address 00:30:48:5e:55:2c (oui Unknown) [|bootp]
19:03:47.152693 IP (tos 0x10, ttl 64, id 0, offset 0, flags [none], 
proto UDP (17), length 328) 192.168.4.1.bootps > 255.255.255.255.bootpc: 
BOOTP/DHCP, Reply, length 300, xid 0x495e552c, secs 4, Flags [Broadcast] 
(0x8000)
      Your-IP 192.168.4.52
      Server-IP 192.168.4.1
      Client-Ethernet-Address 00:30:48:5e:55:2c (oui Unknown) [|bootp]
19:03:47.153468 arp who-has 192.168.4.1 tell 192.168.4.52
19:03:47.153481 arp reply 192.168.4.1 is-at 00:0c:29:99:f1:93 (oui Unknown)
19:03:47.153623 IP (tos 0x0, ttl 20, id 2, offset 0, flags [none], proto 
UDP (17), length 52) 192.168.4.52.2070 > 192.168.4.1.tftp: [udp sum ok]  
24 RRQ "pxegrub" octet tsize 0
19:03:47.155292 IP (tos 0x0, ttl 64, id 27095, offset 0, flags [DF], 
proto UDP (17), length 41) 192.168.4.1.42402 > 192.168.4.52.2070: [bad 
udp cksum 8098!] UDP, length 13
19:03:47.155437 IP (tos 0x0, ttl 20, id 3, offset 0, flags [none], proto 
UDP (17), length 45) 192.168.4.52.2070 > 192.168.4.1.42402: [udp sum ok] 
UDP, length 17
19:03:47.155639 IP (tos 0x0, ttl 20, id 4, offset 0, flags [none], proto 
UDP (17), length 57) 192.168.4.52.2071 > 192.168.4.1.tftp: [udp sum ok]  
29 RRQ "pxegrub" octet blksize 1456
19:03:47.158053 IP (tos 0x0, ttl 64, id 27095, offset 0, flags [DF], 
proto UDP (17), length 43) 192.168.4.1.47107 > 192.168.4.52.2071: [bad 
udp cksum a629!] UDP, length 15
19:03:47.158284 IP (tos 0x0, ttl 20, id 5, offset 0, flags [none], proto 
UDP (17), length 32) 192.168.4.52.2071 > 192.168.4.1.47107: [udp sum ok] 
UDP, length 4
19:03:47.158511 IP (tos 0x0, ttl 64, id 27096, offset 0, flags [DF], 
proto UDP (17), length 1056) 192.168.4.1.47107 > 192.168.4.52.2071: UDP, 
length 1028
19:03:47.158764 IP (tos 0x0, ttl 20, id 6, offset 0, flags [none], proto 
UDP (17), length 32) 192.168.4.52.2071 > 192.168.4.1.47107: [udp sum ok] 
UDP, length 4
19:03:52.151890 arp who-has 192.168.4.52 tell 192.168.4.1
19:03:53.150933 arp who-has 192.168.4.52 tell 192.168.4.1
19:03:54.151439 arp who-has 192.168.4.52 tell 192.168.4.1


The PXE client at this point is just sitting there doing nothing. Does 
this look familiar to anyone? Not sure if the bad checksums have 
anything to do with it. It might be worth nothing that the PXE server is 
a virtual machine bridged to a NIC on the host.


