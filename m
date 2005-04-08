Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJrjd-0000de-G3
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJrjW-0000Xn-OI
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJrjP-0000UA-IK
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:33:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJrjP-0000U7-FN
	for grub-devel@gnu.org; Fri, 08 Apr 2005 07:32:59 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJs9x-0007us-UK
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:00:26 -0400
Received: (qmail 28591 invoked by uid 1000); 8 Apr 2005 12:01:33 -0000
Date: Fri, 8 Apr 2005 14:01:32 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050408120132.GD23464@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
	<87hdihpye8.fsf@student.han.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="rz+pwK2yUstbofK6"
Content-Disposition: inline
In-Reply-To: <87hdihpye8.fsf@student.han.nl>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 11:33:09 -0000


--rz+pwK2yUstbofK6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Marco Gerards [Fri, Apr 08, 2005 at 08:37:19AM +0200]:
> Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:
>=20
> > 1. The problem is that my / (root) is xfs, which is not support yet.
> >
> > Marco, can you fix that? ;-)
>=20
> Sure, you can expect it at the end of Juni or before that if possible.
> I have some code already.  I beg people not to work on it because of
> that, it will be done!

June is a bit far away, but perhaps I'll copy my kernel on a hfs
partition for testing (I always thought leaving macosx there is a good
thing ;-).

> > 3. grub once killed itself/hangup: I typed
> >    linux (hd,3)/usr<TAB> (hda4 =3D=3D my /)
> >    But I cannot reproduce it!
>=20
> Which filesystem is used on (hd,3)?

xfs

> > 4. When typing
> >    linux (hd3)/<tab> grub does NOT say "no such device" or something
> >    similar, but prints a new line. For someone who does not see the
> >    typo, he'll be the one who asks on support channels.
>=20
> Right.  This can be done if that is what everyone expects...

Well or at least don't print a new line+prompt. That makes me think
'oh the expansion is ready|completed'.

> >    Btw, the same behaviour is seen when doing
> >    linux (hd,3)<tab> (on the not readable xfs partition). I really
> >    would like to see "Cannot read that filesystem (yet)."-message.
>=20
> Tab completion does not print errors at all.

I thought I saw that in grub1

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--rz+pwK2yUstbofK6
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQlZymrOTBMvCUbrlAQJ6rhAAk8FAr1LiFtFf5ADlSm0bx8uCOgCQU78b
/QJ17AN6KmfI+B1dPEK2lFPsiqnKAG7MU42+l8Y2b70Ybz1gjES28a72a61WxfUK
U6BMAvzr+WH9fHBMqtuyXdZiIfXZlN94qoIdp9pCkfMxYN8JYCW9k1Y8PiEA7thG
H33g+fcpz6bB+e8w43+Fw9eki/B1DC+2eAVyD7x8GNy1ZCI+JHbyO+gm65g7yDO0
LtVRHa+Srdj9thq1eUwhettP6vXXStslT3y1OqQzuJ/aOuwqGVz9pjqFYdSSnWq4
G6NNtTlNfwuBtdc3L4hM4VCblWNW6o74OXG1NKfOzMEwaNsplxWkXPARc1VzIxxR
cx2leP7qZ8eUkghLCwB59jQWUQhPyKFxsZDPWkRy+zVk2l0TgrZ2Wa0cPv+w/HZ2
PeSxbw37zGkENhgTKTSSJvfv8uhHBm2eiEXlkYlIjfLuTRGNa0Aa1yh2O0v2Y3ZH
NwiyC7lgGbWvZQ3YFIOrN9/DXXNHGJO46AHyQLfK20MUV4faC0ClwbCwL16IdWRy
mcYf3TRIFlAkSWfoxCFfWrkk24ig1uXwRQzebmwcY7tDmjXr/+1Tn5W2c4YrY9Ty
ax+GdBAgtFFz2A4hE0gZHxnp5C4FlPU3d5vfnoyRcm3fDH8fMcuzRmnVenjNq/98
xrcGtrNye6w=
=b/Xb
-----END PGP SIGNATURE-----

--rz+pwK2yUstbofK6--


