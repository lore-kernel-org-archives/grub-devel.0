Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKoq8-0004TN-Ur
	for mharc-grub-devel@gnu.org; Thu, 08 Jan 2009 01:58:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKoq6-0004TD-P1
	for grub-devel@gnu.org; Thu, 08 Jan 2009 01:57:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKoq5-0004T1-00
	for grub-devel@gnu.org; Thu, 08 Jan 2009 01:57:57 -0500
Received: from [199.232.76.173] (port=45134 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKoq4-0004Sy-QX
	for grub-devel@gnu.org; Thu, 08 Jan 2009 01:57:56 -0500
Received: from gateway15.websitewelcome.com ([70.85.130.11]:57670)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1LKoq4-0008N3-2K
	for grub-devel@gnu.org; Thu, 08 Jan 2009 01:57:56 -0500
Received: (qmail 14498 invoked from network); 8 Jan 2009 07:13:00 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway15.websitewelcome.com with SMTP; 8 Jan 2009 07:13:00 -0000
Received: from [67.185.177.95] (port=35471 helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1LKopr-0003ef-Cn; Thu, 08 Jan 2009 00:57:43 -0600
Date: Wed, 7 Jan 2009 22:57:43 -0800
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090107225743.7f699af7@gibibit.com>
In-Reply-To: <9f50a7a00901071856x316b300fx94351476a22dd6a6@mail.gmail.com>
References: <ca0f59980901060607w1a2bfbei4b4951ad594b57ad@mail.gmail.com>
	<49636827.8050303@nic.fi> <20090106090416.24e96e30@gibibit.com>
	<9f50a7a00901071856x316b300fx94351476a22dd6a6@mail.gmail.com>
X-Mailer: Claws Mail 3.7.0 (GTK+ 2.14.5; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/cr/wktQJ2hxT0jC4X+DwfDg";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: jerone@gmail.com
Subject: Re: [PATCH] Converter for the new font engine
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
X-List-Received-Date: Thu, 08 Jan 2009 06:57:59 -0000

--Sig_/cr/wktQJ2hxT0jC4X+DwfDg
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 7 Jan 2009 20:56:25 -0600
"Jerone Young" <jerone@gmail.com> wrote:

> Collin does your java converter need to stay in the repo now that
> grub-mkfont is there? Any benefits to it over grub-mkfont?

No, I don't think there is any reason to keep it if grub-mkfont has
been shown to work.  I haven't had a chance to test it myself yet.
There are no intrinsic benefits to the Java converter over the C
version.

Regards,
Colin

--Sig_/cr/wktQJ2hxT0jC4X+DwfDg
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkllo+0ACgkQokx8fzcGbYcMxQCcCq04ytMtgYqzPKyFenTSKil6
oMsAn2R5IIPBFK9G2qVeVPbMSmZxChFt
=7TvG
-----END PGP SIGNATURE-----

--Sig_/cr/wktQJ2hxT0jC4X+DwfDg--


