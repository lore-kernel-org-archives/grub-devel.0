Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2Etk-0001OF-VM
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2009 22:01:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2Eti-0001NS-Vt
	for grub-devel@gnu.org; Sun, 25 Oct 2009 22:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2Ete-0001Kb-3y
	for grub-devel@gnu.org; Sun, 25 Oct 2009 22:01:26 -0400
Received: from [199.232.76.173] (port=59055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2Etd-0001KT-Pw
	for grub-devel@gnu.org; Sun, 25 Oct 2009 22:01:21 -0400
Received: from solo.fdn.fr ([80.67.169.19]:51394)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1N2Etd-0001y7-2B
	for grub-devel@gnu.org; Sun, 25 Oct 2009 22:01:21 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 999BE44211
	for <grub-devel@gnu.org>; Mon, 26 Oct 2009 03:01:19 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N2EtZ-0001X7-2Y
	for grub-devel@gnu.org; Mon, 26 Oct 2009 03:01:17 +0100
Date: Mon, 26 Oct 2009 03:01:16 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091026020116.GC4518@const.famille.thibault.fr>
References: <20091021181301.GA4419@const.famille.thibault.fr>
	<20091026014001.GA4518@const.famille.thibault.fr>
	<20091026014848.GA32685@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20091026014848.GA32685@thorin>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Mon, 26 Oct 2009 02:01:27 -0000

Robert Millan, le Mon 26 Oct 2009 02:48:48 +0100, a =E9crit :
> > @@ -73,7 +74,7 @@
> >  EOF
> >  prepare_grub_to_access_device ${GRUB_DEVICE} | sed -e "s/^/\t/"
> >  cat << EOF
> > -	multiboot ${kernel} root=3Ddevice:${GRUB_DEVICE}
> > +	multiboot ${kernel} root=3Ddevice:${mach_device}
>=20
> I think you missunderstand what GRUB_DEVICE is (not surprising, because=
 the
> variable name is quite misleading).

Ah, that's possible, is it actually DEVICE?  If so, then you can
probably skip that part of the patch indeed.

> Did you observe wrong entry generation in grub-mkconfig?

I didn't try that part of my patch as there are other things that
prevent grub2 from working from inside GNU/Hurd itself.

Samuel


