Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S5Y9Q-0005Ck-4s
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2012 02:52:40 -0500
Received: from eggs.gnu.org ([208.118.235.92]:56816)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S5Y9I-0005Cc-9E
	for grub-devel@gnu.org; Thu, 08 Mar 2012 02:52:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S5Y9D-0004a3-5M
	for grub-devel@gnu.org; Thu, 08 Mar 2012 02:52:31 -0500
Received: from mail-we0-f169.google.com ([74.125.82.169]:48096)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1S5Y9C-0004Zt-Sf
	for grub-devel@gnu.org; Thu, 08 Mar 2012 02:52:27 -0500
Received: by werj55 with SMTP id j55so153444wer.0
	for <grub-devel@gnu.org>; Wed, 07 Mar 2012 23:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:organization
	:x-mailer:mime-version:content-type;
	bh=neh9HbagTelqM+252K91Z2Kj7E7VtBvCHpEBZ59Cp+U=;
	b=NIw+46lQEDB7jszNbZ9Pxi/cTJlVqBWlyyvDi2aG2GYKxokiwCKrtxJxoxahH7EqAD
	bOO3S9/i6MMuf7wIudZnCGpn10E2nEWzIDBrJq82Xhu+wixB3NDCfTbfB9af9t+AlVv/
	4SH+U9RTWH1HR4nW93sOMQeYU/BLuCxQIrmXwdlCNCZx5bOU8mh9GCjYxCyljKDki4lF
	rGu/Sa30PF7DMJnCFL7WKgTswBbWfUd9DYNAiAgONSDcnvz6fcGBrbdhAeP6RP1fReOI
	5Y+NX5jc3xc9oM4E/7mh3DpLK8Vy5L0k9vOvIyuriS+xjiZYbOvNYezQJRVNZ06KIqHU
	/lmQ==
Received: by 10.180.88.199 with SMTP id bi7mr10329531wib.12.1331193143574;
	Wed, 07 Mar 2012 23:52:23 -0800 (PST)
Received: from f1r31c3r.f1r3b0x.f1r3w0rk
	(cpc14-shep11-2-0-cust225.8-3.cable.virginmedia.com. [86.24.151.226])
	by mx.google.com with ESMTPS id j3sm5048499wiw.1.2012.03.07.23.52.22
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 07 Mar 2012 23:52:23 -0800 (PST)
Date: Thu, 8 Mar 2012 07:51:39 +0000
From: Chris C <f1r31c3r@gmail.com>
To: grub-devel@gnu.org
Subject: Re: GRUB debug (Razvan Raschitor)
Message-ID: <20120308075139.3c574324@f1r31c3r.f1r3b0x.f1r3w0rk>
In-Reply-To: <mailman.229.1331139654.23487.grub-devel@gnu.org>
References: <mailman.229.1331139654.23487.grub-devel@gnu.org>
Organization: CooperTronix
X-Mailer: Claws Mail 3.7.10 (GTK+ 2.24.8; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/HgvTTEKeVtzQ166deCDn+55";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Mar 2012 07:52:38 -0000

--Sig_/HgvTTEKeVtzQ166deCDn+55
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 07 Mar 2012 12:00:54 -0500
grub-devel-request@gnu.org wrote:

> Send Grub-devel mailing list submissions to
> 	grub-devel@gnu.org
>=20
> To subscribe or unsubscribe via the World Wide Web, visit
> 	https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
> 	grub-devel-request@gnu.org
>=20
> You can reach the person managing the list at
> 	grub-devel-owner@gnu.org
>=20
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>=20
>=20
> Today's Topics:
>=20
>    1. GRUB debug (Razvan Raschitor)
>=20
>=20
> ----------------------------------------------------------------------
>=20
> Message: 1
> Date: Wed, 7 Mar 2012 00:58:52 -0800 (PST)
> From: Razvan Raschitor <razvan.raschitor@yahoo.com>
> To: "grub-devel@gnu.org" <grub-devel@gnu.org>
> Subject: GRUB debug
> Message-ID:
> 	<1331110732.11278.YahooMailNeo@web46316.mail.sp1.yahoo.com>
> Content-Type: text/plain; charset=3D"iso-8859-1"
>=20
> Hello,
>=20
> ? ? I'm not sure is this is the right place to ask, but here it is. I
> want to lean how to develop a grub module. First step for me is to
> try to debug. I've tried this on the existing module : hello.? The
> problem is that I don't manage to do this. I've searched all over the
> web for tutorials, but they are all outdated ( I found some patches
> that?supposed to enable debug).? What I did is compile the last grub
> 2 build, and then I build a bootable image that?contains?the
> hello.mod that I compiled. I tried to put a break at a certain line
> from GDB, but it doesn't work.? I loaded the symbols from
> hello.module, and I want to break when the hello message is
> displayed.? Is there any tutorial that will help be figure out how to
> debug? Can you help me? -------------- next part -------------- An
> HTML attachment was scrubbed... URL:
> <http://lists.gnu.org/archive/html/grub-devel/attachments/20120307/58e82c=
d2/attachment.html>
>=20
> ------------------------------
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> End of Grub-devel Digest, Vol 97, Issue 18
> ******************************************

Hi Razvan=20

Not sure if anyone replied to you regarding your question.

There are lots of tutorials about what your asking. There specific to
the GCC. You do a google search on GCC GDB. You will see lots of info.
Breakpoints are specified with the b optioned followed by the function
name you want to insert the breakpoint into.=20

Most debug is trial and error so its best to get ones hands dirty stuck
in deep, keep a pen and paper handy and write down what you did unless
you have an awesome memory lol. I run on a PC platform so all my
testing for grub has been successful, the Grub2 works. Needs some
touch-ups but it works pretty well.

To output debug data from the Grub2 binary in runtime just append the
--debug parameter when you run the scripts or programs. It chucks out
all the process to screen. I have -gdb and -gdb3 enabled on the GCC
compiler so that debug is built in and not striped when i compile the
code. Have you set these for your GCC. I use gentoo so i set them
simply in my /etc/make.conf

Hope that helps a bit.

--Sig_/HgvTTEKeVtzQ166deCDn+55
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iEYEARECAAYFAk9YZRoACgkQj+uNvSvCjREwLgCghM/eoM1v4mN6gULb3PR/tCTP
ACUAoLXYoj80PiFTTby0C1B1EtjCLuYn
=ITFM
-----END PGP SIGNATURE-----

--Sig_/HgvTTEKeVtzQ166deCDn+55--

