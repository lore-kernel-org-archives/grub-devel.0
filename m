Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WWB7G-00084K-Bc
	for mharc-grub-devel@gnu.org; Fri, 04 Apr 2014 16:53:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WWAjt-00018W-Kq
	for grub-devel@gnu.org; Fri, 04 Apr 2014 16:29:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WWAjk-0001yc-Am
	for grub-devel@gnu.org; Fri, 04 Apr 2014 16:29:25 -0400
Received: from cantor2.suse.de ([195.135.220.15]:58911 helo=mx2.suse.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dvaleev@suse.de>) id 1WWAjk-0001yO-3V
	for grub-devel@gnu.org; Fri, 04 Apr 2014 16:29:16 -0400
Received: from relay1.suse.de (charybdis-ext.suse.de [195.135.220.254])
	by mx2.suse.de (Postfix) with ESMTP id 4D249AB0E;
	Fri,  4 Apr 2014 20:29:15 +0000 (UTC)
Message-ID: <1396643353.14361.4.camel@petersburg.suse.cz>
Subject: Re: [RFC PATCH 21/23] powerpc64 is not necessarily BigEndian
	anymore! :)
From: Dinar Valeev <dvaleev@suse.de>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Date: Fri, 04 Apr 2014 22:29:13 +0200
In-Reply-To: <20140404231223.371fd610@opensuse.site>
References: <20140401214945.209b4894@opensuse.site>
	<533B1FF2.9040503@gmail.com>
	<20140403173336.GA16534@ram.oc3035372033.ibm.com>
	<20140403215356.1b953172@opensuse.site>
	<20140403183705.GK29218@ram.oc3035372033.ibm.com>
	<20140403230329.06d61900@opensuse.site>
	<20140403192657.GM29218@ram.oc3035372033.ibm.com>
	<20140403235446.2c69a649@opensuse.site>
	<20140403203222.GO29218@ram.oc3035372033.ibm.com>
	<20140404062851.1228cd3b@opensuse.site>
	<20140404174735.GB16534@ram.oc3035372033.ibm.com>
	<20140404221744.1ac39311@opensuse.site>
	<1396635898.2170.12.camel@petersburg.suse.cz>
	<20140404231223.371fd610@opensuse.site>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.8.5 
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Fri, 04 Apr 2014 16:53:32 -0400
Cc: The development of GNU GRUB <grub-devel@gnu.org>, linuxram@us.ibm.com,
	pfsmorigo@br.ibm.com, phcoder@gmail.com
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
X-List-Received-Date: Fri, 04 Apr 2014 20:29:31 -0000

On Fri, 2014-04-04 at 23:12 +0400, Andrey Borzenkov wrote:
> =D0=92 Fri, 04 Apr 2014 20:24:58 +0200
> Dinar Valeev <dvaleev@suse.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
> >=20
> > Right, my mistake. I recall a message message with 64bit LE patches. =
But
> > seems that came from somewhere else.
> >=20
> > Long story short. With 32Bit BE stage one I had several issues like
> > accessing btrfs and booting from media. I gave up on my hack, and now
> > use proposed patches (64Bit LE).
> >
>=20
> Well, then this is the real bug that has to be fixed. btrfs driver is
> supposed to be endian-clean.
>=20
> Did you try to disable SUSE btrfs patch to verify? There is at least on=
e
> suspicious place
>=20
> +  tree =3D grub_le_to_cpu64(data->sblock.root_tree);
> +  err =3D get_fs_root(data, tree, grub_cpu_to_le64(GRUB_BTRFS_FS_TREE_=
OBJECTID),
> +                    0, &fs_root);
>=20
> get_fs_root expects "tree" in on-disk format, not in CPU format.
>=20
> +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> +            grub_uint64_t objectid, grub_uint64_t offset,
> +            grub_uint64_t *fs_root)
> ...
>=20
> +  err =3D lower_bound(data, &key_in, &key_out, tree,
> +                    &elemaddr, &elemsize, &desc, 0);
>=20
> and lower_bound converts fourth argument again
>=20
> lower_bound (struct grub_btrfs_data *data,
>              const struct grub_btrfs_key *key_in,
>              struct grub_btrfs_key *key_out,
>              grub_uint64_t root
> ...
>   grub_disk_addr_t addr =3D grub_le_to_cpu64 (root);
Huh... I can give it a try, if time permits.
>=20
>=20
> > I'll submit it to Base:System.
> >=20
>=20



