Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdoud-0002eD-PN
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 13:25:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdoub-0002cq-Bj
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:25:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdouW-0002Y1-LE
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:25:25 -0400
Received: from [199.232.76.173] (port=58887 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdouW-0002Xh-Hp
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:25:20 -0400
Received: from vader.rez-gif.supelec.fr ([160.228.154.1]:46940)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas@duboucher.eu>) id 1MdouV-0006eH-SU
	for grub-devel@gnu.org; Wed, 19 Aug 2009 13:25:20 -0400
Received: from localhost (localhost [127.0.0.1])
	by vader.rez-gif.supelec.fr (Postfix) with ESMTP id 268142C6A6E
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 19:25:17 +0200 (CEST)
X-Virus-Scanned: amavisd-new at rez-gif.supelec.fr
Received: from vader.rez-gif.supelec.fr ([127.0.0.1])
	by localhost (vader.rez-gif.supelec.fr [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id k+FCsz3WoJcV for <grub-devel@gnu.org>;
	Wed, 19 Aug 2009 19:25:13 +0200 (CEST)
Received: from [127.0.0.1] (duboucher2.rez-gif.supelec.fr [160.228.159.225])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by vader.rez-gif.supelec.fr (Postfix) with ESMTPS id DA0B32C6A5C
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 19:25:12 +0200 (CEST)
Message-ID: <4A8C3577.2060104@duboucher.eu>
Date: Wed, 19 Aug 2009 19:25:11 +0200
From: Duboucher Thomas <thomas@duboucher.eu>
User-Agent: Thunderbird 2.0.0.22 (Windows/20090605)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4A8BDB5B.5000407@labri.fr>	<200908191425.29202.michael@gorven.za.net>	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
In-Reply-To: <4A8C1DED.7030501@isaac.cedarswampstudios.org>
X-Enigmail-Version: 0.95.7
OpenPGP: id=A79F86A8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 17:25:25 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Isaac Dupree a =E9crit :
> Suppose you are the proud technical support person at a third-world
> school that just bought a thousand OLPC XOs.  You, as part of your
> country's government, are instructed to own those XOs.  If they are
> stolen and get into the hands of innocent third-world civilians who wan=
t
> a computer, those computers are instructed to shut off within 24 hours
> and demand to be returned to their original location before they're
> willing to work again.  This harms ordinary users who loved their
> student computer; they might choose not to return it anyway.  It does
> not harm the thieves who steal the XOs and break them down into parts
> and sell the parts.  Civilians with enough expertise might be able to
> replace the BIOS flash to get a working computer again, but there will
> be many ordinary users who can't figure out how to do this (or perhaps,
> don't have the tools). This restriction is not necessarily what makes
> OLPC designers happy, it is merely a condition set by many governments
> who decided to shell out lots of money for the XOs for schools.
>=20
I don't see the link with TPM. oO

> Technical measures can never decide who, morally, "owns" a computer.
> When software technical measures do try to decide that, it is almost
> always the technically adept and/or the manufacturers who win.  In a
> project for a Free world, I suspect we want to give our best chance to
> anyone who ends up with a computer by any means... It's why I still hav=
e
> set an unrestricted boot option on my computer (without access to my
> personal-data encryption password of course - it's in my head) so that
> if someone accidentally ends up with my computer and doesn't return it
> and doesn't figure out how to reinstall an OS on it, the computer won't
> economically go completely to waste... :-)
>=20
I completly agree with this. However, in my world, I have a lot people
that loves jokes, so I ended up with some protections ;)

> The cost of taking that stance is that when you remote-access a
> computer, it (more easily)* might be running different software than yo=
u
> expected.  Is that so unreasonable?  If you need an Internet-connected
> secured computer, maybe you can put it in your home, or rent one from a
> local company (or friend) who you trust to keep your data safe because
> you know them?
>=20
Hey, that's the point. Can you trust your computer? Can you trust the
software on your computer? Can you trust the hardware on your computer?
Can you trust the local company whom you rented a computer from (or
perhpas your closest cyber-caf=E9 ... where in France they have to log
everything for anti-terrorism counter-measure ...)?

> *some options:
> - Lock down not very much at all: Let anyone boot a CD, or even log in
> directly as root, or at least replace your hard drive.  Allowing only
> the former probably makes you safer from someone lazy grabbing your
> computer out of your hands and deleting your files in a stroke of anger=
;
> adding some time/practicality delay that's still much less than the
> nuisance of replacing hardware can be an okay compromise.
I can imagine a world with computers you can access from free and from
whom you can boot with your USB pen-drive (or trust the installed OS, or
whatever you want). But this world is still far away from here ... :|

> - Lock down via open chain of trust: Coreboot, and so forth, verifying
> signatures.  Booting a CD, and removing/modifying/replacing your hard
> drive, neither will allow the computer to boot something different.
> Different software can happen if "attacker" figured out how to
> physically replace your BIOS.  This is claiming ownership of your
> computer for as long as it remains your computer (or until someone
> steals your personal passwords or personal crypto-keys).  It's open
> design, but it's worth noticing that by choosing even this, you are
> still trying to using technical measures to decide who owns a
> computer... it just gets less 1984-esque when someone does decide to
> replace your computer's BIOS (they can use a standard chip rather than =
a
> horrible hack discovered by black hats)... This choice might be a good
> one to use in airplane cockpits.
No! No! No! and No! Coreboot is not an CRTM, and then you can't speak
about chain of trust if you are starting it with Coreboot ... It is
already very difficult to consider the TPM as a CRTM since there are
design flaws.
Also, you are not owning a computer by using a chain of trust. You are
only sure that the software you trust on your computer haven't been
tampered. And you can keep trusting them, even if they have a backdoor
you weren't aware of! ;)

> - Lock down via proprietary crypto chip (TPM).  Different software can
> happen if "attacker" figured out how to break into your TPM, which is
> actually quite possibly easier, not harder, than replacing hardware
> because the TPMs are closed systems that don't disclose their design an=
d
> flaws...
Wow! Software hacked TPM? Software breaking into TPM? I must be missing
something. :|
Every technology has its design and its implementation, and also its
design flaws and implementation flaws. Remember Debian and OpenSSL.
Well, if a chip has a design flaw, it is more expensive to change it;
however, people that will truly require it will also be able to. ;)

> This option is not safe from TPM manufacturers even if it does
> *seem* convenient and secure (considering how many PCs have TPMs these
> days).  This might be okay for airplanes because -Airplane manufacturer=
s
> are big enough to negotiate with TPM manufacturers -Airplane control
> systems had better never function as ordinary computers for ordinary
> people! (-Isolating the risks in a smaller chip might be safer from
> electromagnetic effects; Except that you don't actually get reliability
> that way.  You can make every security measure here, and even TPM remot=
e
> attestation, flawed, as soon as your RAM becomes unpredictable.  Not in
> a convenient way, but it should definitely be possible..)  Also, none o=
f
> the airplane arguments really apply to small, non-life-critical systems=
.
Airplane manufacter aren't using ordinary computer ...
>  If car manufacturers build PCs into the cars for people's enjoyment,
> the PCs should not be locked down; the critical circuits should use
> separate chips anyway, because it's just better engineering practice no=
t
> to rely on a fast multi-purpose computer when you don't have to.
... nor does car manufacturer.
>=20

> I think, we need to be activists for open (e.g. Coreboot-based)
> security.  Fewer of its possible scenarios lead to dystopian
> circumstances.  Too many people expect and demand a logical chain of
> security for their computers (I'm not one of them, I don't want to lock
> down my laptop, as above).  I don't know if this chain of security is
> "useful" in an absolute sense, but it is nevertheless part of the
> struggle to make computers more open and understandable, including
> making people understand better the comparative role of TPM.  I believe
> this role is: a very badly implemented form of basically the Coreboot
> chain of things, plus a form of remote attestation that requires you (o=
r
> anyone) to tech-battle the manufacturer to circumvent (or instead of
> battling, maybe you're an agency that can convince manufacturers to giv=
e
> you a backdoor. Money and slimy promises are good tools for this.).  I'=
m
> not sure, I might be missing something here -- what are you thinking
> about it?
>=20
This chain of trust is useful for people that have to work with a
computer and data in an untrusted environnement, and that's how and what
it was designed for. Basically, the computer says "trust me", but now
you know you can trust it (well, "trust" is very difficult, does anyone
truly trust the microcode in your ethernet daughter-board?)

> -Isaac
>=20
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (MingW32)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iEYEARECAAYFAkqMNXYACgkQBV7eXqefhqgtcQCfU0LjjyTGKg1KlPDwLrSYd4+x
5wMAoKCKAGCmF4+A0z8zcNYuDhuiaxwD
=3DtGsI
-----END PGP SIGNATURE-----


