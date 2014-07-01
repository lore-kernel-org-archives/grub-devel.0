Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X1wdW-0003hO-Qy
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2014 07:54:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38776)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1wdQ-0003hF-GB
	for grub-devel@gnu.org; Tue, 01 Jul 2014 07:54:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1wdF-0003rA-LQ
	for grub-devel@gnu.org; Tue, 01 Jul 2014 07:54:04 -0400
Received: from r12.unimplemented.org ([141.0.20.126]:45579)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <valentin@unimplemented.org>) id 1X1wdF-0003qo-Ay
	for grub-devel@gnu.org; Tue, 01 Jul 2014 07:53:53 -0400
From: Valentin Dornauer <valentin@unimplemented.org>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_DD0D28B8-D958-4FE2-A57C-D9BEA7952B3F";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Subject: [PATCH] Avoid reusing the same TCP port number
Date: Tue, 1 Jul 2014 13:53:49 +0200
Message-Id: <B5BAEFB3-84D2-4631-B948-1175E658272A@unimplemented.org>
To: grub-devel@gnu.org
Mime-Version: 1.0 (Mac OS X Mail 7.3 \(1878.2\))
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 141.0.20.126
Cc: fritsch@genua.de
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
X-List-Received-Date: Tue, 01 Jul 2014 11:54:09 -0000


--Apple-Mail=_DD0D28B8-D958-4FE2-A57C-D9BEA7952B3F
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_2EDE954D-B584-47E8-A9CA-6C62C798AD66"


--Apple-Mail=_2EDE954D-B584-47E8-A9CA-6C62C798AD66
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

Hi!
Attached is another patch from our internal repository. I am not
certain that it will work under any circumstances and it has only
been tested on x86 hardware, so please use with care!

We had some very annoying issues with quick consecutive reboots,
as GRUB would reuse the same TCP port number without properly closing
the connection (especially when a boot fails). The remote host
(Apache web server) would then discard the new connection and booting
from HTTP would fail.


I've included excerpts from the original commit message to further
clarify the problem:

    Even if a grub boot succeeds, the TCP connection for the last
    HTTP request stays in state LAST_ACK for some reason. If the
    next reboot happens before the web server discards that connection,
    this will lead to the server not responding to the new SYN on
    the same port number.

    Make the initial port number depend on the RTC time. Increase
    it by 80 for every second, wrapping around after 512 seconds.
    The 80 is used because grub opens around 3 connections for every
    file. Use & 511 instead of modulo because of linking problems.

Original patch by Stefan Fritsch <fritsch@genua.de>.

- Valentin


--Apple-Mail=_2EDE954D-B584-47E8-A9CA-6C62C798AD66
Content-Disposition: attachment;
	filename=0001-Avoid-reusing-the-same-TCP-port-number.patch
Content-Type: application/octet-stream;
	name="0001-Avoid-reusing-the-same-TCP-port-number.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=20accf41f8b2b71b03fbd3c7cd5774d44a83874f4a=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Valentin=20Dornauer=20=
<valentin@unimplemented.org>=0ADate:=20Tue,=201=20Jul=202014=2011:54:00=20=
+0200=0ASubject:=20[PATCH]=20Avoid=20reusing=20the=20same=20TCP=20port=20=
number=0A=0AMake=20the=20initial=20port=20number=20depend=20on=20the=20=
RTC=20time.=20Increase=20it=20by=2080=0Afor=20every=20second,=20wrapping=20=
around=20after=20512=20seconds.=0A=0A*=20grub-core/net/tcp.c=20=
(grub_net_tcp_open):=20Calculate=20in_port=20based=0Aon=20RTC=20time=20=
to=20avoid=20problems=20with=20stale=20open=20TCP=20connections=20on=20=
the=0Aremote=20host.=0A=0AOriginal=20patch=20by=20Stefan=20Fritsch=20=
<fritsch@genua.de>.=0A---=0A=20ChangeLog=20=20=20=20=20=20=20=20=20=20=20=
|=20=20=20=206=20++++++=0A=20grub-core/net/tcp.c=20|=20=20=2021=20=
++++++++++++++++++++-=0A=202=20files=20changed,=2026=20insertions(+),=20=
1=20deletion(-)=0A=0Adiff=20--git=20a/ChangeLog=20b/ChangeLog=0Aindex=20=
5109c5a..61a01d2=20100644=0A---=20a/ChangeLog=0A+++=20b/ChangeLog=0A@@=20=
-1,3=20+1,9=20@@=0A+2014-07-01=20=20Valentin=20Dornauer=20=20=
<valentin@unimplemented.org>=0A+=0A+=09*=20grub-core/net/tcp.c=20=
(grub_net_tcp_open):=20Calculate=20in_port=20based=0A+=09on=20RTC=20time=20=
to=20avoid=20problems=20with=20stale=20open=20TCP=20connections=20on=20=
the=0A+=09remote=20host.=0A+=0A=202014-06-26=20=20Colin=20Watson=20=20=
<cjwatson@ubuntu.com>=0A=20=0A=20=09*=20docs/grub-dev.texi=20(Finding=20=
your=20way=20around):=20The=20build=20system=20no=0Adiff=20--git=20=
a/grub-core/net/tcp.c=20b/grub-core/net/tcp.c=0Aindex=202077f55..b125e6d=20=
100644=0A---=20a/grub-core/net/tcp.c=0A+++=20b/grub-core/net/tcp.c=0A@@=20=
-22,6=20+22,7=20@@=0A=20#include=20<grub/net/netbuff.h>=0A=20#include=20=
<grub/time.h>=0A=20#include=20<grub/priority_queue.h>=0A+#include=20=
<grub/datetime.h>=0A=20=0A=20#define=20TCP_SYN_RETRANSMISSION_TIMEOUT=20=
GRUB_NET_INTERVAL=0A=20#define=20TCP_SYN_RETRANSMISSION_COUNT=20=
GRUB_NET_TRIES=0A@@=20-553,13=20+554,31=20@@=20grub_net_tcp_open=20(char=20=
*server,=0A=20=20=20struct=20grub_net_network_level_interface=20*inf;=0A=20=
=20=20grub_net_network_level_address_t=20gateway;=0A=20=20=20=
grub_net_tcp_socket_t=20socket;=0A-=20=20static=20grub_uint16_t=20=
in_port=20=3D=2021550;=0A+=20=20static=20grub_uint16_t=20in_port=20=3D=20=
0;=0A=20=20=20struct=20grub_net_buff=20*nb;=0A=20=20=20struct=20tcphdr=20=
*tcph;=0A=20=20=20int=20i;=0A=20=20=20grub_uint8_t=20*nbd;=0A=20=20=20=
grub_net_link_level_address_t=20ll_target_addr;=0A=20=0A+=20=20if=20=
(in_port=20=3D=3D=200)=0A+=20=20=20=20{=0A+=20=20=20=20=20=20struct=20=
grub_datetime=20datetime;=0A+=20=20=20=20=20=20unsigned=20int=20seconds;=0A=
+=20=20=20=20=20=20in_port=20=3D=2021550;=0A+=0A+=20=20=20=20=20=20/*=0A=
+=20=20=20=20=20=20=20*=20Try=20to=20not=20use=20the=20same=20initial=20=
port=20number=20on=20consecutive=20quick=20reboots,=0A+=20=20=20=20=20=20=
=20*=20in=20particular=20avoid=20collisions=20within=20the=20usual=20=
TIME_WAIT=20time=20of=20120s.=0A+=20=20=20=20=20=20=20*=20Increase=20the=20=
initial=20port=20number=20by=2080=20for=20every=20RTC=20second=20mod=20=
512.=0A+=20=20=20=20=20=20=20*=20This=20means=20the=20max=20for=20=
in_port=20is=2021550=20+=20511=20*=2080=20=3D=3D=2062430.=0A+=20=20=20=20=
=20=20=20*/=0A+=20=20=20=20=20=20if=20(grub_get_datetime=20(&datetime)=20=
=3D=3D=200)=0A+=20=20=20=20=20=20{=0A+=09seconds=20=3D=20((datetime.hour=20=
*=2060=20)=20+=20datetime.minute=20)=20*=2060=20+=20datetime.second;=0A+=09=
in_port=20+=3D=20(seconds=20&=20511)=20*=2080;=0A+=20=20=20=20=20=20}=0A=
+=20=20=20=20}=0A=20=20=20err=20=3D=20grub_net_resolve_address=20=
(server,=20&addr);=0A=20=20=20if=20(err)=0A=20=20=20=20=20return=20NULL;=0A=
--=20=0A1.7.10.4=0A=0A=

--Apple-Mail=_2EDE954D-B584-47E8-A9CA-6C62C798AD66
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



--Apple-Mail=_2EDE954D-B584-47E8-A9CA-6C62C798AD66--

--Apple-Mail=_DD0D28B8-D958-4FE2-A57C-D9BEA7952B3F
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Comment: GPGTools - http://gpgtools.org

iQIcBAEBAgAGBQJTsqFNAAoJEDJ+6DD0dhzY128QAKVn+dw7PUlxJxCKWtRRatT5
l0QL7u6VHHzD7lpY3SdPrQt6k9tk26PqP0T66upLRhBzG2en5IUi0fBSYZiBJ9yo
binC7DTB9MHM8GPUHORvDblOrWH0NpLlidcysgB7M2CId1E/BzGMIE4GgZt4E1rK
MZUs0AuS76LHwzNktJpowTiEkNmkHP9LzQuU+IS17IeI1uBYM1HYvza8EtY0pEek
xHgrJJ1Jupj3UZPBSppvAZtHxg5LJS8hNEHEmWWm/ypviUdRDKZ8m7oDUEH6c3Tn
6I5S4+79T8YU+DOu4e1xOU6L5KfRtWPcRQPslb1TEP5XOL6Hr0EzJ5zQBE8DiJ6q
ydcR0euubsVV8iP2R4wdYiE/nZevKjsldvvYwAN+KZUZ+g3B7ZlIjOK6jk6ySpTx
0OChjjsqxfnLb6DLNNv9lehryRCJlBdPF7aF4jeeP3Owj3zr3ORvSvCllnvEUa3k
MJBBlNC9MmK9gHwd+rL0y5y2XZZGCY6HqwCFpENfT6wkEGA6BK8pFvkYUpm55Tzz
p/rpOnyuQi0WEG+vr8+jEWlbPzwsFbgl01wYubwnRWnExjb6vCCNswvCXPJ0incF
N1UewxKS8PbEssRfes+0CE72BBnXy+2vVnECd/PKKOmuY4VSGo8np/VpNId+lzcT
y9STIREu5BX4VJzGWc2C
=PsX1
-----END PGP SIGNATURE-----

--Apple-Mail=_DD0D28B8-D958-4FE2-A57C-D9BEA7952B3F--

