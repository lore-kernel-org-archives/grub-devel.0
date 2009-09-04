Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjiMH-0004Mu-Fl
	for mharc-grub-devel@gnu.org; Fri, 04 Sep 2009 19:38:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjiMG-0004Mo-0B
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:38:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjiM9-0004LN-Bd
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:38:19 -0400
Received: from [199.232.76.173] (port=47032 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjiM9-0004LI-7B
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:38:13 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:38364)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MjiM8-0006PO-LA
	for grub-devel@gnu.org; Fri, 04 Sep 2009 19:38:12 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n84NbwaL025834
	for <grub-devel@gnu.org>; Fri, 4 Sep 2009 16:38:11 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KPH005000970I00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Fri,
	04 Sep 2009 16:37:58 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KPH008EL0BAXP60@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Fri, 04 Sep 2009 16:37:58 -0700 (PDT)
Date: Fri, 04 Sep 2009 16:35:39 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d7ead6de0909011050g7a57ccedh1ad457b7d9da41ab@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909011113380.499846@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
	<d7ead6de0909011050g7a57ccedh1ad457b7d9da41ab@mail.gmail.com>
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
X-List-Received-Date: Fri, 04 Sep 2009 23:38:20 -0000



> Remark 2: In case of EFI booter has to call EfiExitBootServices
> Another subject for discussion - if OS wants to make calls to EFI from
> protected mode it has to call set_virtual_address_map and for this it
> needs information about memory occupied by firmware do we add an
> additional pointer which contains an array of efi_memory_descriptors
> describing just the firmware or do we try to add this information to
> multiboot memory map?

   I think including the information in the multiboot memory map is fine as 
long as there's a flag added that specified that the memory is in use by EFI 
(if that cannot be done compatibly, a separate memory list is fine).

  --S


