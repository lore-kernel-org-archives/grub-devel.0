Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1eJT-0008Qy-So
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 06:57:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1eJR-0008PG-9h
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:57:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1eJM-0008Ks-In
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:57:33 -0400
Received: from [199.232.76.173] (port=53270 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1eJM-0008Kp-Fy
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:57:28 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:34415)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1N1eJL-0002I5-T5
	for grub-devel@gnu.org; Sat, 24 Oct 2009 06:57:28 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9OAvNEm013175
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 03:57:23 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KS000D00MBP5G00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Sat,
	24 Oct 2009 03:57:22 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KS00096HMFMHVE0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Sat, 24 Oct 2009 03:57:22 -0700 (PDT)
Date: Sat, 24 Oct 2009 03:57:13 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4AE2C0AB.1030905@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910240356110.668@oretfbsg.Jrfg.Fha.PBZ>
References: <4116f8730910220433ga7d2237q8a72589713c13d94@mail.gmail.com>
	<4AE0475F.2050107@gmail.com>
	<4116f8730910230653s5f7e2bfatb17668ce91716ec@mail.gmail.com>
	<4AE1C0E3.1090506@gmail.com>
	<4116f8730910240142l35f0c204t1c6d5dcb0ca7bcd6@mail.gmail.com>
	<4AE2C0AB.1030905@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Feature Request: 32-bit mem write and 'setpci -s' type command
 in menu.lst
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
X-List-Received-Date: Sat, 24 Oct 2009 10:57:34 -0000



Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Sat, 24...:

> Nando wrote:
>> Hi Vlad,
>>
>>    > able to do the equivalent of setpci by calculating the addresses
>>    > needing memory writes.
>>
>>     Except pciconf space
>>
>>
>> Are you saying that write_dword will not write to pciconf space?
> pciconf space on x86 is acessible through inw/outw and not through memory

  All modern systems equipped with PCI Express support memory-mapped config 
space access.  If we do implement a pciconf command, it should support 
accessing extended config space as well, via the MMCFG region (we'll need to 
look up the base address of such a region in the ACPI MCFG table).

  --S


