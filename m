Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KlnSH-0001cY-4W
	for mharc-grub-devel@gnu.org; Fri, 03 Oct 2008 12:24:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KlnSE-0001bw-PN
	for grub-devel@gnu.org; Fri, 03 Oct 2008 12:24:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KlnSC-0001ai-I5
	for grub-devel@gnu.org; Fri, 03 Oct 2008 12:24:34 -0400
Received: from [199.232.76.173] (port=39731 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KlnSC-0001aa-9b
	for grub-devel@gnu.org; Fri, 03 Oct 2008 12:24:32 -0400
Received: from gateway04.websitewelcome.com ([67.18.124.7]:45221)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KlnSB-0002Th-SP
	for grub-devel@gnu.org; Fri, 03 Oct 2008 12:24:32 -0400
Received: (qmail 18942 invoked from network); 3 Oct 2008 16:35:55 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway04.websitewelcome.com with SMTP; 3 Oct 2008 16:35:55 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:36440
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KlnS7-0001jn-IZ
	for grub-devel@gnu.org; Fri, 03 Oct 2008 11:24:27 -0500
Date: Fri, 3 Oct 2008 09:24:07 -0700
From: Colin D Bennett <colin@gibibit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081003092407.4298e3e9@gibibit.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/+M5cFoSw/H77oSpLLWu_849";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Status of GSoC patches for graphical menu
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
X-List-Received-Date: Fri, 03 Oct 2008 16:24:35 -0000

--Sig_/+M5cFoSw/H77oSpLLWu_849
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

I merged the updates to GRUB mainline into my working set of patches
and will provide updated versions of the patches yet to be committed to
mainline GRUB.

Here is the status of the patches I've sent so far:

--- ---------------------------------------  -----------
 #              Description                    Status
--- ---------------------------------------  -----------
#01 grub-mkrescue i386-pc multiple overlays  COMMITTED
#02 Minor tweak: Comment fix                 COMMITTED
#03 Menu viewer interface                    POSTED
#04 Multiple fallback entries                POSTED
#05 Menu entry class attribute               POSTED
#06 VBE optimization for BGR/BGRA            COMMITTED
#07 VBE double buffering                     POSTED
#08 vbeinfo enhancements                     COMMITTED
#09 Bitmap scaling                           POSTED
#10 new font engine                          POSTED
#11 font tools                               POSTED
#12 videotest enhancements                   POSTED
--- ---------------------------------------  -----------

Regards,
Colin

--Sig_/+M5cFoSw/H77oSpLLWu_849
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAkjmRysACgkQokx8fzcGbYcSPwCfWJov9iARgIQ9eTxVWqeFeN0s
2JgAnjntJifdihhN7I1vFd2BcVIwWyZT
=57m3
-----END PGP SIGNATURE-----

--Sig_/+M5cFoSw/H77oSpLLWu_849--


