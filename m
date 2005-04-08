Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJuaJ-0001vR-VJ
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 10:35:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJuaC-0001tY-4f
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:35:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJua8-0001pm-8j
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:35:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJua4-0001oA-TU
	for grub-devel@gnu.org; Fri, 08 Apr 2005 10:35:32 -0400
Received: from [213.146.113.242] (helo=scice.schottelius.org)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DJv0V-00067m-4m
	for grub-devel@gnu.org; Fri, 08 Apr 2005 11:02:51 -0400
Received: (qmail 29121 invoked by uid 1000); 8 Apr 2005 15:03:55 -0000
Date: Fri, 8 Apr 2005 17:03:55 +0200
From: Nico -telmich- Schottelius <nico-linux-grub@schottelius.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050408150355.GI23464@schottelius.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
	<87k6ndo9fd.fsf@student.han.nl>
	<20050408120327.GE23464@schottelius.org>
	<87fyy1o3x7.fsf@student.han.nl>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="K1SnTjlYS/YgcDEx"
Content-Disposition: inline
In-Reply-To: <87fyy1o3x7.fsf@student.han.nl>
User-Agent: echo $message | gpg -e $sender  -s | netcat mailhost 25
X-Linux-Info: http://linux.schottelius.org/
X-Operating-System: Linux 2.6.11.6
X-Confmrm-Reading-To: nico-vs-devk@schottelius.org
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
X-List-Received-Date: Fri, 08 Apr 2005 14:35:41 -0000


--K1SnTjlYS/YgcDEx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Marco Gerards [Fri, Apr 08, 2005 at 02:20:52PM +0200]:
> Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:
> >> This is only the case when using rescue mode, right?  IIRC normal code
> >> clears the screen before showing the welcome message.
> >
> > "I don't know".
> >
> > All what I did was loaded grubof.modules from hd,3. The system was
> > in a 'normal' state before.
> >
> > What do you mean with rescue mode? No, I didn't enable anything like
> > that in grub, nor did grub use a menu (seems to be a wrong formated
> > grub.cfg).
>=20
> Did you add normal.mod using grub-mkimage or was it automatically
> loaded?

well, I added *.mod, as described in the wiki.
So I assume it is added.

> You can check this easily.  After normal.mod is loaded you will have
> both tab completion and a history buffer.

Yes, that was possible.

> How did you load GRUB?  By going to OF from yaboot and loading GRUB
> there?

Yes and one time I also went there with apple+alt+o+f.
But that does not make any difference imho, does it?

Nico

--=20
Keep it simple & stupid, use what's available.
Please use pgp encryption: 8D0E 27A4 is my id.
http://nico.schotteli.us | http://linux.schottelius.org

--K1SnTjlYS/YgcDEx
Content-Type: application/pgp-signature
Content-Disposition: inline

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (GNU/Linux)

iQIVAwUBQladWLOTBMvCUbrlAQIWTg/+PyT6XHcbCibTCNnICAywdSaXcNJ4Ye0N
PTMCY6x0NY9bvEX7A9G/dNoZfZ2LQxYJOQ3pTPOjw8F2E6BYaXiAG+Sb3OiSrl04
q+oEe9EZ821K5ZATWpQJrnVr6Gj5cjVHuK276O302I/chqhY/1hlFbnUIcWNqkYz
eIH+q9zjeyS7CG7+HY1ICA1A1txxQMD+EsVLd0CuAGisYiv0fUiPDBPGq0wEC/4i
JDa3ofL0My6US5nYaYVUkVDabOSQACie+jDbOlqkYI7FkE5T6roTdvirwtP8QTQF
LwnDkcnLqS4a56dcU/+25RCaII76TnnpK4JkzOyuvmIwtrzLxgHXQQhK1s5we8oA
24d2r44SewzPaQmcZ2Yqk2Ym2O6e+IWDguqtaUG9sg13BW+ZUgDZVsP/N30f+4XQ
4bbmaff9R4w4WzQribvx8Um+GGV1dJvoRqPxxbEyaVfP76lTXp7zy10lN5qY5k96
qIbzdXeLspnb/z8HPFlBRPkivNGcun+mcprO4amRUjhnmzB96ac3NcfGYRtVU9Xo
dUYQJNJWNXcTTXWugVn1bs/ZJ31989+luzfnPil999ggvO3pQQIq8xZsHKH28+Ix
YhSrjCJQNEo85DgjJNoHzNf7eJdqOiIVRU2+3ah9P00fHJAkzPGbSBa3qvsmhur+
j+e200gaaHk=
=d8BZ
-----END PGP SIGNATURE-----

--K1SnTjlYS/YgcDEx--


