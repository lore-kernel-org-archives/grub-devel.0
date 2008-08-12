Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSw1h-0005RK-F4
	for mharc-grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSw1f-0005PQ-EZ
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSw1d-0005NR-Mq
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:10 -0400
Received: from [199.232.76.173] (port=52138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSw1d-0005Mw-6q
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:09 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:52468)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KSw1c-0002cM-L0
	for grub-devel@gnu.org; Tue, 12 Aug 2008 11:43:09 -0400
Received: from [85.180.52.249] (e180052249.adsl.alicedsl.de [85.180.52.249])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KSw1b2AeP-0007A0; Tue, 12 Aug 2008 17:43:07 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48A1ADFE.8000404@nic.fi>
References: <1218555015.1604.6.camel@fz.local>  <48A1ADFE.8000404@nic.fi>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 12 Aug 2008 17:43:11 +0200
Message-Id: <1218555791.19045.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+mv+AukfiPIY0n8/QF4g1iid2QEyYW2NDsWSJ
	P14P7sBPi1SdQyrMiE4M/NQfkumGTmjGXX6MNivM2ly7xqerr7
	BbaT+8jXqmKh9njUB1YK5D+Ur0KDnQc
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Tue, 12 Aug 2008 15:43:11 -0000

Am Dienstag, den 12.08.2008, 18:36 +0300 schrieb Vesa J=C3=A4=C3=A4skel=C3=
=A4inen:
> Felix Zielcke wrote:
> > Here's now the patch Robert requested.
> > grub_print_error shouldn't use stdout for the utils.
>=20
> > +#ifdef GRUB_UTIL
> > +	fprintf (stderr, "error: %s\n");
> > +#else
> >          grub_printf ("error: %s\n", grub_errmsg);
> > +#endif
>=20
> There is at least bug here....

Just see my 2nd mail, I noticed this even before I saw yours.



