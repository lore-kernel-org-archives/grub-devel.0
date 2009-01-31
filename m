Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTJyK-0001IP-N2
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2009 12:49:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTJyJ-0001Hh-82
	for grub-devel@gnu.org; Sat, 31 Jan 2009 12:49:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTJyG-0001E8-Gc
	for grub-devel@gnu.org; Sat, 31 Jan 2009 12:49:34 -0500
Received: from [199.232.76.173] (port=37813 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTJyG-0001E3-9b
	for grub-devel@gnu.org; Sat, 31 Jan 2009 12:49:32 -0500
Received: from gateway11.websitewelcome.com ([69.93.82.15]:43266)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LTJyF-0006f4-Ob
	for grub-devel@gnu.org; Sat, 31 Jan 2009 12:49:31 -0500
Received: (qmail 21928 invoked from network); 31 Jan 2009 18:08:50 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway11.websitewelcome.com with SMTP; 31 Jan 2009 18:08:50 -0000
Received: from [67.185.177.95] (port=54812 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1LTJy7-0005Lq-7V; Sat, 31 Jan 2009 11:49:23 -0600
Date: Sat, 31 Jan 2009 09:49:21 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090131094921.2f665aa2@gibibit.com>
In-Reply-To: <498417B7.7050207@nic.fi>
References: <20080830235254.7cc5ad80@gamma.lan> <48E891E4.1000507@nic.fi>
	<20081013093553.4f3e978e@gibibit.com> <498417B7.7050207@nic.fi>
X-Mailer: Claws Mail 3.7.0 (GTK+ 2.14.7; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/91h/Q=f8kfhhdmeLx2wMRfJ";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH] GSoC #05 Menu entry class attribute (v2)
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
X-List-Received-Date: Sat, 31 Jan 2009 17:49:35 -0000

--Sig_/91h/Q=f8kfhhdmeLx2wMRfJ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, 31 Jan 2009 11:19:51 +0200
Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:

> I combined your menu entry and menu viewer patches and committed them in
> with slight modifications. See if you are happy with it :)

Looks good.

> Oh. And btw. I think I am out of sync what is still missing. So let me
> know if you think there is something critical that needs to be there in
> order to integrate your gfxmenu.

There are a few features that are still needed:

- multiple fallback entries
- VBE double buffering
- bitmap scaling
- videotest enhancements (useful for testing, but also provides
  'grub_rect_t' type used by gfxmenu)

I just synchronized my patch stack with the latest GRUB (SVN trunk rev
1964).  I will post separately with these updated patches for
discussion and consideration.

> As you have now commit access please be free to consult list and commit
> small changes yourself.

OK.

Regards,
Colin

--Sig_/91h/Q=f8kfhhdmeLx2wMRfJ
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkmEjyQACgkQokx8fzcGbYduOACfQnxp39qKJJYMXG6RFLojimwB
Jy8An2QuS9NdSm2uo0yzzQXZHTCA4+YN
=2yKt
-----END PGP SIGNATURE-----

--Sig_/91h/Q=f8kfhhdmeLx2wMRfJ--


