Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXOtO-0006Rn-Bw
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 19:57:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXOtL-0006Pp-RD
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:57:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXOtG-0006Lc-JR
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:57:51 -0500
Received: from [199.232.76.173] (port=51492 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXOtG-0006LF-BD
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:57:46 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:54396)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NXOtF-00029L-QO
	for grub-devel@gnu.org; Tue, 19 Jan 2010 19:57:46 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	o0K0vh7L002243
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 16:57:43 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_1HbmZTBZ25EJ2+nqmVOWAA)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KWI00100T9OG500@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Tue,
	19 Jan 2010 16:57:43 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KWI00IZITC77080@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Tue, 19 Jan 2010 16:57:43 -0800 (PST)
Date: Tue, 19 Jan 2010 16:57:07 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20100119224305.GF8599@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.1001191656370.1606@oretfbsg.Jrfg.Fha.PBZ>
References: <4B4F2EE2.6090405@gmail.com> <4B4F332A.6020504@gmail.com>
	<4B4F6A01.6090605@gmail.com> <20100119224305.GF8599@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [multiboot] abstractmbi, modules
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
X-List-Received-Date: Wed, 20 Jan 2010 00:57:52 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_1HbmZTBZ25EJ2+nqmVOWAA)
Content-type: TEXT/PLAIN; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id o0K0vh7L002243

Hi,

   The latest version of Solaris xVM (based on Xen 3.4) is bootable from =
GRUB2,=20
so that confirms that the bug was fixed in 3.4, so please give that a try.

  --S

Quoting Robert Millan, who wrote the following on Tue, 19 Jan 2010:

> On Thu, Jan 14, 2010 at 08:01:21PM +0100, Gr=C3=A9goire Sutre wrote:
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>>> It's known problem: xen makes inappropriate assumptions about mbi pla=
cement
>>
>> I'm wondering why it works with the NetBSD boot-loader.  What are thes=
e
>> assumptions?
>
> Loader in GRUB 2 tends to put MBI and associated structures right after
> payload code (unlike GRUB Legacy which uses a fixed location below 1 Mi=
B).
>
> --=20
> Robert Millan
>
>  "Be the change you want to see in the world" -- Gandhi
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_1HbmZTBZ25EJ2+nqmVOWAA)--


