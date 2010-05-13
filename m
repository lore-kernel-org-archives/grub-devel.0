Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCOyL-0003nF-BW
	for mharc-grub-devel@gnu.org; Wed, 12 May 2010 23:20:29 -0400
Received: from [140.186.70.92] (port=36326 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCOyF-00034h-32
	for grub-devel@gnu.org; Wed, 12 May 2010 23:20:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1OCML6-0006xk-U6
	for grub-devel@gnu.org; Wed, 12 May 2010 20:31:50 -0400
Received: from gateway06.websitewelcome.com ([67.18.1.11]:54973)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1OCML6-0006xW-P2
	for grub-devel@gnu.org; Wed, 12 May 2010 20:31:48 -0400
Received: (qmail 5696 invoked from network); 13 May 2010 00:36:18 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway06.websitewelcome.com with SMTP; 13 May 2010 00:36:18 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type;
	b=f20rKJ67XRe0oQrltkM0n6sPlAh7TyGn/m2Gk1WbG2kwzW3+dWghodJgCcETrCjfHNExKe6a65M59blnbonL/ve/6qMTB2YWgA1n5+eQGplrw3ARRXkMtSnY3yPfp8JK;
Received: from spk.venturedesignservices.com ([65.61.115.34]:13416 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>)
	id 1OCMKv-0006RU-VI; Wed, 12 May 2010 19:31:38 -0500
Date: Wed, 12 May 2010 17:31:42 -0700
From: Colin D Bennett <colin@gibibit.com>
To: Vladimir =?UTF-8?B?J8+GLWNvZGVyL3BoY29kZXIn?= Serbinenko
	<phcoder@gmail.com>
Message-ID: <20100512173142.4d09fbdd@svelte>
In-Reply-To: <4BEB3AB8.4010408@gmail.com>
References: <4BEB3AB8.4010408@gmail.com>
X-Mailer: Claws Mail 3.7.4 (GTK+ 2.20.0; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/bA/2oQ2.kkf0R/3xrSe6fGT";
	protocol="application/pgp-signature"
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Theme format documentation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 13 May 2010 03:20:26 -0000

--Sig_/bA/2oQ2.kkf0R/3xrSe6fGT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 13 May 2010 01:33:12 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> wrote:

> Hello, Collin. I would like to incorporate theme format manual into
> grub.texi. I would like to take http://grub.gibibit.com/Theme_format
> as a base and adjust it. Did you write it yourself. Can we assume
> that it's under your contributor agreement?

Yes, I wrote it myself (as you might guess from the line that says
=E2=80=9CAuthor: Colin D. Bennett <colin@gibibit.com>=E2=80=9D.  ;-)  And y=
es, it is
covered under my contributor agreement.

> Was it written in html or
> converted to it from another format? If later may I have the original?

The theme format document is natively written in reStructuredText (rST),
a lightweight markup that is really pleasant to read and write in plain
text.  I think it should be easy to convert it to Texinfo.

The rST source for the document is at
<http://grub.gibibit.com/Theme_format.txt>.

(Conveniently, the GRUB wiki supports rST markup using "#FORMAT rst" at
the beginning of the page.  That made it possible for me to simply
paste my original document in rST format into the ThemeFormat wiki page
<http://grub.enbug.org/ThemeFormat>.)

Regards,
Colin

--Sig_/bA/2oQ2.kkf0R/3xrSe6fGT
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iEYEARECAAYFAkvrSG4ACgkQokx8fzcGbYcpGwCfQvLXg5K/pWjzeU5kfc9ZRoNt
zi8AoJQQmPXKS55vtyfYmyTtIIZHKuyS
=RwDn
-----END PGP SIGNATURE-----

--Sig_/bA/2oQ2.kkf0R/3xrSe6fGT--

