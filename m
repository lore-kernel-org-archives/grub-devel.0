Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyW4M-0000Ov-Hb
	for mharc-grub-devel@gnu.org; Fri, 07 Nov 2008 13:28:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyW4K-0000OL-VG
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:28:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyW4I-0000NT-Gc
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:28:27 -0500
Received: from [199.232.76.173] (port=44138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyW4I-0000NP-DP
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:28:26 -0500
Received: from gateway16.websitewelcome.com ([69.56.206.4]:58026)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KyW4H-0008Mx-W3
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:28:26 -0500
Received: (qmail 30218 invoked from network); 7 Nov 2008 18:40:41 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway16.websitewelcome.com with SMTP; 7 Nov 2008 18:40:41 -0000
Received: from spk.venturedesignservices.com ([65.61.115.34]:3948
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>)
	id 1KyW4B-0005aC-8G; Fri, 07 Nov 2008 12:28:19 -0600
Date: Fri, 7 Nov 2008 10:26:37 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081107102637.4bfc29c9@gibibit.com>
In-Reply-To: <cone.1226080890.188194.4079.1000@toolshiner.phx1.kidfixit.com>
References: <cone.1226080890.188194.4079.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: Claws Mail 3.6.1 (GTK+ 2.14.4; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/exg/LV=j/HiQwa936yJ+qc/";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: joey+lists@kidfixit.com
Subject: Re: perceived bug: no serial/vga simuldisplay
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
X-List-Received-Date: Fri, 07 Nov 2008 18:28:29 -0000

--Sig_/exg/LV=j/HiQwa936yJ+qc/
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Fri, 07 Nov 2008 11:01:30 -0700
Joey Korkames <joey+lists@kidfixit.com> wrote:

> When migrating my Grub1 pxegrub setup to grub2 for testing, some of
> the new quirks in the serial system have bothered me...
>=20
> Unlike Grub Legacy, where I can specifiy=20
> the serial console, and have the menu simul-displayed on both vga and
> serial (if port actually exists); Grub2 can't simul-display.

I wonder if Robert Millan's 'Terminal split' patch will allow this.  He
plans, I think, to support having both AT keyboard + USB keyboard
input, so I think that supporting serial in/out and keyboard/VGA in/out
should be a similar situation.

I'll let Robert chime in on this.

Regards,
Colin

--Sig_/exg/LV=j/HiQwa936yJ+qc/
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkkUiGEACgkQokx8fzcGbYcJ8QCglaBBWCILs2lnesuNNkEpYeck
4jwAn2Cc1hAhu1/lZL+vdEex1VSvRTnS
=LPZj
-----END PGP SIGNATURE-----

--Sig_/exg/LV=j/HiQwa936yJ+qc/--


