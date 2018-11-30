Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSkuP-0005Y1-Sp
	for mharc-grub-devel@gnu.org; Fri, 30 Nov 2018 10:40:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33262)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1gSkuN-0005W6-Jm
	for grub-devel@gnu.org; Fri, 30 Nov 2018 10:40:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1gSkuJ-0006g1-G8
	for grub-devel@gnu.org; Fri, 30 Nov 2018 10:40:47 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:47633)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1gSkuI-0006e7-0Y
	for grub-devel@gnu.org; Fri, 30 Nov 2018 10:40:43 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id A9228460D93; Fri, 30 Nov 2018 10:40:38 -0500 (EST)
Date: Fri, 30 Nov 2018 10:40:38 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 Reiser4 support
Message-ID: <20181130154038.pgfop6nn7uithtxv@csclub.uwaterloo.ca>
References: <1422d1dd-5794-897e-6458-0f3f2a26d4ee@yahoo.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1422d1dd-5794-897e-6458-0f3f2a26d4ee@yahoo.fr>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Nov 2018 15:40:48 -0000

On Wed, Nov 28, 2018 at 04:31:07PM +0100, Sebastien wrote:
> =C2=A0=C2=A0=C2=A0 I couldn't find information easy to understand regar=
ding Grub2
> Reiser4 support, hence my questions :
>=20
> Does Grub2 support booting off a Reiser4 partition ?
>=20
> If yes, starting which grub2 version ?
>=20
> If yes, what must be done to boot off a Reiser4 partition ?
>=20
> Thank you for your help.

I have never heard of anyone working on such support.  Reiserfs 3 I
believe works, but not 4.  Then again I don't think the linux kernel
support ReiserFS 4 without manually patching it in.

I don't even know why anyone would want to use it.  I lost enough data
due to reiserfs 3.x that I don't need to repeat that lesson.

--=20
Len Sorensen

