Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVZKs-0006rs-LC
	for mharc-grub-devel@gnu.org; Thu, 14 Jan 2010 18:42:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVZKr-0006r9-EL
	for grub-devel@gnu.org; Thu, 14 Jan 2010 18:42:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVZKm-0006oc-HR
	for grub-devel@gnu.org; Thu, 14 Jan 2010 18:42:41 -0500
Received: from [199.232.76.173] (port=34439 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVZKm-0006oV-Bn
	for grub-devel@gnu.org; Thu, 14 Jan 2010 18:42:36 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:50378)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NVZKl-00071i-Nf
	for grub-devel@gnu.org; Thu, 14 Jan 2010 18:42:36 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o0ENgXnw007527
	for <grub-devel@gnu.org>; Thu, 14 Jan 2010 15:42:33 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_AaRaFNvh4DY3ZIyFZXRCbw)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KW900400G8DHL00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	14 Jan 2010 15:42:33 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KW9008WVGITFVE0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 14 Jan 2010 15:42:29 -0800 (PST)
Date: Thu, 14 Jan 2010 15:41:58 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B4FA7BD.2030403@labri.fr>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1001141541350.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B4F4C05.8070003@gmail.com>
	<B8990809-FB7C-46AF-9398-059301C98EE8@sun.com>
	<4B4FA7BD.2030403@labri.fr>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [multiboot] command-line format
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
X-List-Received-Date: Thu, 14 Jan 2010 23:42:41 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_AaRaFNvh4DY3ZIyFZXRCbw)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id o0ENgXnw007527



Quoting Gr=C3=A9goire Sutre, who wrote the following on Fri, 15 Jan 2010:

> Seth Goldberg wrote:
>
>>   Solaris uses the first argument (and it is essential to the kernel=20
>> loading process actually).
>
> That's good to know, thanks.  So the list of multiboot-compliant kernel=
s that=20
> (are known to) assume a GRUB Legacy command-line format becomes: Xen,=20
> Solaris, NetBSD.
>
> Does anybody know how Linux works with respect to this?

  Linux doesn't use multiboot -- it has its own convention for passing=20
information between the boot loader and the kernel.

  --S

--Boundary_(ID_AaRaFNvh4DY3ZIyFZXRCbw)--


