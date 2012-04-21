Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SLQRV-0008UK-13
	for mharc-grub-devel@gnu.org; Fri, 20 Apr 2012 22:52:57 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48936)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1SLQRS-0008Ty-LY
	for grub-devel@gnu.org; Fri, 20 Apr 2012 22:52:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1SLQRQ-0002Em-Uy
	for grub-devel@gnu.org; Fri, 20 Apr 2012 22:52:54 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:40315)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <f1r31c3r@gmail.com>) id 1SLQRQ-0002Ef-L1
	for grub-devel@gnu.org; Fri, 20 Apr 2012 22:52:52 -0400
Received: by wgbdr1 with SMTP id dr1so7575579wgb.30
	for <grub-devel@gnu.org>; Fri, 20 Apr 2012 19:52:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:organization
	:x-mailer:mime-version:content-type;
	bh=4zGvF3jq6AVaT4WfkIyhbnEyWQbtIMEoYFEW4a7XVY4=;
	b=TmbCYiW44wx4ZxVrbuiwWrqe5WuBRFWp9VAu2Xwzfq0RrTetDRWZE5PN/tEWpQfjFk
	75hFAnYiOFd8wDIqXUMnlcd91JmxQYdi4ppHkJytQhCnrkhADndjILcNri1JgTZe077f
	5+pucXoQySQ+7KCfJmatJoClFWokUZsNEGi3els3BXoaPpjbWjGDlrJ4qpfkl06Lkc3D
	k3+cDR4eBfGXpAYYIOUYqwW5MRSNLROHZjlE1mK8EN9wy+AO6vCvLQVa6iVLWJF3DmSA
	e1rniwGRE8QAnPV54ozQWEgYCReEiXT3ngRcUGDUHwTnBxqxtyygdQ2lTuuRUJNiguAF
	iNlA==
Received: by 10.216.137.149 with SMTP id y21mr5223478wei.110.1334976769707;
	Fri, 20 Apr 2012 19:52:49 -0700 (PDT)
Received: from f1r31c3r.f1r3b0x.f1r3w0rk
	(cpc14-shep11-2-0-cust225.8-3.cable.virginmedia.com. [86.24.151.226])
	by mx.google.com with ESMTPS id ff2sm3301393wib.9.2012.04.20.19.52.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 20 Apr 2012 19:52:49 -0700 (PDT)
Date: Sat, 21 Apr 2012 03:48:33 +0100
From: Chris C <f1r31c3r@gmail.com>
To: grub-devel@gnu.org
Subject: Nasty bug with fonts and jpg background
Message-ID: <20120421034833.401a15ec@f1r31c3r.f1r3b0x.f1r3w0rk>
In-Reply-To: <mailman.79.1334851226.18462.grub-devel@gnu.org>
References: <mailman.79.1334851226.18462.grub-devel@gnu.org>
Organization: CooperTronix
X-Mailer: Claws Mail 3.8.0 (GTK+ 2.24.8; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/guybCm_1XWJAfA6IgsThBc0";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Sat, 21 Apr 2012 02:52:56 -0000

--Sig_/guybCm_1XWJAfA6IgsThBc0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

Hi all

I am still working on tracking this down but grub2-mkconfig bails out
while processing the 00_header script.

Line 163 of the header script:

( prepare_grub_to_access_device `${grub_probe} --target=3Ddevice
"${font_path}" )

If i comment out this line it allows the program to jump over this
script and continue.

It then bails out again when you have a jpg set in
the /etc/default/grub set. It then reports correctly yet bails out:

( terminal_output gfxterm
  Found background: /boot/NoEvilLinux.jpg )

If i remove the line out of my /etc/default/grub

( #GRUB_BACKGROUND=3D"/boot/NoEvilLinux.jpg" ) then the program continues
to process and makes a grub.cfg successfully.

Of course while the program bails out it remains in the grb.cfg.new
and is incomplete as it never got to process any further scripts
beyond the header script.

Of course the most important failure to deal with is the fonts one that
i commented out as a quick bodge to step over it. Any help on
tracking it down is greatly appreciated and i hope this
helps out in making it more stable for future release.

Thanks all and i am loving this version of grub so its well worth all
the efforts.

--Sig_/guybCm_1XWJAfA6IgsThBc0
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iEYEARECAAYFAk+SIAwACgkQj+uNvSvCjREakwCgjKIOhJYac7ktCFjjTjf7GNI2
3s0AoJz7OCuQBA3oMhmjJJsoLMI2lSlh
=sns7
-----END PGP SIGNATURE-----

--Sig_/guybCm_1XWJAfA6IgsThBc0--

