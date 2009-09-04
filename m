Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjiT3-0006No-SE
	for mharc-grub-devel@gnu.org; Fri, 04 Sep 2009 19:45:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjiT1-0006NZ-Qa
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:45:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjiSw-0006NN-El
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:45:18 -0400
Received: from [199.232.76.173] (port=46950 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjiSw-0006NK-8E
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:45:14 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:38621)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MjiSv-0007Oo-Ng
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:45:14 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n84Nj0JO026275
	for <grub-devel@gnu.org>; Fri, 4 Sep 2009 16:45:12 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPH005000970H00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	04 Sep 2009 16:45:00 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPH008TB0MXXP70@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 04 Sep 2009 16:44:57 -0700 (PDT)
Date: Fri, 04 Sep 2009 16:42:39 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909011106300.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [RFC] multiboot ammendment firmware info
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
X-List-Received-Date: Fri, 04 Sep 2009 23:45:19 -0000



Quoting Vladimir 'phcoder' Serbinenko, who wrote the following on Tue, 1...:

> Hello I propose to define following additional structures for multiboot:
> If flags[11] is set the field in addresses 88-95 contains an address
> of RSDT as defined in ACPI specification
> If flags[12] is set the field in addresses 96-103 contains an address
> of SMBIOS anchor as defined in DMI specification

  Do you want these as separate flags, or do you want to define 1 new flag to 
indicate addresses 88-95 contains a pointer to a linked list of firmware table 
structures, each describing a specific table and how to find it (I know you're 
not a fan of indirection here -- I'm thinking of conserving flag bits).


> If flags[13] is set 2 fields are defined on addresses 104-107 resp 108-116
> First field is firmware type
>0 - Unknown firmware or firmware unavailable. In this case only
>possible communication with firmware if any is possible only through
>multiboot information (e.g. vbe control pointer). Second field is in
>this case invalid
>1 - Coreboot. Does coreboot provides any services other than vbe to
>make distinguishing between Coreboot and no firmware wothy?
>2 - BIOS. 16-bit mode BIOS interrupts are available. Second field is invalid
>3 - 32-bit OFW. Second field contains OFW call handle
>4 - 64-bit OFW. Second field contains OFW call handle
>5 - 32-bit EFI. Second field contains pointer to EFI system table.
>6 - 64-bit EFI. Second field contains pointer to EFI system table.
>All other values are reserved for future expansion

   Looks good to me.

  --S



