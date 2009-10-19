Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MzyqH-0000FC-V3
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2009 16:28:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MzyqG-0000EG-0Z
	for grub-devel@gnu.org; Mon, 19 Oct 2009 16:28:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MzyqA-0000Bb-Ag
	for grub-devel@gnu.org; Mon, 19 Oct 2009 16:28:30 -0400
Received: from [199.232.76.173] (port=49581 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MzyqA-0000BY-5q
	for grub-devel@gnu.org; Mon, 19 Oct 2009 16:28:26 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:39732)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MzyOk-0000ab-Hs
	for grub-devel@gnu.org; Mon, 19 Oct 2009 16:00:07 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9JJxqQY002791
	for <grub-devel@gnu.org>; Mon, 19 Oct 2009 12:59:52 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRS008001Y6ZL00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Mon,
	19 Oct 2009 12:59:52 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRS0018Y27RCC40@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Mon, 19 Oct 2009 12:59:52 -0700 (PDT)
Date: Mon, 19 Oct 2009 12:59:46 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <b1ebdcad0910190748l7d1e95f9x650d0a251486e79@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910191257130.24370@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1v5gigbdqmfw5@woodstock> <4AD85FBB.6010507@gmail.com>
	<200910162012.47463.pisa@cmp.felk.cvut.cz>
	<b1ebdcad0910190748l7d1e95f9x650d0a251486e79@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Using network informations from PXE as grub2 enviroment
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
X-List-Received-Date: Mon, 19 Oct 2009 20:28:32 -0000

Hi,

   Solaris has adopted the following search path for configuration files:

  (1) DHCP Option 150
  (2) menu.lst.01<MACADDR> (i.e. menu.lst.01XXXXXXXXXXXX)
  (3) menu.lst.<BootFile> (where BootFile is the DHCP server-specified BootFile
      option)
  (4) menu.lst

  This has served use and our customers very well and it would be great if 
GRUB2 could adopt this scheme as well (I'm working on a patch).

  Thanks,
  --S

Quoting Brendan Trotter, who wrote the following on Tue, 20 Oct 2009:

> Hi,
>
> On Sat, Oct 17, 2009 at 4:42 AM, Pavel Pisa <pisa@cmp.felk.cvut.cz> wrote:
>> As for scalability, I agree, that use of single config file with checking
>> for each IP is horrible hack, but there is no problem to source
>> to another IP specific file (menu-xxx.xxx.xxx.xxx.lst) with separate
>> menu configuration when own IP is known and if file is not found
>> switch do default one.
>
>> So I strongly vote for a way to be able to use server IP provided
>> by DHCP/PXE.
>
> I vote for using the ethernet card's MAC address (which never changes)
> instead of whatever IP address the DHCP server felt like *dynamically*
> assigning...
>
> GRUB could (should?) download a configuration file from the TFTP
> server that's called "123456789ABC.cfg" or "123456789ABC/grub.cfg"
> (where "123456789ABC" is the ethernet card's MAC address) ; and if
> that's not found it should try something like "default.cfg".
>
> Putting the ethernet card's MAC address and the current IP address
> into an environment variable (e.g. for use in command line parameters)
> might be fun too.
>
> Note 1: the easiest way to find the ethernet card's MAC address and
> the computer's IP address is to use the "GET_CACHED_INFO" function
> (opcode 7), with the Packet type field set to 2 (DHCP ACK from
> server); because you need to use this function to find the IP address
> of the TFTP server anyway.
>
> Note 2: the name "your_ip" probably came from the PXE specification.
>
>
> Cheers,
>
> Brendan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


