Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MyKGB-0002ZM-Tp
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MyKGA-0002XL-3A
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MyKG5-0002RX-81
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:25 -0400
Received: from [199.232.76.173] (port=57180 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MyKG4-0002RO-Vj
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:21 -0400
Received: from mx20.gnu.org ([199.232.41.8]:56239)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Seth.Goldberg@Sun.COM>)
	id 1MyKG4-00051u-A8
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:20 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MyKG0-0007ci-Rw
	for grub-devel@gnu.org; Thu, 15 Oct 2009 02:56:17 -0400
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9F6uFJO004573
	for <grub-devel@gnu.org>; Wed, 14 Oct 2009 23:56:15 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_xrDnk0LymQciWYCgfl2y5A)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRJ00E00N316500@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Wed,
	14 Oct 2009 23:56:15 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRJ002G2N9QDH50@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Wed, 14 Oct 2009 23:56:15 -0700 (PDT)
Date: Wed, 14 Oct 2009 23:53:05 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <op.u1txcyegdqmfw5@woodstock>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910142351390.10234@oretfbsg.Jrfg.Fha.PBZ>
References: <op.u1txcyegdqmfw5@woodstock>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Thu, 15 Oct 2009 06:56:26 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_xrDnk0LymQciWYCgfl2y5A)
Content-type: TEXT/PLAIN; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id n9F6uFJO004573

Hi,

   That's actually not sufficient -- we need the entire DHCPACK to be pas=
sed=20
(somehow) to the loading kernel.  I've discussed this a bit with phcoder,=
 and=20
he suggested adding another member to the multiboot structure off of whic=
h we=20
can hang the DHCPACK packet.  The environment variables may also have val=
ue,=20
for other OSes that don't use multiboot.

  --S

Quoting Ale=C5=A1 Kapica, who wrote the following on Thu, 15 Oct 2009:

> Could I ask you for apply patch from attachment on pxecmd.c in grub2, p=
lease?=20
> It's adding an option -s to the command pxe, which do make possible set=
 IP=20
> addresses of the server and the client machine, got from PXE, among gru=
b2=20
> enviroment variables.
> DHCP gives IP according to MAC address, and we use it to identify the c=
lient=20
> station by IP address.
>
> Thanks a lot, with regards Ale=C5=A1 Kapica
>
> --=20
> Using Opera's revolutionary e-mail client: http://www.opera.com/mail/

--Boundary_(ID_xrDnk0LymQciWYCgfl2y5A)--


