Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIhRI-0003MH-95
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2009 06:44:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIhRF-0003Jj-VA
	for grub-devel@gnu.org; Thu, 10 Dec 2009 06:44:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIhRB-0003GA-1n
	for grub-devel@gnu.org; Thu, 10 Dec 2009 06:44:05 -0500
Received: from [199.232.76.173] (port=58079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIhRA-0003Fo-NL
	for grub-devel@gnu.org; Thu, 10 Dec 2009 06:44:00 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:45365)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NIhRA-000819-D2
	for grub-devel@gnu.org; Thu, 10 Dec 2009 06:44:00 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBABhvv3019293
	for <grub-devel@gnu.org>; Thu, 10 Dec 2009 03:43:58 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_2+h5q99qGcPSOJhwkelyMw)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KUF00E00PX55Z00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	10 Dec 2009 03:43:57 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KUF00ANBPX9ND10@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 10 Dec 2009 03:43:57 -0800 (PST)
Date: Thu, 10 Dec 2009 03:43:55 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <d019d53c0912092315w61ae25c1xc48fda0fa57e444@mail.gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912100343480.1811@oretfbsg.Jrfg.Fha.PBZ>
References: <20091206131026.GA24598@thorin>
	<20091206.172252.144134315.davem@davemloft.net>
	<20091207140516.GE5895@thorin>
	<20091207.115033.240951842.davem@davemloft.net>
	<20091207202339.GA10277@thorin> <4B1D7267.3080301@gmail.com>
	<20091209214516.GE7093@thorin>
	<d019d53c0912092315w61ae25c1xc48fda0fa57e444@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Broken common.rmk change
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
X-List-Received-Date: Thu, 10 Dec 2009 11:44:06 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_2+h5q99qGcPSOJhwkelyMw)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id nBABhvv3019293


  That was my intent, yes.

  --S

Quoting BVK Chaitanya, who wrote the following on Thu, 10 Dec 2009:

> On Thu, Dec 10, 2009 at 3:15 AM, Robert Millan <rmh@aybabtu.com> wrote:
>> On Mon, Dec 07, 2009 at 10:23:51PM +0100, Vladimir '=CF=86-coder/phcod=
er' Serbinenko wrote:
>>> Seth proposed a hinting technique:
>>> search --fs_uuid ... -s root --hint hd0,1
>>> then hd0,1 will be checked first and only on failure it will revert t=
o
>>> scanning
>
>
> I assume, this --hint argument can be given multiple times, and while
> searching their order is followed ???
>
>
>
> regards,
> --=20
> bvk.chaitanya
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_2+h5q99qGcPSOJhwkelyMw)--


