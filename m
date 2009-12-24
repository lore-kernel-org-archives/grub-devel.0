Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNeit-00028R-Lm
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 22:50:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNeis-00026X-JR
	for grub-devel@gnu.org; Wed, 23 Dec 2009 22:50:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNein-0001y3-JW
	for grub-devel@gnu.org; Wed, 23 Dec 2009 22:50:45 -0500
Received: from [199.232.76.173] (port=58886 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNein-0001xv-DF
	for grub-devel@gnu.org; Wed, 23 Dec 2009 22:50:41 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:44065)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNein-0002je-4p
	for grub-devel@gnu.org; Wed, 23 Dec 2009 22:50:41 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBO3ocf2023779
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 19:50:39 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_CLUW+Sitt6RCyEXbzBpFqw)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV500G0014XM100@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	23 Dec 2009 19:50:38 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV500DIS1CEDNF0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 19:50:38 -0800 (PST)
Date: Wed, 23 Dec 2009 19:50:25 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B32E106.60608@labri.fr>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912231948450.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B32821F.6050607@labri.fr>
	<alpine.GSO.2.00.0912231416110.12423@oretfbsg.Jrfg.Fha.PBZ>
	<4B32CA68.6090404@labri.fr>
	<alpine.GSO.2.00.0912231806450.12423@oretfbsg.Jrfg.Fha.PBZ>
	<4B32E106.60608@labri.fr>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Non-static variables and nested function pointers [bug #28392]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Dec 2009 03:50:46 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_CLUW+Sitt6RCyEXbzBpFqw)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nBO3ocf2023779



Quoting Gr=E9goire Sutre, who wrote the following on Thu, 24 Dec 2009:

> Seth Goldberg wrote:
>
>>  Exactly -- the presence of the execstack attribute in the segment is=20
>> merely a request -- the kernel is free to discard it, and many OSes do=
, as=20
>> you've found :).
>
> The problem is more complex: I tried a simple example with a pointer to=
 a=20
> nested function, and it runs without any segfault on NetBSD/i386.
> This would suggest that, by default, the stack is executable -- at leas=
t if=20
> trampolines are used?

  It depends how the page tables are configured on that kernel -- if the =
NX bit=20
isn't being set in page table entries on that platform, then the hardware=
=20
support for execute-protection isn't enabled and you won't get any faults.

  --S

--Boundary_(ID_CLUW+Sitt6RCyEXbzBpFqw)--


