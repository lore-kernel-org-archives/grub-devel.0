Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQ0Nw-000354-2f
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 10:50:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQ0Nt-00033c-SJ
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:50:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQ0No-0002yL-C1
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:50:32 -0400
Received: from [199.232.76.173] (port=56872 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQ0No-0002yB-5x
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:50:28 -0400
Received: from c60.cesmail.net ([216.154.195.49]:59335)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MQ0Nn-00043m-KO
	for grub-devel@gnu.org; Sun, 12 Jul 2009 10:50:27 -0400
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 12 Jul 2009 10:50:26 -0400
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 12 Jul 2009
	10:51:04 -0400
Message-ID: <20090712105104.r3t0ipb5lw0g84o4-cebfxv@webmail.spamcop.net>
Date: Sun, 12 Jul 2009 10:51:04 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090707135023.GS4727@const.eduroam-ext.univ-nantes.prive>
	<20090710172248.GD17114@thorin>
	<20090710174321.GB5471@const.bordeaux.inria.fr>
	<20090710181346.GB7291@const.famille.thibault.fr>
In-Reply-To: <20090710181346.GB7291@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub & accessibility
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
X-List-Received-Date: Sun, 12 Jul 2009 14:50:34 -0000

Quoting Samuel Thibault <samuel.thibault@ens-lyon.org>:

> (sorry phcoder for the duplication)
>
> Robert Millan, le Fri 10 Jul 2009 19:22:48 +0200, a =E9crit :
>> We've made some exceptions, but in general, we'd like to keep the GRUB
>> codebase made entirely of FSF-copyrighted code, or at least code we
>> have disclaimers for.
>>
>> OTOH, we don't want to discard valuable work that wasn't written  =20
>> specifically
>> for GRUB.  Perhaps Marco or Okuji will allow an exception for this case.
>
> The thing is that it would be sad to re-implement these drivers, as
> getting hardware to make sure they work is hard.

One of the main advantages of Free Software is that it allows code =20
sharing.  For a GNU project to reject accessibility code solely =20
because it's copyrighted by others would be a very bad move from the =20
PR perspective.  I can easily imagine stories badmouthing FSF and =20
GPLv3 over the issue.  Someone or something hurting disabled people is =20
the kind of story journalists like.

It would still be legal for another entity to take the GRUB code and =20
combine it with the accessibility code, but it would be an unnecessary =20
fork.

--=20
Regards,
Pavel Roskin


