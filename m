Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbIyS-0003ua-3H
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 13:50:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbIyP-0003rF-5D
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:50:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbIyM-0003nl-GX
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:50:23 -0400
Received: from [199.232.76.173] (port=44250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbIyM-0003nS-7o
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:50:22 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:60926)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KbIyL-0000Z8-K6
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:50:22 -0400
Received: from [85.180.61.73] (e180061073.adsl.alicedsl.de [85.180.61.73])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KbIyK33ns-0006Fr; Thu, 04 Sep 2008 19:50:20 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48C01D0C.1000300@nic.fi>
References: <1220530928.4167.49.camel@fz.local>
	<1220536611.16992.1.camel@dv>  <48C01D0C.1000300@nic.fi>
Content-Type: text/plain; charset=UTF-8
Date: Thu, 04 Sep 2008 19:50:19 +0200
Message-Id: <1220550619.18782.33.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1/0MwnB5kD6Sy7uYN9Yo+3/g8dkU4Rif5QiT65
	XcQYMlUQYSadOR//EHx1QM/0b77IXfYuGatyuwJtp+ijYMWp2F
	KL4rjG3M3/4P0EuaDLAd5e5zp0UfcwG
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Thu, 04 Sep 2008 17:50:25 -0000

Am Donnerstag, den 04.09.2008, 20:38 +0300 schrieb Vesa J=C3=A4=C3=A4skel=
=C3=A4inen:
> > If you are going to rename it, please use a name starting with "grub",
> > not with "update".  Debian is free to provide a wrapper starting with
> > "update".
>=20
> How about grub-update-config ?

I have now read over the old thread, I was just too lazy first and it
was half a year old anyway.
Okuji suggested grub-update-config too.

Personally as a user I would still prefer update-grub* and even
install-grub
Because you are update'ing grub's config and installing grub
grub-mkdevicemap and grub-probe make sense that way
make device map for grub
probe for a grub device

Though yes for consistency everything grub-* would be better.
It's just like Robert already said on the old thread, Debian people know
it as update-grub from grub-legacy.

So there should be some update-grub wrapper/stub for a while, with a
hint that it's deprecated now.

For Debian it doestn't matter much how it gets changed, the problem is
more the change itself ;)
And I share Robert's opinion, that we (as in: the 2 active GRUB Debian
Maintainers) shouldn't diverge much from upstream (i.e. you ;) like it
was done on grub-legacy.

--=20
Felix Zielcke



