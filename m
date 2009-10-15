Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyLAe-0005lJ-KA
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2009 03:54:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyLAb-0005js-I0
	for grub-devel@gnu.org; Thu, 15 Oct 2009 03:54:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyLAV-0005hE-GQ
	for grub-devel@gnu.org; Thu, 15 Oct 2009 03:54:44 -0400
Received: from [199.232.76.173] (port=42699 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyLAV-0005h8-5i
	for grub-devel@gnu.org; Thu, 15 Oct 2009 03:54:39 -0400
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:44505)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MyLAU-00059Q-DU
	for grub-devel@gnu.org; Thu, 15 Oct 2009 03:54:38 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9F7sY2J001776
	for <grub-devel@gnu.org>; Thu, 15 Oct 2009 00:54:34 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_qLnOtqiQO/rMXHzEMU8KCg)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRJ00200PU55J00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	15 Oct 2009 00:54:34 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRJ003RUPYXCN80@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 15 Oct 2009 00:54:34 -0700 (PDT)
Date: Thu, 15 Oct 2009 00:51:24 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <1255592280.3243.3.camel@fz.local>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910150050380.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1txcyegdqmfw5@woodstock>
	<alpine.GSO.2.00.0910142351390.10234@oretfbsg.Jrfg.Fha.PBZ>
	<1255592280.3243.3.camel@fz.local>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Patch for export IP addresses from PXE into grub2 enviroment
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
X-List-Received-Date: Thu, 15 Oct 2009 07:54:46 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_qLnOtqiQO/rMXHzEMU8KCg)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id n9F7sY2J001776



Quoting Felix Zielcke, who wrote the following on Thu, 15 Oct 2009:

> Am Mittwoch, den 14.10.2009, 23:53 -0700 schrieb Seth Goldberg:
>> Hi,
>>
>>    That's actually not sufficient -- we need the entire DHCPACK to be =
passed
>> (somehow) to the loading kernel.  I've discussed this a bit with phcod=
er, and
>> he suggested adding another member to the multiboot structure off of w=
hich we
>> can hang the DHCPACK packet.  The environment variables may also have =
value,
>> for other OSes that don't use multiboot.
>>
>>   --S
>>
>> Quoting Ale=C5=A1 Kapica, who wrote the following on Thu, 15 Oct 2009:
>>
>>> Could I ask you for apply patch from attachment on pxecmd.c in grub2,=
 please?
>>> It's adding an option -s to the command pxe, which do make possible s=
et IP
>>> addresses of the server and the client machine, got from PXE, among g=
rub2
>>> enviroment variables.
>>> DHCP gives IP according to MAC address, and we use it to identify the=
 client
>>> station by IP address.
>>>
>>> Thanks a lot, with regards Ale=C5=A1 Kapica
>>>
>
> Having the Client IP avaible inside grub.cfg might be useful for some.
> Then you could have one grub.cfg for all your machines and if one or a
> small number of it needs some special stuff, you could just check for
> the IP inside the grub.cfg. Then you don't need to use a seperate one
> for them.

  Please, no.  That's terribly non-scalable for a large number of clients=
=20
(enterprise deployments).  We definitely need a solution that includes th=
e=20
configuration file to use as a DHCP option.

  --S

--Boundary_(ID_qLnOtqiQO/rMXHzEMU8KCg)--


