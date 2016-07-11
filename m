Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMbNg-0005SL-DD
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2016 09:36:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1bMZwy-0002aQ-Lk
	for grub-devel@gnu.org; Mon, 11 Jul 2016 08:04:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jack@suse.cz>) id 1bMZwq-0001fV-1w
	for grub-devel@gnu.org; Mon, 11 Jul 2016 08:04:31 -0400
Received: from mx2.suse.de ([195.135.220.15]:56010)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <jack@suse.cz>)
	id 1bMZwp-0001fG-Rf
	for grub-devel@gnu.org; Mon, 11 Jul 2016 08:04:27 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 3EC83AAB7;
	Mon, 11 Jul 2016 12:04:26 +0000 (UTC)
Received: by quack2.suse.cz (Postfix, from userid 1000)
	id F40EF1E0ECC; Mon, 11 Jul 2016 14:04:24 +0200 (CEST)
Date: Mon, 11 Jul 2016 14:04:24 +0200
From: Jan Kara <jack@suse.cz>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, jack@suse.cz,
	marcosfrm@outlook.com
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
Message-ID: <20160711120424.GL12410@quack2.suse.cz>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
	<578009E2.3040606@gmail.com> <57821983.1070907@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <57821983.1070907@gmail.com>
User-Agent: Mutt/1.5.24 (2015-08-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Mon, 11 Jul 2016 09:36:15 -0400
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
X-List-Received-Date: Mon, 11 Jul 2016 12:04:37 -0000

On Sun 10-07-16 12:46:43, Andrei Borzenkov wrote:
> 08.07.2016 23:15, Andrei Borzenkov =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > 06.07.2016 14:36, Marcos Mello =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> Background:
> >>
> >> Kernel 4.3
> >> http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commi=
t/?id=3Dce748eaa65f2e9392ba82726503c8d994ffd6393
> >>
> >> xfsprogs 4.2.0
> >> http://oss.sgi.com/cgi-bin/gitweb.cgi?p=3Dxfs/cmds/xfsprogs.git;a=3D=
commit;h=3D9c4e12fb60c15dc9c5e54041c9679454b42cb23e
> >>
> >> I am using Xubuntu 16.04, which has 2.02-beta2 plus XFSv5 patches (1=
570140,
> >> a139188, d3ffeb9, b6e80c7, ff3c200, 049dcfa) backported.
> >>
> >> grub-install verbose output before "xfs_admin -U generate <dev>":
> >>
> >=20
> > This is due to XFS_SB_FEAT_INCOMPAT_META_UUID bit set. Jan, is it eno=
ugh
> > to add this bit to XFS_SB_FEAT_INCOMPAT_SUPPORTED or we need extra co=
de
> > to support it?
> >=20
> >=20
>=20
> As far as I can tell we do not need any extra support (until we start
> actually check metadata UUID).

Correct. The patch looks good to me.

								Honza
--=20
Jan Kara <jack@suse.com>
SUSE Labs, CR

