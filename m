Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbhGs-0005Xi-J9
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:51:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbhGq-0005T9-Ls
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:51:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbhGl-0005JT-K8
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:51:35 -0400
Received: from [199.232.76.173] (port=47648 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbhGl-0005Iy-Cn
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:51:31 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:63442)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MbhGk-0000eH-UC
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:51:31 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n7DKpP7k014125
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 13:51:29 -0700 (PDT)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_33jlSocLS4dh/yHnKxXXcw)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KOC00A001DPUR00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	13 Aug 2009 13:51:25 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KOC00EAH1XKW530@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 13 Aug 2009 13:51:20 -0700 (PDT)
Date: Thu, 13 Aug 2009 13:49:40 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20090813203736.GH22130@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0908131348310.135434@oretfbsg.Jrfg.Fha.PBZ>
References: <d7ead6de0908110633s234ba1a1s3be4cb9adc5b5af2@mail.gmail.com>
	<20090812003800.GC8561@thorin>
	<d7ead6de0908120552g3610bb25j7b0490323b607159@mail.gmail.com>
	<20090813203736.GH22130@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [RFT,PATCH] Move embedding to appropriate partmap files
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
X-List-Received-Date: Thu, 13 Aug 2009 20:51:37 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_33jlSocLS4dh/yHnKxXXcw)
Content-type: TEXT/PLAIN; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id n7DKpP7k014125

Hi,

>>> Can this go in util/i386/pc/ instead? =C2=A0This is basicaly ad-hoc c=
ode and
>>> doesn't seem very meaningful in generic partmap/*.c.
>> We may want to embed more in the future. Actually I think it's not
>> ad-hoc. Basically partition map defines a function which gives back
>> the sectors available for embedding.
>
> Is embedding useful elsewhere?

   Yes!  Solaris currently embeds the legacy GRUB stage2 loader in a=20
non-filesystem slice within the Solaris partition (and we put stage1 in t=
he=20
PBR, which allows us to play nicely with Linux distributions who like to =
jam=20
their boot loaders in the MBR).

  --S

--Boundary_(ID_33jlSocLS4dh/yHnKxXXcw)--


