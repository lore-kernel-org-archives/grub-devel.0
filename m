Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNZWM-0003To-LI
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 17:17:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNZWK-0003Sy-LF
	for grub-devel@gnu.org; Wed, 23 Dec 2009 17:17:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNZWF-0003OS-Iv
	for grub-devel@gnu.org; Wed, 23 Dec 2009 17:17:28 -0500
Received: from [199.232.76.173] (port=53768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNZWF-0003OL-Dl
	for grub-devel@gnu.org; Wed, 23 Dec 2009 17:17:23 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:34378)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNZWF-0007KX-1f
	for grub-devel@gnu.org; Wed, 23 Dec 2009 17:17:23 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBNMHKX5007080
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 14:17:21 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_xYuuIzP5sxGLQysHWE43BA)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV400200LRETO00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	23 Dec 2009 14:17:20 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV400HPHLWWNR30@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 14:17:20 -0800 (PST)
Date: Wed, 23 Dec 2009 14:17:06 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B32821F.6050607@labri.fr>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912231416110.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B32821F.6050607@labri.fr>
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
X-List-Received-Date: Wed, 23 Dec 2009 22:17:29 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_xYuuIzP5sxGLQysHWE43BA)
Content-type: TEXT/PLAIN; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nBNMHKX5007080

Hi,

   Your problem is probably lack of executable stack support, or at least=
 you=20
haven't linked your application with a linker mapfile that specifies an=20
executable stack -- the callbacks require the use of trampolines to acces=
s=20
local variables, which require an executable stack.

  --S

Quoting Gr=E9goire Sutre, who wrote the following on Wed, 23 Dec 2009:

> Hi,
>
> I am trying to add NetBSD specific code to util/hostdisk.c in order to =
make=20
> grub-probe work.  This part is almost finished.  However, I had a hard =
time=20
> dealing with segfaults in callbacks (hook function pointers) in a numbe=
r of=20
> places of the vanilla code.  Actually, I get segfaults in grub-probe wi=
th the=20
> vanilla trunk code (see bug report #28392).  This is on NetBSD 5.0 i386.
>
> In the end, these segfaults were fixed by making sure that all variable=
s=20
> accessed by pointers to nested functions are declared static.  I attach=
 a=20
> patch that fixes these segfaults on my NetBSD box (this patch is also=20
> included in the bug report).
>
> However, I am not a C expert, and I must be missing something as the co=
de=20
> (obviously) works well on other systems.
>
> Thanks for your help,
>
> Gr=E9goire
>

--Boundary_(ID_xYuuIzP5sxGLQysHWE43BA)--


