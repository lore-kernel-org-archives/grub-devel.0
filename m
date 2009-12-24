Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNd7U-0008L5-R6
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 21:08:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNd7T-0008Kl-IV
	for grub-devel@gnu.org; Wed, 23 Dec 2009 21:08:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNd7N-0008KH-Vq
	for grub-devel@gnu.org; Wed, 23 Dec 2009 21:08:02 -0500
Received: from [199.232.76.173] (port=42095 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNd7N-0008KE-RF
	for grub-devel@gnu.org; Wed, 23 Dec 2009 21:07:57 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:41752)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNd7N-0002mS-Br
	for grub-devel@gnu.org; Wed, 23 Dec 2009 21:07:57 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBO27rCt020519
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 18:07:53 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_MDG9GPcBJQhTiVb89k/p/A)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV400M00WC61I00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	23 Dec 2009 18:07:53 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV400DSMWL5DN30@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 18:07:53 -0800 (PST)
Date: Wed, 23 Dec 2009 18:07:39 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B32CA68.6090404@labri.fr>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912231806450.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B32821F.6050607@labri.fr>
	<alpine.GSO.2.00.0912231416110.12423@oretfbsg.Jrfg.Fha.PBZ>
	<4B32CA68.6090404@labri.fr>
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
X-List-Received-Date: Thu, 24 Dec 2009 02:08:03 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_MDG9GPcBJQhTiVb89k/p/A)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nBO27rCt020519



Quoting Gr=E9goire Sutre, who wrote the following on Thu, 24 Dec 2009:

> Seth Goldberg wrote:
>
>>   Your problem is probably lack of executable stack support, or at lea=
st=20
>> you haven't linked your application with a linker mapfile that specifi=
es an=20
>> executable stack -- the callbacks require the use of trampolines to ac=
cess=20
>> local variables, which require an executable stack.
>
> Thanks a lot for your answer ! That explains it :-)
>
> I tried linking with -Wl,-z,execstack, but with no success, even though=
=20
> readelf shows a new header with this option:
>
> Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Align
> GNU_STACK      0x000000 0x00000000 0x00000000 0x00000 0x00000 RWE 0x4
>
> But the problem may come from NetBSD's default policy of non-executable=
 stack=20
> on i386 (http://www.netbsd.org/docs/kernel/non-exec.html).

  Exactly -- the presence of the execstack attribute in the segment is me=
rely a=20
request -- the kernel is free to discard it, and many OSes do, as you've =
found=20
:).

  --S

--Boundary_(ID_MDG9GPcBJQhTiVb89k/p/A)--


