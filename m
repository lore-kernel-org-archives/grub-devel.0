Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrI74-0002JB-Kd
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 17:13:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrI73-0002HI-0Y
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:13:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrI6y-0002BT-2X
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:13:56 -0400
Received: from [199.232.76.173] (port=38927 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrI6x-0002BF-Qj
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:13:51 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:38506)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MrI6x-00025i-EN
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:13:51 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n8PLDnkP028128
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 14:13:49 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KQJ00900PMO6H00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Fri,
	25 Sep 2009 14:13:49 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KQJ00LOJPMY09G0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Fri, 25 Sep 2009 14:13:46 -0700 (PDT)
Date: Fri, 25 Sep 2009 14:10:53 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0909251410330.1162@oretfbsg.Jrfg.Fha.PBZ>
References: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: 16bit x86 assembler/disassembler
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
X-List-Received-Date: Fri, 25 Sep 2009 21:13:57 -0000

Hi,

   gas supports 16-bit code with .code16 directives.  What are you trying to 
do?

   --S

Quoting James Courtier-Dutton, who wrote the following on Fri, 25 Sep 2009:

> Hi,
>
> Where is a 16bit x86 assembler/disassembler
>
> I am assuming that one is using one for grub.
> Does it do C to 16bit x86 code?
>
> Kind Regards
>
> James
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


