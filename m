Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyuAV-0007UP-Ge
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 17:16:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyuAU-0007UK-94
	for grub-devel@gnu.org; Fri, 16 Oct 2009 17:16:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyuAO-0007RE-IP
	for grub-devel@gnu.org; Fri, 16 Oct 2009 17:16:57 -0400
Received: from [199.232.76.173] (port=48304 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyuAO-0007Qw-CG
	for grub-devel@gnu.org; Fri, 16 Oct 2009 17:16:52 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:61210)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MyuAN-00075C-VN
	for grub-devel@gnu.org; Fri, 16 Oct 2009 17:16:52 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9GLGnwi008845
	for <grub-devel@gnu.org>; Fri, 16 Oct 2009 14:16:50 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRM00H00L409D00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	16 Oct 2009 14:16:49 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRM001IDLRVUS20@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 16 Oct 2009 14:16:43 -0700 (PDT)
Date: Fri, 16 Oct 2009 14:16:43 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4AD8E00A.6020503@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910161408370.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1v5gigbdqmfw5@woodstock> <4AD85FBB.6010507@gmail.com>
	<200910162012.47463.pisa@cmp.felk.cvut.cz>
	<alpine.GSO.2.00.0910161341560.10234@oretfbsg.Jrfg.Fha.PBZ>
	<4AD8E00A.6020503@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Using network informations from PXE as grub2	enviroment
	variables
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
X-List-Received-Date: Fri, 16 Oct 2009 21:16:58 -0000



Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Fri, 16...:

> Seth Goldberg wrote:
>> Hi,
>>
>> Quoting Pavel Pisa, who wrote the following on Fri, 16 Oct 2009:
>>
>>>>> Nobody can't use options 150 from DHCP, because GRUB2 don't have any
>>>>> driver for network adapters. Network task are done only through
>>>>> adapters PXE firmware. PXE passes informations only about IP
>>>>> addresses, but no DHCP options.
>>
>>   Not true -- all DHCP options are available by inspecting the cached
>> DHCPACK that is available from a call to PXE firmware.  This is a
>> stable interface and works quite well.  In fact, we enhanced the
>> Legacy GRUB we use in Solaris to pass the entire DHCPACK via the
>> multiboot structure (albeit in a non-standard way -- and I'd like to
>> rectify that by including the DHCPACK in the multiboot structure
>> explicitly) so it can be used by the kernel.
> Since you are familiar with networking and PXE could you make a
> multiboot amendment proposal? It has to be
> (a) expandable to new network interfaces (not only PXE), it includes the
> necessity of passing info pertatining to multiple adapters and a way to
> match this info to adapters (I think MAC is good for this)
> (b) possibility to add custom information, not only what is specified by
> DHCP standard. Vendor info encapsulation is perhaps a way. I'm not sure
> we'll ever need this but I would like to have this possibility if we
> ever need it

  We'll need a flag bit indicating the presence of network boot information. 
After that, define a field that's a pointer to a structure of the form:

struct netbootinfo {
 	int	type;	/* 0 = PXE; 1 = RARP/BOOTP */
 	void	*data;	/* Pointer to the boot-protocol-specific data */
 			/* In the PXE case, that's a DHCPACK frame; */
 			/* In the RARP/BOOTP case, it's a BOOTP reply */

 	struct netbootinfo *next;	/* Link to next netbootinfo structure */
};

   I know you don't like linked lists/pointers in the multiboot structure, so 
we can specify an array of these structures, but that's a bit inefficient (and 
embedding a union of types could waste even more space).

  --S


