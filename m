Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1judCx-0000Mt-P6
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2020 10:43:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54474)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffm@suse.com>) id 1judCw-0000Mj-KJ
 for grub-devel@gnu.org; Sun, 12 Jul 2020 10:43:58 -0400
Received: from mx2.suse.de ([195.135.220.15]:52620)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeffm@suse.com>) id 1judCs-0001Wk-OM
 for grub-devel@gnu.org; Sun, 12 Jul 2020 10:43:57 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.221.27])
 by mx2.suse.de (Postfix) with ESMTP id 91B7CAB76;
 Sun, 12 Jul 2020 14:43:52 +0000 (UTC)
Subject: Re: [PATCH] grub2/btrfs: Add ability to boot from subvolumes
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20200711035159.16400-1-jeffm@suse.com>
 <CAEaD8JNWbp8fSTm9HuOLQvDGc3xqo_3K6LRk6CT-i4Ryftg3ZA@mail.gmail.com>
From: Jeff Mahoney <jeffm@suse.com>
Autocrypt: addr=jeffm@suse.com; keydata=
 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
 IeaeR06KxOwgRQLHseCD903rhw==
Message-ID: <4adae4db-3c27-a0c5-70d1-db426e24afd5@suse.com>
Date: Sun, 12 Jul 2020 10:43:45 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.9.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNWbp8fSTm9HuOLQvDGc3xqo_3K6LRk6CT-i4Ryftg3ZA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="uFX4Dn6T8myjr4rEXGOAoW4HGFuwyJx09"
Received-SPF: pass client-ip=195.135.220.15; envelope-from=jeffm@suse.com;
 helo=mx2.suse.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/12 04:51:37
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x (no timestamps) [generic]
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 12 Jul 2020 14:43:58 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--uFX4Dn6T8myjr4rEXGOAoW4HGFuwyJx09
Content-Type: multipart/mixed; boundary="pGrPmKGi7mHMMeCHysilrA6Lx4xp9pYxg"

--pGrPmKGi7mHMMeCHysilrA6Lx4xp9pYxg
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

On 7/11/20 7:09 AM, Vladimir 'phcoder' Serbinenko wrote:
> Why is this patch needed? Can't subvolumes be reached from real root?
> Isn't autogenerated grub.cfg use the names based on real root

We use it to boot from snapshots, which include the grub configs (though
not grub itself).  It allows all pathnames to be relative to the root of
the subvolume so we can set btrfs_subvol to the snapshot and load the
grub config from the snapshot without having to modify it at any point.

-Jeff


> On Sat, Jul 11, 2020, 05:52 <jeffm@suse.com <mailto:jeffm@suse.com>> wr=
ote:
>=20
>     From: Jeff Mahoney <jeffm@suse.com <mailto:jeffm@suse.com>>
>=20
>     This patch adds the ability to specify a different root on a btrfs
>     filesystem too boot from other than the default one.
>=20
>     btrfs-list-snapshots <dev> will list the subvolumes available on th=
e
>     filesystem.
>=20
>     set btrfs_subvol=3D<path> and set btrfs_subvolid=3D<subvolid> will =
specify
>     which subvolume to use and any pathnames provided with either of th=
ose
>     variables set will start using that root. If the subvolume or
>     subvolume id
>     doesn't exist, then an error case will result.
>=20
>     It is possible to boot into a separate GRUB instance by exporting t=
he
>     variable and loading the config file from the subvolume.
>=20
>     Signed-off-by: Jeff Mahoney <jeffm@suse.com <mailto:jeffm@suse.com>=
>
>     ---
>     =C2=A0grub-core/fs/btrfs.c | 548 ++++++++++++++++++++++++++++++++++=
+++++++--
>     =C2=A0include/grub/btrfs.h |=C2=A0 =C2=A01 +
>     =C2=A02 files changed, 531 insertions(+), 18 deletions(-)
>=20
>     diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>     index 63f9657a6..fda4302b4 100644
>     --- a/grub-core/fs/btrfs.c
>     +++ b/grub-core/fs/btrfs.c
>     @@ -40,6 +40,9 @@
>     =C2=A0#include <grub/btrfs.h>
>     =C2=A0#include <grub/crypto.h>
>     =C2=A0#include <grub/diskfilter.h>
>     +#include <grub/command.h>
>     +#include <grub/env.h>
>     +#include <grub/extcmd.h>
>=20
>     =C2=A0GRUB_MOD_LICENSE ("GPLv3+");
>=20
>     @@ -78,9 +81,11 @@ struct grub_btrfs_superblock
>     =C2=A0 =C2=A0grub_uint64_t generation;
>     =C2=A0 =C2=A0grub_uint64_t root_tree;
>     =C2=A0 =C2=A0grub_uint64_t chunk_tree;
>     -=C2=A0 grub_uint8_t dummy2[0x20];
>     +=C2=A0 grub_uint8_t dummy2[0x18];
>     +=C2=A0 grub_uint64_t bytes_used;
>     =C2=A0 =C2=A0grub_uint64_t root_dir_objectid;
>     -=C2=A0 grub_uint8_t dummy3[0x41];
>     +=C2=A0 grub_uint64_t num_devices;
>     +=C2=A0 grub_uint8_t dummy3[0x39];
>     =C2=A0 =C2=A0struct grub_btrfs_device this_device;
>     =C2=A0 =C2=A0char label[0x100];
>     =C2=A0 =C2=A0grub_uint8_t dummy4[0x100];
>     @@ -120,6 +125,7 @@ struct grub_btrfs_data
>     =C2=A0 =C2=A0grub_uint64_t exttree;
>     =C2=A0 =C2=A0grub_size_t extsize;
>     =C2=A0 =C2=A0struct grub_btrfs_extent_data *extent;
>     +=C2=A0 grub_uint64_t fs_tree;
>     =C2=A0};
>=20
>     =C2=A0struct grub_btrfs_chunk_item
>     @@ -190,6 +196,14 @@ struct grub_btrfs_leaf_descriptor
>     =C2=A0 =C2=A0} *data;
>     =C2=A0};
>=20
>     +struct grub_btrfs_root_ref
>     +{
>     +=C2=A0 grub_uint64_t dirid;
>     +=C2=A0 grub_uint64_t sequence;
>     +=C2=A0 grub_uint16_t name_len;
>     +=C2=A0 const char name[0];
>     +} __attribute__ ((packed));
>     +
>     =C2=A0struct grub_btrfs_time
>     =C2=A0{
>     =C2=A0 =C2=A0grub_int64_t sec;
>     @@ -235,6 +249,14 @@ struct grub_btrfs_extent_data
>=20
>     =C2=A0#define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
>=20
>     +#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL
>     +#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL
>     +#define GRUB_BTRFS_ROOT_REF_KEY=C2=A0 =C2=A0 =C2=A0156
>     +#define GRUB_BTRFS_ROOT_ITEM_KEY=C2=A0 =C2=A0 =C2=A0132
>     +
>     +static grub_uint64_t btrfs_default_subvolid =3D 0;
>     +static char *btrfs_default_subvol =3D NULL;
>     +
>     =C2=A0static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, 64=
 * 1024 * 2,
>     =C2=A0 =C2=A0256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2
>     =C2=A0};
>     @@ -1160,6 +1182,62 @@ grub_btrfs_read_logical (struct
>     grub_btrfs_data *data, grub_disk_addr_t addr,
>     =C2=A0 =C2=A0return GRUB_ERR_NONE;
>     =C2=A0}
>=20
>     +static grub_err_t
>     +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid, =
grub_uint64_t offset,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root);=

>     +
>     +static grub_err_t
>     +lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id)
>     +{
>     +=C2=A0 grub_err_t err;
>     +=C2=A0 grub_uint64_t tree;
>     +
>     +=C2=A0 err =3D get_fs_root(data, data->sblock.root_tree, id, -1, &=
tree);
>     +=C2=A0 if (!err)
>     +=C2=A0 =C2=A0 data->fs_tree =3D tree;
>     +=C2=A0 return err;
>     +}
>     +
>     +static grub_err_t
>     +find_path (struct grub_btrfs_data *data,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *path, struct grub_b=
trfs_key *key,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *tree, grub_uint8=
_t *type);
>     +
>     +static grub_err_t
>     +lookup_root_by_name(struct grub_btrfs_data *data, const char *path=
)
>     +{
>     +=C2=A0 grub_err_t err;
>     +=C2=A0 grub_uint64_t tree =3D 0;
>     +=C2=A0 grub_uint8_t type;
>     +=C2=A0 struct grub_btrfs_key key;
>     +
>     +=C2=A0 err =3D find_path (data, path, &key, &tree, &type);
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND, "c=
ouldn't locate
>     %s\n", path);
>     +
>     +=C2=A0 if (key.object_id !=3D grub_cpu_to_le64_compile_time
>     (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)
>     +=C2=A0 =C2=A0 return grub_error(GRUB_ERR_BAD_FILE_TYPE, "%s: not a=

>     subvolume\n", path);
>     +
>     +=C2=A0 data->fs_tree =3D tree;
>     +=C2=A0 return GRUB_ERR_NONE;
>     +}
>     +
>     +static grub_err_t
>     +btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__
>     ((unused)))
>     +{
>     +=C2=A0 if (btrfs_default_subvol)
>     +=C2=A0 =C2=A0 return lookup_root_by_name(data, btrfs_default_subvo=
l);
>     +
>     +=C2=A0 if (btrfs_default_subvolid)
>     +=C2=A0 =C2=A0 return lookup_root_by_id(data, btrfs_default_subvoli=
d);
>     +
>     +=C2=A0 data->fs_tree =3D 0;
>     +
>     +=C2=A0 return GRUB_ERR_NONE;
>     +}
>     +
>     +
>     =C2=A0static struct grub_btrfs_data *
>     =C2=A0grub_btrfs_mount (grub_device_t dev)
>     =C2=A0{
>     @@ -1195,6 +1273,13 @@ grub_btrfs_mount (grub_device_t dev)
>     =C2=A0 =C2=A0data->devices_attached[0].dev =3D dev;
>     =C2=A0 =C2=A0data->devices_attached[0].id =3D data->sblock.this_dev=
ice.device_id;
>=20
>     +=C2=A0 err =3D btrfs_handle_subvol (data);
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 grub_free (data);
>     +=C2=A0 =C2=A0 =C2=A0 return NULL;
>     +=C2=A0 =C2=A0 }
>     +
>     =C2=A0 =C2=A0return data;
>     =C2=A0}
>=20
>     @@ -1660,6 +1745,91 @@ get_root (struct grub_btrfs_data *data,
>     struct grub_btrfs_key *key,
>     =C2=A0 =C2=A0return GRUB_ERR_NONE;
>     =C2=A0}
>=20
>     +static grub_err_t
>     +find_pathname(struct grub_btrfs_data *data, grub_uint64_t objectid=
,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t fs_=
root, const char *name, char **pathname)
>     +{
>     +=C2=A0 grub_err_t err;
>     +=C2=A0 struct grub_btrfs_key key =3D {
>     +=C2=A0 =C2=A0 .object_id =3D objectid,
>     +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,
>     +=C2=A0 =C2=A0 .offset =3D 0,
>     +=C2=A0 };
>     +=C2=A0 struct grub_btrfs_key key_out;
>     +=C2=A0 struct grub_btrfs_leaf_descriptor desc;
>     +=C2=A0 char *p =3D grub_strdup (name);
>     +=C2=A0 grub_disk_addr_t elemaddr;
>     +=C2=A0 grub_size_t elemsize;
>     +=C2=A0 grub_size_t alloc =3D grub_strlen(name) + 1;
>     +
>     +=C2=A0 err =3D lower_bound(data, &key, &key_out, fs_root,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &elemaddr, &elemsize, &desc, 0);
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 return grub_error(err, "lower_bound caught %d\n", er=
r);
>     +
>     +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
>     +=C2=A0 =C2=A0 next(data, &desc, &elemaddr, &elemsize, &key_out);
>     +
>     +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 "Can't find inode ref for {%"PRIuGRUB_UINT64_T
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 ", %u, %"PRIuGRUB_UINT64_T"}
>     %"PRIuGRUB_UINT64_T
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 "/%"PRIuGRUB_SIZE"\n",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 key_out.object_id, key_out.type,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 key_out.offset, elemaddr, elemsize);
>     +=C2=A0 =C2=A0 }
>     +
>     +
>     +=C2=A0 while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF &=
&
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key_out.object_id !=3D key_out.o=
ffset) {
>     +=C2=A0 =C2=A0 struct grub_btrfs_inode_ref *inode_ref;
>     +=C2=A0 =C2=A0 char *new;
>     +
>     +=C2=A0 =C2=A0 inode_ref =3D grub_malloc(elemsize + 1);
>     +=C2=A0 =C2=A0 if (!inode_ref)
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 "couldn't allocate memory for inode_ref
>     (%"PRIuGRUB_SIZE")\n", elemsize);
>     +
>     +=C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elemaddr, inod=
e_ref,
>     elemsize, 0);
>     +=C2=A0 =C2=A0 if (err)
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(err, "read_logical caught %=
d\n", err);
>     +
>     +=C2=A0 =C2=A0 alloc +=3D grub_le_to_cpu16 (inode_ref->n) + 2;
>     +=C2=A0 =C2=A0 new =3D grub_malloc(alloc);
>     +=C2=A0 =C2=A0 if (!new)
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 "couldn't allocate memory for name
>     (%"PRIuGRUB_SIZE")\n", alloc);
>     +
>     +=C2=A0 =C2=A0 grub_memcpy(new, inode_ref->name, grub_le_to_cpu16 (=
inode_ref->n));
>     +=C2=A0 =C2=A0 if (p)
>     +=C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref->n)] =3D=
 '/';
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcpy (new + grub_le_to_cpu16 (i=
node_ref->n) + 1, p);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(p);
>     +=C2=A0 =C2=A0 =C2=A0 }
>     +=C2=A0 =C2=A0 else
>     +=C2=A0 =C2=A0 =C2=A0 new[grub_le_to_cpu16 (inode_ref->n)] =3D 0;
>     +=C2=A0 =C2=A0 grub_free(inode_ref);
>     +
>     +=C2=A0 =C2=A0 p =3D new;
>     +
>     +=C2=A0 =C2=A0 key.object_id =3D key_out.offset;
>     +
>     +=C2=A0 =C2=A0 err =3D lower_bound(data, &key, &key_out, fs_root, &=
elemaddr,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &elemsize, &desc, 0);
>     +=C2=A0 =C2=A0 if (err)
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error(err, "lower_bound caught %d=
\n", err);
>     +
>     +=C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF=
)
>     +=C2=A0 =C2=A0 =C2=A0 next(data, &desc, &elemaddr, &elemsize, &key_=
out);
>     +
>     +=C2=A0 }
>     +
>     +=C2=A0 *pathname =3D p;
>     +=C2=A0 return 0;
>     +}
>     +
>     =C2=A0static grub_err_t
>     =C2=A0find_path (struct grub_btrfs_data *data,
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *path, struct g=
rub_btrfs_key *key,
>     @@ -1678,14 +1848,26 @@ find_path (struct grub_btrfs_data *data,
>     =C2=A0 =C2=A0char *origpath =3D NULL;
>     =C2=A0 =C2=A0unsigned symlinks_max =3D 32;
>=20
>     -=C2=A0 err =3D get_root (data, key, tree, type);
>     -=C2=A0 if (err)
>     -=C2=A0 =C2=A0 return err;
>     -
>     =C2=A0 =C2=A0origpath =3D grub_strdup (path);
>     =C2=A0 =C2=A0if (!origpath)
>     =C2=A0 =C2=A0 =C2=A0return grub_errno;
>=20
>     +=C2=A0 if (data->fs_tree)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;=

>     +=C2=A0 =C2=A0 =C2=A0 *tree =3D data->fs_tree;
>     +=C2=A0 =C2=A0 =C2=A0 /* This is a tree root, so everything starts =
at objectid 256 */
>     +=C2=A0 =C2=A0 =C2=A0 key->object_id =3D grub_cpu_to_le64_compile_t=
ime
>     (GRUB_BTRFS_OBJECT_ID_CHUNK);
>     +=C2=A0 =C2=A0 =C2=A0 key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
>     +=C2=A0 =C2=A0 =C2=A0 key->offset =3D 0;
>     +=C2=A0 =C2=A0 }
>     +=C2=A0 else
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 err =3D get_root (data, key, tree, type);
>     +=C2=A0 =C2=A0 =C2=A0 if (err)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0return err;
>     +=C2=A0 =C2=A0 }
>     +
>     =C2=A0 =C2=A0while (1)
>     =C2=A0 =C2=A0 =C2=A0{
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0while (path[0] =3D=3D '/')
>     @@ -1858,9 +2040,21 @@ find_path (struct grub_btrfs_data *data,
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 path =3D path_alloc =3D tmp;
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (path[0] =3D=3D '/')
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D get_root (=
data, key, tree, type);
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;=

>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (data->fs_tree)=

>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*typ=
e =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*tre=
e =3D data->fs_tree;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* T=
his is a tree root, so everything starts at
>     objectid 256 */
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-=
>object_id =3D grub_cpu_to_le64_compile_time
>     (GRUB_BTRFS_OBJECT_ID_CHUNK);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-=
>type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0key-=
>offset =3D 0;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =
=3D get_root (data, key, tree, type);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (=
err)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return err;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     @@ -2101,6 +2295,20 @@ grub_btrfs_read (grub_file_t file, char *buf=
,
>     grub_size_t len)
>     =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0data->tree, file->offset=
, buf, len);
>     =C2=A0}
>=20
>     +static char *
>     +btrfs_unparse_uuid(struct grub_btrfs_data *data)
>     +{
>     +=C2=A0 return=C2=A0 grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%=
04x%04x",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[0]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[1]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[2]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[3]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[4]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[5]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[6]),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[7]));
>     +}
>     +
>     =C2=A0static grub_err_t
>     =C2=A0grub_btrfs_uuid (grub_device_t device, char **uuid)
>     =C2=A0{
>     @@ -2112,15 +2320,7 @@ grub_btrfs_uuid (grub_device_t device, char
>     **uuid)
>     =C2=A0 =C2=A0if (!data)
>     =C2=A0 =C2=A0 =C2=A0return grub_errno;
>=20
>     -=C2=A0 *uuid =3D grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x=
%04x",
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[0]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[1]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[2]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[3]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[4]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[5]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[6]),
>     -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_be_to_cpu16 (data->sblock.uuid[7]));
>     +=C2=A0 *uuid =3D btrfs_unparse_uuid(data);
>=20
>     =C2=A0 =C2=A0grub_btrfs_unmount (data);
>=20
>     @@ -2177,6 +2377,242 @@ grub_btrfs_embed (grub_device_t device
>     __attribute__ ((unused)),
>     =C2=A0}
>     =C2=A0#endif
>=20
>     +static grub_err_t
>     +grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused)),
>     int argc,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 char **argv)
>     +{
>     +=C2=A0 grub_device_t dev;
>     +=C2=A0 char *devname;
>     +=C2=A0 struct grub_btrfs_data *data;
>     +=C2=A0 char *uuid;
>     +
>     +=C2=A0 if (argc < 1)
>     +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device na=
me required");
>     +
>     +=C2=A0 devname =3D grub_file_get_device_name(argv[0]);
>     +
>     +=C2=A0 if (!devname)
>     +=C2=A0 =C2=A0 return grub_errno;
>     +
>     +=C2=A0 dev =3D grub_device_open (devname);
>     +=C2=A0 grub_free (devname);
>     +=C2=A0 if (!dev)
>     +=C2=A0 =C2=A0 return grub_errno;
>     +
>     +=C2=A0 data =3D grub_btrfs_mount (dev);
>     +=C2=A0 if (!data)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 grub_device_close(dev);
>     +=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "fa=
iled to open fs");
>     +=C2=A0 =C2=A0 }
>     +
>     +=C2=A0 if (data->sblock.label)
>     +=C2=A0 =C2=A0 grub_printf("Label: '%s' ", data->sblock.label);
>     +=C2=A0 else
>     +=C2=A0 =C2=A0 grub_printf("Label: none ");
>     +
>     +=C2=A0 uuid =3D btrfs_unparse_uuid(data);
>     +
>     +=C2=A0 grub_printf(" uuid: %s\n\tTotal devices %" PRIuGRUB_UINT64_=
T
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 " FS bytes used %=
" PRIuGRUB_UINT64_T "\n",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0uuid, grub_cpu_to_=
le64(data->sblock.num_devices),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cpu_to_le64(d=
ata->sblock.bytes_used));
>     +
>     +=C2=A0 grub_btrfs_unmount (data);
>     +
>     +=C2=A0 return 0;
>     +}
>     +
>     +static grub_err_t
>     +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t objectid, =
grub_uint64_t offset,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_uint64_t *fs_root)
>     +{
>     +=C2=A0 grub_err_t err;
>     +=C2=A0 struct grub_btrfs_key key_in =3D {
>     +=C2=A0 =C2=A0 .object_id =3D objectid,
>     +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,
>     +=C2=A0 =C2=A0 .offset =3D offset,
>     +=C2=A0 }, key_out;
>     +=C2=A0 struct grub_btrfs_leaf_descriptor desc;
>     +=C2=A0 grub_disk_addr_t elemaddr;
>     +=C2=A0 grub_size_t elemsize;
>     +=C2=A0 struct grub_btrfs_root_item ri;
>     +
>     +=C2=A0 err =3D lower_bound(data, &key_in, &key_out, tree,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &elemaddr, &elemsize, &desc, 0);
>     +
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 return err;
>     +
>     +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || ele=
maddr =3D=3D 0)
>     +=C2=A0 =C2=A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 N_("can't find fs root for subvol
>     %"PRIuGRUB_UINT64_T"\n"),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 key_in.object_id);
>     +
>     +=C2=A0 err =3D grub_btrfs_read_logical (data, elemaddr, &ri, sizeo=
f (ri), 0);
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 return err;
>     +
>     +=C2=A0 *fs_root =3D ri.tree;
>     +
>     +=C2=A0 return GRUB_ERR_NONE;
>     +}
>     +
>     +static const struct grub_arg_option options[] =3D {
>     +=C2=A0 {"output", 'o', 0, N_("Output to a variable instead of the
>     console."),
>     +=C2=A0 =C2=A0N_("VARNAME"), ARG_TYPE_STRING},
>     +=C2=A0 {"path-only", 'p', 0, N_("Show only the path of the subvolu=
me."),
>     0, 0},
>     +=C2=A0 {"id-only", 'i', 0, N_("Show only the id of the subvolume."=
), 0, 0},
>     +=C2=A0 {0, 0, 0, 0, 0, 0}
>     +};
>     +
>     +static grub_err_t
>     +grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc, char **argv)
>     +{
>     +=C2=A0 struct grub_btrfs_data *data;
>     +=C2=A0 grub_device_t dev;
>     +=C2=A0 char *devname;
>     +=C2=A0 grub_uint64_t tree;
>     +=C2=A0 struct grub_btrfs_key key_in =3D {
>     +=C2=A0 =C2=A0 .object_id =3D grub_cpu_to_le64_compile_time
>     (GRUB_BTRFS_FS_TREE_OBJECTID),
>     +=C2=A0 =C2=A0 .type =3D GRUB_BTRFS_ROOT_REF_KEY,
>     +=C2=A0 =C2=A0 .offset =3D 0,
>     +=C2=A0 }, key_out;
>     +=C2=A0 struct grub_btrfs_leaf_descriptor desc;
>     +=C2=A0 grub_disk_addr_t elemaddr;
>     +=C2=A0 grub_uint64_t fs_root =3D 0;
>     +=C2=A0 grub_size_t elemsize;
>     +=C2=A0 grub_size_t allocated =3D 0;
>     +=C2=A0 int r =3D 0;
>     +=C2=A0 grub_err_t err;
>     +=C2=A0 char *buf =3D NULL;
>     +=C2=A0 int print =3D 1;
>     +=C2=A0 int path_only =3D ctxt->state[1].set;
>     +=C2=A0 int num_only =3D ctxt->state[2].set;
>     +=C2=A0 char *varname =3D NULL;
>     +=C2=A0 char *output =3D NULL;
>     +
>     +=C2=A0 if (ctxt->state[0].set) {
>     +=C2=A0 =C2=A0 varname =3D ctxt->state[0].arg;
>     +=C2=A0 =C2=A0 print =3D 0;
>     +=C2=A0 }
>     +
>     +=C2=A0 if (argc < 1)
>     +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device na=
me required");
>     +
>     +=C2=A0 devname =3D grub_file_get_device_name(argv[0]);
>     +=C2=A0 if (!devname)
>     +=C2=A0 =C2=A0 return grub_errno;
>     +
>     +=C2=A0 dev =3D grub_device_open (devname);
>     +=C2=A0 grub_free (devname);
>     +=C2=A0 if (!dev)
>     +=C2=A0 =C2=A0 return grub_errno;
>     +
>     +=C2=A0 data =3D grub_btrfs_mount(dev);
>     +=C2=A0 if (!data)
>     +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "could not=
 open device");
>     +
>     +=C2=A0 tree =3D data->sblock.root_tree;
>     +=C2=A0 err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_ti=
me
>     (GRUB_BTRFS_FS_TREE_OBJECTID),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0, &fs_root);
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 goto out;
>     +
>     +=C2=A0 err =3D lower_bound(data, &key_in, &key_out, tree,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &elemaddr, &elemsize, &desc, 0);
>     +
>     +=C2=A0 if (err)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 grub_btrfs_unmount(data);
>     +=C2=A0 =C2=A0 =C2=A0 return err;
>     +=C2=A0 =C2=A0 }
>     +
>     +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || elem=
addr =3D=3D 0)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &desc, &elemaddr, &elemsize,=
 &key_out);
>     +=C2=A0 =C2=A0 }
>     +
>     +=C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {
>     +=C2=A0 =C2=A0 err =3D GRUB_ERR_FILE_NOT_FOUND;
>     +=C2=A0 =C2=A0 grub_error(GRUB_ERR_FILE_NOT_FOUND, N_("can't find r=
oot refs"));
>     +=C2=A0 =C2=A0 goto out;
>     +=C2=A0 }
>     +
>     +=C2=A0 do
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 struct grub_btrfs_root_ref *ref;
>     +=C2=A0 =C2=A0 =C2=A0 char *p =3D NULL;
>     +
>     +=C2=A0 =C2=A0 =C2=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_RO=
OT_REF)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D 0;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     +
>     +=C2=A0 =C2=A0 =C2=A0 if (elemsize > allocated)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(buf);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 allocated =3D 2 * elemsize;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf =3D grub_malloc(allocated +=
 1);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!buf)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -grub_errno=
;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     +=C2=A0 =C2=A0 =C2=A0 ref =3D (struct grub_btrfs_root_ref *)buf;
>     +
>     +=C2=A0 =C2=A0 =C2=A0 err =3D grub_btrfs_read_logical(data, elemadd=
r, buf, elemsize, 0);
>     +=C2=A0 =C2=A0 =C2=A0 if (err)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D -err;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 buf[elemsize] =3D 0;
>     +
>     +=C2=A0 =C2=A0 =C2=A0 find_pathname(data, ref->dirid, fs_root, ref-=
>name, &p);
>     +
>     +=C2=A0 =C2=A0 =C2=A0 if (print)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf("ID %"PRIuGR=
UB_UINT64_T"\n", key_out.offset);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf("%s\n", p);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf("ID %"PRIuGR=
UB_UINT64_T" path %s\n",
>     key_out.offset, p);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char *old =3D output;
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (num_only)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprint=
f("%s%"PRIuGRUB_UINT64_T"\n",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: "", ke=
y_out.offset);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (path_only)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprint=
f("%s%s\n", old ?: "", p);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D grub_xasprint=
f("%sID %"PRIuGRUB_UINT64_T" path
>     %s\n",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old ?: "", ke=
y_out.offset, p);
>     +
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (old)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(old);
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }
>     +
>     +=C2=A0 =C2=A0 =C2=A0 r =3D next(data, &desc, &elemaddr, &elemsize,=
 &key_out);
>     +=C2=A0 } while(r > 0);
>     +
>     +=C2=A0 if (output)
>     +=C2=A0 =C2=A0 grub_env_set(varname, output);
>     +
>     +out:
>     +=C2=A0 free_iterator(&desc);
>     +=C2=A0 grub_btrfs_unmount(data);
>     +
>     +=C2=A0 grub_device_close (dev);
>     +
>     +=C2=A0 return 0;
>     +}
>     +
>     =C2=A0static struct grub_fs grub_btrfs_fs =3D {
>     =C2=A0 =C2=A0.name =3D "btrfs",
>     =C2=A0 =C2=A0.fs_dir =3D grub_btrfs_dir,
>     @@ -2192,12 +2628,88 @@ static struct grub_fs grub_btrfs_fs =3D {
>     =C2=A0#endif
>     =C2=A0};
>=20
>     +static grub_command_t cmd_info;
>     +static grub_extcmd_t cmd_list_subvols;
>     +
>     +static char *
>     +subvolid_set_env (struct grub_env_var *var __attribute__ ((unused)=
),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *val)
>     +{
>     +=C2=A0 unsigned long long result =3D 0;
>     +
>     +=C2=A0 grub_errno =3D GRUB_ERR_NONE;
>     +=C2=A0 if (*val)
>     +=C2=A0 =C2=A0 {
>     +=C2=A0 =C2=A0 =C2=A0 result =3D grub_strtoull(val, NULL, 10);
>     +=C2=A0 =C2=A0 =C2=A0 if (grub_errno)
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;
>     +=C2=A0 =C2=A0 }
>     +
>     +=C2=A0 grub_free (btrfs_default_subvol);
>     +=C2=A0 btrfs_default_subvol =3D NULL;
>     +=C2=A0 btrfs_default_subvolid =3D result;
>     +=C2=A0 return grub_strdup(val);
>     +}
>     +
>     +static const char *
>     +subvolid_get_env (struct grub_env_var *var __attribute__ ((unused)=
),
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 con=
st char *val __attribute__ ((unused)))
>     +{
>     +=C2=A0 if (btrfs_default_subvol)
>     +=C2=A0 =C2=A0 return grub_xasprintf("subvol:%s", btrfs_default_sub=
vol);
>     +=C2=A0 else if (btrfs_default_subvolid)
>     +=C2=A0 =C2=A0 return grub_xasprintf("%"PRIuGRUB_UINT64_T,
>     btrfs_default_subvolid);
>     +=C2=A0 else
>     +=C2=A0 =C2=A0 return "";
>     +}
>     +
>     +static char *
>     +subvol_set_env (struct grub_env_var *var __attribute__ ((unused)),=

>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char=
 *val)
>     +{
>     +=C2=A0 grub_free (btrfs_default_subvol);
>     +=C2=A0 btrfs_default_subvol =3D grub_strdup (val);
>     +=C2=A0 btrfs_default_subvolid =3D 0;
>     +=C2=A0 return grub_strdup(val);
>     +}
>     +
>     +static const char *
>     +subvol_get_env (struct grub_env_var *var __attribute__ ((unused)),=

>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char=
 *val __attribute__ ((unused)))
>     +{
>     +=C2=A0 if (btrfs_default_subvol)
>     +=C2=A0 =C2=A0 return btrfs_default_subvol;
>     +=C2=A0 else if (btrfs_default_subvolid)
>     +=C2=A0 =C2=A0 return grub_xasprintf("subvolid:%" PRIuGRUB_UINT64_T=
,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 btrfs_default_subvolid);
>     +=C2=A0 else
>     +=C2=A0 =C2=A0 return "";
>     +}
>     +
>     =C2=A0GRUB_MOD_INIT (btrfs)
>     =C2=A0{
>     =C2=A0 =C2=A0grub_fs_register (&grub_btrfs_fs);
>     +=C2=A0 cmd_info =3D grub_register_command("btrfs-info", grub_cmd_b=
trfs_info,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "DEVICE",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "Print BtrFS info ab=
out DEVICE.");
>     +=C2=A0 cmd_list_subvols =3D grub_register_extcmd("btrfs-list-subvo=
ls",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 grub_cmd_btrfs_list_subvols, 0,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 "[-p|-n] [-o var] DEVICE",
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 "Print list of BtrFS
>     subvolumes on "
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 "DEVICE.", options);
>     +=C2=A0 grub_register_variable_hook ("btrfs_subvol", subvol_get_env=
,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvol_set_env);
>     +=C2=A0 grub_register_variable_hook ("btrfs_subvolid", subvolid_get=
_env,
>     +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0subvolid_set_env);
>     =C2=A0}
>=20
>     =C2=A0GRUB_MOD_FINI (btrfs)
>     =C2=A0{
>     +=C2=A0 grub_register_variable_hook ("btrfs_subvol", NULL, NULL);
>     +=C2=A0 grub_register_variable_hook ("btrfs_subvolid", NULL, NULL);=

>     +=C2=A0 grub_unregister_command (cmd_info);
>     +=C2=A0 grub_unregister_extcmd (cmd_list_subvols);
>     =C2=A0 =C2=A0grub_fs_unregister (&grub_btrfs_fs);
>     =C2=A0}
>     +
>     +// vim: si et sw=3D2:
>     diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h
>     index 9d93fb6c1..234ad9767 100644
>     --- a/include/grub/btrfs.h
>     +++ b/include/grub/btrfs.h
>     @@ -29,6 +29,7 @@ enum
>     =C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,
>     =C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,
>     =C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,
>     +=C2=A0 =C2=A0 GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,
>     =C2=A0 =C2=A0 =C2=A0GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4
>     =C2=A0 =C2=A0};
>=20
>     --=20
>     2.26.2
>=20
>=20
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20


--=20
Jeff Mahoney
Director, SUSE Labs Data & Performance


--pGrPmKGi7mHMMeCHysilrA6Lx4xp9pYxg--

--uFX4Dn6T8myjr4rEXGOAoW4HGFuwyJx09
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Comment: GPGTools - http://gpgtools.org

iQIzBAEBCAAdFiEE8wzgbmZ74SnKPwtDHntLYyF55bIFAl8LIaQACgkQHntLYyF5
5bKKgw//ZYUnfi/O9TC2ulkFI5bVdkmO0Zzjhg2/6QqBCnP59uVqhSaL4drKrK7b
2o8cGKGSGvXlSAirkaH26OrUlUfs1eNyNuXwuJRHuf509vLbVjOhyPYKo0UCGDp4
CEuOKRZlqbvpMkuMkN9xT2r7Xo53KqXKI9e7zP7Sq5O5mfEXxQi+5BiG19DbhSeK
HbvrAITPFcOZk8l9dpyNpAoVMb9WYkhvLs7KizQWz19rtv7RGTh1ByFhR+D0wkw5
u4R68UMASo7sW8ugmeaG6SFBGJUVFVDCBHihfgQbnab4/GeSvDTkCzJUNmQqq2T0
F2xNIPbX6R2n/B82IaKmrhgMGUfK/8QPAJdPH3srqKkS2n6BYltVb3EV6qjw1Vot
JU+db1JvK4t55WOHHCODlQPX4EKU/gkYhsd6ufBvejtxThW+9rd6KmZWBzB3LJ7P
0c3JgHPgMb+MV3iKJCo5/PYqrVp5NXaJ7rxNBVfd4V4NGTDMKNIh6U9j19URy4Hq
AuBSGnbk4l/gT+NR4H6Eq7/1ePag3TY+bpESpgnO5C9jKAau283R1KKHnXeOvbmF
EC2Mbwiib+dteqGJrIacqKBJUTfQ+wl4DO2RLD+s7ZWAV5Jzwjr1SKFesQ0iBP7u
VMgyo5W7LEBSoYChMzd00ZBZYxuerDQb6xsK7R8vwzgEUjDLcVo=
=xmJr
-----END PGP SIGNATURE-----

--uFX4Dn6T8myjr4rEXGOAoW4HGFuwyJx09--

