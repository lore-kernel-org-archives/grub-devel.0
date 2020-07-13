Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1juuBD-00007r-Qv
	for mharc-grub-devel@gnu.org; Mon, 13 Jul 2020 04:51:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50364)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1juuBC-000062-44
 for grub-devel@gnu.org; Mon, 13 Jul 2020 04:51:18 -0400
Received: from de-smtp-delivery-102.mimecast.com ([62.140.7.102]:53547)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1juuB8-0001qu-Aj
 for grub-devel@gnu.org; Mon, 13 Jul 2020 04:51:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1594630270;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JYUeSlw44WHBZO3JZXHSI6Sg0TN1MgzxCx+tkgW7l2A=;
 b=NVto3xMjbcbqhXtEZTcReuaZAy4ROt7hyxBmESDsTp//CMUZE2rcO9qlybv/xKgZ6E2rKj
 TglB5YuDtXc1BTIo9IAMyAayhlDXjAVxhUVRitgelVT+nlkWMK/SsOs19nhkMCPwTUnQKW
 b0DOxhBcbEqv+gK8LEtVdoArLvaBYio=
Received: from EUR05-VI1-obe.outbound.protection.outlook.com
 (mail-vi1eur05lp2168.outbound.protection.outlook.com [104.47.17.168])
 (Using TLS) by relay.mimecast.com with ESMTP id
 de-mta-10-PdayF-g3OQiXVVKrsi2mxQ-1; Mon, 13 Jul 2020 10:51:08 +0200
X-MC-Unique: PdayF-g3OQiXVVKrsi2mxQ-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JI1MW08lKNAuY9yfyAOi2P/a42sACmLtm8w1TAVLJZ8ETZ/d0neLeb1587c8HohFgqVtqMwcUc+++FbxhE/lJfKJhExFXIWHJjjwrBatWCzGyTn6wacPjhm7Rz6V/5yKnCWoRRtTlK8NA8Ezfjjxp0zitwfj+ShEUYz5CrFl4DlOWaK5RZEDokFVWVEKdFKcjpMyUlY4VUHbqeG2MCDHYJR+42SZecjIWNS0mrewJrxq7HuWTNdf3eDBsrKamSyym1X/HskBAxjGyfLJhi5n0FyGzp+vhvov3LPxtAdGI7dt+enKpyGjoaMTuj2hR3P2++/MvgLweSJn1PPlfNbgNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aefqKyE/rO8QTOrZx+rAxR3UvTk1WL40urDhYTmqPyY=;
 b=euCqKc4K6tNB0SfuW6efPBXrn7aRyCT76RtpBu7a/j+8pTX6pPQN0bJDMe3LZW7r9tRB7b/ZqxpufOX3DntkyMRygEdP4sy7a4p2qv5xChcaVVbygpZuN9LSg1m4awlNZjkLkwn7Z4VuI+h+gvu9GK2GcnXOtg2sm2avhtHKkw+qUhXTI4Nw/Hu2TSoT1EBosMCrFwJYDIss1Pte9FqKanIDEeRbkbMLN7uGnHqIRwKuhwWnNsJym5MID2jg2LM/IdCRtNmiFUen57B3a4TKs1cRDnSoKYT6EL9rlXS9PhD4H/LJmjkGoMOIOlO2GuM2IGPOKTBSINlhrhH97aflmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=suse.com;
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com (2603:10a6:803:57::28)
 by VI1PR04MB5440.eurprd04.prod.outlook.com (2603:10a6:803:ce::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3174.22; Mon, 13 Jul
 2020 08:51:07 +0000
Received: from VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::381e:6338:c299:3a90]) by VI1PR04MB4991.eurprd04.prod.outlook.com
 ([fe80::381e:6338:c299:3a90%3]) with mapi id 15.20.3174.025; Mon, 13 Jul 2020
 08:51:07 +0000
Date: Mon, 13 Jul 2020 16:50:57 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub2/btrfs: Add ability to boot from subvolumes
Message-ID: <20200713085057.GA13535@mercury>
References: <20200711035159.16400-1-jeffm@suse.com>
 <CAEaD8JNWbp8fSTm9HuOLQvDGc3xqo_3K6LRk6CT-i4Ryftg3ZA@mail.gmail.com>
 <4adae4db-3c27-a0c5-70d1-db426e24afd5@suse.com>
 <dd0baf00-da79-2a01-f9c8-7bd8f82f48fe@gmail.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <dd0baf00-da79-2a01-f9c8-7bd8f82f48fe@gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HKAPR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:203:c8::6) To VI1PR04MB4991.eurprd04.prod.outlook.com
 (2603:10a6:803:57::28)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b400:e260:71ca:7cd9:2bdb:ffd5:d8a4) by
 HKAPR03CA0001.apcprd03.prod.outlook.com (2603:1096:203:c8::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3195.9 via Frontend Transport; Mon, 13 Jul 2020 08:51:06 +0000
X-Originating-IP: [2001:b400:e260:71ca:7cd9:2bdb:ffd5:d8a4]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 3deb63a4-6f13-49ce-1a86-08d82709e1d4
X-MS-TrafficTypeDiagnostic: VI1PR04MB5440:
X-Microsoft-Antispam-PRVS: <VI1PR04MB544007805D70741928E262E3AB600@VI1PR04MB5440.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:983;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 1diwfjEFjo/pjyOkP+QJbu/8u6qKTpcFaHYzjixH6PyYaJMopBIH0R7L/AxVQSwBJfOhB3jeLfvH4/wcXAaiAweSasohmLLFm01pjPLC3TSmDrH4zoC8ya+2NAQmEAmgdKZVvID0cTsINnT420298VTgBMJDfWsqSSxxR5NYXzkHlQbYwdiCAJr21napgrJ0d8vhAjb2UJSP++2AyLdO7m5K5ju7l3tCRfolDwwlC/mHNQ6NK3eDsNQGRc6QsegY/G/7YFXWKmbeABMBDMDXyMHj1Z0p+aKVvvHYFupT/Q/KViUisvviv5z0WGYIaiUO8Q7Ug739sq4fXUAyqTQJ3e7o7AopgxOKpMZ94XoOA1t7r9h++mizLiLiSQV897/Agrc5EF0GHuuonbBntwzCtA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:VI1PR04MB4991.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(376002)(396003)(346002)(366004)(136003)(39860400002)(5660300002)(33656002)(6666004)(33716001)(9576002)(86362001)(16799955002)(8676002)(66946007)(52116002)(66556008)(316002)(478600001)(66476007)(16526019)(186003)(6496006)(2906002)(83380400001)(53546011)(30864003)(9686003)(8936002)(966005)(55016002)(6916009)(1076003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: 0I+OHC8eabBYrSoU/83CHn9YDuJgcglulQSxZRUeGkC6YsyqEoAp5nY7T89F8W0eDhokQsTEeDeGj6QQafUbTWarcwMW3BcDG9kERETzppybXW+I4N6ir0mpu4f+zCEAclHGFEwTRrFbikvaDuB3oAVWjuQWsNV6KVN0avB3za8Iu4ONv51+1d69pXYZGHmVw3FvYTT4XNjsdObD+hMdmMfWk0t5o7CMEucvjmXWZuKLpd9+HyXjNm9AzZ7maj6gni5wP1DdJIDIFXmyLGaCECb8k8Fd3PdkRnE2NhE1q1dbI+TEOiyoAXVTm4Y7VSOTglaM7ylz/99CJkX2P825aCro6VSdUVyJ1QHTvGQ/lv6XbugAKiimFK6C+L5y1vM1Iqrh2jBayIMIwC0SvxySNhpapUsJ0Ue/lhy63iGgMFYBPZFYTf+4qtnxJspa321g5n9Z5PDsBDjLP/FeTnejvC1sKy1AbmXYzmla/Yn62v3SdwWObXaZEmHXmePfEx1yjfjWIIDc44VQYjkKuOEny5hAubCTXdHQBD/KD88WDSQ=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3deb63a4-6f13-49ce-1a86-08d82709e1d4
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB4991.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Jul 2020 08:51:07.5684 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O7eGnzkcS428oGZ2ETsAc6ajPSozQb6Ii+VWqY+Ghw9K11PDEwFYtKsUYx+t16Nl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB5440
Received-SPF: pass client-ip=62.140.7.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/13 04:51:10
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 13 Jul 2020 08:51:18 -0000

Besides Jeff's patch, we had been using patch to have grub booting from
default subvolume with the path relative to it, rather than booting from
real root and using absoute path [1].

[1] http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D82591fa6e7941efe=
2723a23cb1d924dfe0641974

IMHO grub should view btrfs and it's subvolumes as a collection of
bootable systems and snapshots, hence the default one to boot is
selectable via `btrfs set-default`. Having it always refer to real root
could make things simpler as everything could work the same way like
tractional filesystems, but is also rendering the btrfs
subvolume/snapshot booting feature very hard to come by.

Could we please consider to reverting the commit ?

Thanks,
Michael

On Mon, Jul 13, 2020 at 09:14:30AM +0200, Thomas Schneider wrote:
> Hello,
>=20
> in order to answer questions why this feature is needed I'll re-post my
> original feature request.
>=20
> Grub is booting the default subvolume in BTRFS w/o any manual
> modification in Grub configuration.
>=20
> Current situation:
> Booting a snapshot created with Snapper
> <https://wiki.archlinux.org/index.php/Snapper> is not possible w/o
> modifying the Grub entries.
> This is related to the Snapper functionality that creates a ro snapshot
> that must be booted and then creates another rw snapshot of the
> currently booted ro snapshot. Then Grub configuration must be recreated
> to reflect the newly created rw snapshot.
>=20
> Available solution:
> In OpenSuse Grub is always booting the default snapshot and hereby Grub
> configuration must not be adjusted.
> To my understanding OpenSuse uses a patched Grub.
>=20
> Regards
> Thomas
>=20
> Am 12.07.2020 um 16:43 schrieb Jeff Mahoney:
> > On 7/11/20 7:09 AM, Vladimir 'phcoder' Serbinenko wrote:
> >> Why is this patch needed? Can't subvolumes be reached from real root?
> >> Isn't autogenerated grub.cfg use the names based on real root
> > We use it to boot from snapshots, which include the grub configs (thoug=
h
> > not grub itself).  It allows all pathnames to be relative to the root o=
f
> > the subvolume so we can set btrfs_subvol to the snapshot and load the
> > grub config from the snapshot without having to modify it at any point.
> >
> > -Jeff
> >
> >
> >> On Sat, Jul 11, 2020, 05:52 <jeffm@suse.com <mailto:jeffm@suse.com>> w=
rote:
> >>
> >>     From: Jeff Mahoney <jeffm@suse.com <mailto:jeffm@suse.com>>
> >>
> >>     This patch adds the ability to specify a different root on a btrfs
> >>     filesystem too boot from other than the default one.
> >>
> >>     btrfs-list-snapshots <dev> will list the subvolumes available on t=
he
> >>     filesystem.
> >>
> >>     set btrfs_subvol=3D<path> and set btrfs_subvolid=3D<subvolid> will=
 specify
> >>     which subvolume to use and any pathnames provided with either of t=
hose
> >>     variables set will start using that root. If the subvolume or
> >>     subvolume id
> >>     doesn't exist, then an error case will result.
> >>
> >>     It is possible to boot into a separate GRUB instance by exporting =
the
> >>     variable and loading the config file from the subvolume.
> >>
> >>     Signed-off-by: Jeff Mahoney <jeffm@suse.com <mailto:jeffm@suse.com=
>>
> >>     ---
> >>     =A0grub-core/fs/btrfs.c | 548 ++++++++++++++++++++++++++++++++++++=
+++++--
> >>     =A0include/grub/btrfs.h |=A0 =A01 +
> >>     =A02 files changed, 531 insertions(+), 18 deletions(-)
> >>
> >>     diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> >>     index 63f9657a6..fda4302b4 100644
> >>     --- a/grub-core/fs/btrfs.c
> >>     +++ b/grub-core/fs/btrfs.c
> >>     @@ -40,6 +40,9 @@
> >>     =A0#include <grub/btrfs.h>
> >>     =A0#include <grub/crypto.h>
> >>     =A0#include <grub/diskfilter.h>
> >>     +#include <grub/command.h>
> >>     +#include <grub/env.h>
> >>     +#include <grub/extcmd.h>
> >>
> >>     =A0GRUB_MOD_LICENSE ("GPLv3+");
> >>
> >>     @@ -78,9 +81,11 @@ struct grub_btrfs_superblock
> >>     =A0 =A0grub_uint64_t generation;
> >>     =A0 =A0grub_uint64_t root_tree;
> >>     =A0 =A0grub_uint64_t chunk_tree;
> >>     -=A0 grub_uint8_t dummy2[0x20];
> >>     +=A0 grub_uint8_t dummy2[0x18];
> >>     +=A0 grub_uint64_t bytes_used;
> >>     =A0 =A0grub_uint64_t root_dir_objectid;
> >>     -=A0 grub_uint8_t dummy3[0x41];
> >>     +=A0 grub_uint64_t num_devices;
> >>     +=A0 grub_uint8_t dummy3[0x39];
> >>     =A0 =A0struct grub_btrfs_device this_device;
> >>     =A0 =A0char label[0x100];
> >>     =A0 =A0grub_uint8_t dummy4[0x100];
> >>     @@ -120,6 +125,7 @@ struct grub_btrfs_data
> >>     =A0 =A0grub_uint64_t exttree;
> >>     =A0 =A0grub_size_t extsize;
> >>     =A0 =A0struct grub_btrfs_extent_data *extent;
> >>     +=A0 grub_uint64_t fs_tree;
> >>     =A0};
> >>
> >>     =A0struct grub_btrfs_chunk_item
> >>     @@ -190,6 +196,14 @@ struct grub_btrfs_leaf_descriptor
> >>     =A0 =A0} *data;
> >>     =A0};
> >>
> >>     +struct grub_btrfs_root_ref
> >>     +{
> >>     +=A0 grub_uint64_t dirid;
> >>     +=A0 grub_uint64_t sequence;
> >>     +=A0 grub_uint16_t name_len;
> >>     +=A0 const char name[0];
> >>     +} __attribute__ ((packed));
> >>     +
> >>     =A0struct grub_btrfs_time
> >>     =A0{
> >>     =A0 =A0grub_int64_t sec;
> >>     @@ -235,6 +249,14 @@ struct grub_btrfs_extent_data
> >>
> >>     =A0#define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
> >>
> >>     +#define GRUB_BTRFS_ROOT_TREE_OBJECTID 1ULL
> >>     +#define GRUB_BTRFS_FS_TREE_OBJECTID 5ULL
> >>     +#define GRUB_BTRFS_ROOT_REF_KEY=A0 =A0 =A0156
> >>     +#define GRUB_BTRFS_ROOT_ITEM_KEY=A0 =A0 =A0132
> >>     +
> >>     +static grub_uint64_t btrfs_default_subvolid =3D 0;
> >>     +static char *btrfs_default_subvol =3D NULL;
> >>     +
> >>     =A0static grub_disk_addr_t superblock_sectors[] =3D { 64 * 2, 64 *=
 1024 * 2,
> >>     =A0 =A0256 * 1048576 * 2, 1048576ULL * 1048576ULL * 2
> >>     =A0};
> >>     @@ -1160,6 +1182,62 @@ grub_btrfs_read_logical (struct
> >>     grub_btrfs_data *data, grub_disk_addr_t addr,
> >>     =A0 =A0return GRUB_ERR_NONE;
> >>     =A0}
> >>
> >>     +static grub_err_t
> >>     +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_uint64_t objectid, grub_uint64_t off=
set,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_uint64_t *fs_root);
> >>     +
> >>     +static grub_err_t
> >>     +lookup_root_by_id(struct grub_btrfs_data *data, grub_uint64_t id)
> >>     +{
> >>     +=A0 grub_err_t err;
> >>     +=A0 grub_uint64_t tree;
> >>     +
> >>     +=A0 err =3D get_fs_root(data, data->sblock.root_tree, id, -1, &tr=
ee);
> >>     +=A0 if (!err)
> >>     +=A0 =A0 data->fs_tree =3D tree;
> >>     +=A0 return err;
> >>     +}
> >>     +
> >>     +static grub_err_t
> >>     +find_path (struct grub_btrfs_data *data,
> >>     +=A0 =A0 =A0 =A0 =A0 const char *path, struct grub_btrfs_key *key,
> >>     +=A0 =A0 =A0 =A0 =A0 grub_uint64_t *tree, grub_uint8_t *type);
> >>     +
> >>     +static grub_err_t
> >>     +lookup_root_by_name(struct grub_btrfs_data *data, const char *pat=
h)
> >>     +{
> >>     +=A0 grub_err_t err;
> >>     +=A0 grub_uint64_t tree =3D 0;
> >>     +=A0 grub_uint8_t type;
> >>     +=A0 struct grub_btrfs_key key;
> >>     +
> >>     +=A0 err =3D find_path (data, path, &key, &tree, &type);
> >>     +=A0 if (err)
> >>     +=A0 =A0 =A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND, "couldn't =
locate
> >>     %s\n", path);
> >>     +
> >>     +=A0 if (key.object_id !=3D grub_cpu_to_le64_compile_time
> >>     (GRUB_BTRFS_OBJECT_ID_CHUNK) || tree =3D=3D 0)
> >>     +=A0 =A0 return grub_error(GRUB_ERR_BAD_FILE_TYPE, "%s: not a
> >>     subvolume\n", path);
> >>     +
> >>     +=A0 data->fs_tree =3D tree;
> >>     +=A0 return GRUB_ERR_NONE;
> >>     +}
> >>     +
> >>     +static grub_err_t
> >>     +btrfs_handle_subvol(struct grub_btrfs_data *data __attribute__
> >>     ((unused)))
> >>     +{
> >>     +=A0 if (btrfs_default_subvol)
> >>     +=A0 =A0 return lookup_root_by_name(data, btrfs_default_subvol);
> >>     +
> >>     +=A0 if (btrfs_default_subvolid)
> >>     +=A0 =A0 return lookup_root_by_id(data, btrfs_default_subvolid);
> >>     +
> >>     +=A0 data->fs_tree =3D 0;
> >>     +
> >>     +=A0 return GRUB_ERR_NONE;
> >>     +}
> >>     +
> >>     +
> >>     =A0static struct grub_btrfs_data *
> >>     =A0grub_btrfs_mount (grub_device_t dev)
> >>     =A0{
> >>     @@ -1195,6 +1273,13 @@ grub_btrfs_mount (grub_device_t dev)
> >>     =A0 =A0data->devices_attached[0].dev =3D dev;
> >>     =A0 =A0data->devices_attached[0].id =3D data->sblock.this_device.d=
evice_id;
> >>
> >>     +=A0 err =3D btrfs_handle_subvol (data);
> >>     +=A0 if (err)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 grub_free (data);
> >>     +=A0 =A0 =A0 return NULL;
> >>     +=A0 =A0 }
> >>     +
> >>     =A0 =A0return data;
> >>     =A0}
> >>
> >>     @@ -1660,6 +1745,91 @@ get_root (struct grub_btrfs_data *data,
> >>     struct grub_btrfs_key *key,
> >>     =A0 =A0return GRUB_ERR_NONE;
> >>     =A0}
> >>
> >>     +static grub_err_t
> >>     +find_pathname(struct grub_btrfs_data *data, grub_uint64_t objecti=
d,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_uint64_t fs_root, const char *na=
me, char **pathname)
> >>     +{
> >>     +=A0 grub_err_t err;
> >>     +=A0 struct grub_btrfs_key key =3D {
> >>     +=A0 =A0 .object_id =3D objectid,
> >>     +=A0 =A0 .type =3D GRUB_BTRFS_ITEM_TYPE_INODE_REF,
> >>     +=A0 =A0 .offset =3D 0,
> >>     +=A0 };
> >>     +=A0 struct grub_btrfs_key key_out;
> >>     +=A0 struct grub_btrfs_leaf_descriptor desc;
> >>     +=A0 char *p =3D grub_strdup (name);
> >>     +=A0 grub_disk_addr_t elemaddr;
> >>     +=A0 grub_size_t elemsize;
> >>     +=A0 grub_size_t alloc =3D grub_strlen(name) + 1;
> >>     +
> >>     +=A0 err =3D lower_bound(data, &key, &key_out, fs_root,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &elemaddr, &elemsize, &de=
sc, 0);
> >>     +=A0 if (err)
> >>     +=A0 =A0 return grub_error(err, "lower_bound caught %d\n", err);
> >>     +
> >>     +=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> >>     +=A0 =A0 next(data, &desc, &elemaddr, &elemsize, &key_out);
> >>     +
> >>     +=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "Can't find inode=
 ref for {%"PRIuGRUB_UINT64_T
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 ", %u, %"PRIuGRUB=
_UINT64_T"}
> >>     %"PRIuGRUB_UINT64_T
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "/%"PRIuGRUB_SIZE=
"\n",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 key_out.object_id=
, key_out.type,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 key_out.offset, e=
lemaddr, elemsize);
> >>     +=A0 =A0 }
> >>     +
> >>     +
> >>     +=A0 while (key_out.type =3D=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF &&
> >>     +=A0 =A0 =A0 =A0 =A0key_out.object_id !=3D key_out.offset) {
> >>     +=A0 =A0 struct grub_btrfs_inode_ref *inode_ref;
> >>     +=A0 =A0 char *new;
> >>     +
> >>     +=A0 =A0 inode_ref =3D grub_malloc(elemsize + 1);
> >>     +=A0 =A0 if (!inode_ref)
> >>     +=A0 =A0 =A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "couldn't allocat=
e memory for inode_ref
> >>     (%"PRIuGRUB_SIZE")\n", elemsize);
> >>     +
> >>     +=A0 =A0 err =3D grub_btrfs_read_logical(data, elemaddr, inode_ref=
,
> >>     elemsize, 0);
> >>     +=A0 =A0 if (err)
> >>     +=A0 =A0 =A0 return grub_error(err, "read_logical caught %d\n", er=
r);
> >>     +
> >>     +=A0 =A0 alloc +=3D grub_le_to_cpu16 (inode_ref->n) + 2;
> >>     +=A0 =A0 new =3D grub_malloc(alloc);
> >>     +=A0 =A0 if (!new)
> >>     +=A0 =A0 =A0 return grub_error(GRUB_ERR_OUT_OF_MEMORY,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "couldn't allocat=
e memory for name
> >>     (%"PRIuGRUB_SIZE")\n", alloc);
> >>     +
> >>     +=A0 =A0 grub_memcpy(new, inode_ref->name, grub_le_to_cpu16 (inode=
_ref->n));
> >>     +=A0 =A0 if (p)
> >>     +=A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 new[grub_le_to_cpu16 (inode_ref->n)] =3D '/';
> >>     +=A0 =A0 =A0 =A0 grub_strcpy (new + grub_le_to_cpu16 (inode_ref->n=
) + 1, p);
> >>     +=A0 =A0 =A0 =A0 grub_free(p);
> >>     +=A0 =A0 =A0 }
> >>     +=A0 =A0 else
> >>     +=A0 =A0 =A0 new[grub_le_to_cpu16 (inode_ref->n)] =3D 0;
> >>     +=A0 =A0 grub_free(inode_ref);
> >>     +
> >>     +=A0 =A0 p =3D new;
> >>     +
> >>     +=A0 =A0 key.object_id =3D key_out.offset;
> >>     +
> >>     +=A0 =A0 err =3D lower_bound(data, &key, &key_out, fs_root, &elema=
ddr,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &elemsize, &desc, 0);
> >>     +=A0 =A0 if (err)
> >>     +=A0 =A0 =A0 return grub_error(err, "lower_bound caught %d\n", err=
);
> >>     +
> >>     +=A0 =A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_INODE_REF)
> >>     +=A0 =A0 =A0 next(data, &desc, &elemaddr, &elemsize, &key_out);
> >>     +
> >>     +=A0 }
> >>     +
> >>     +=A0 *pathname =3D p;
> >>     +=A0 return 0;
> >>     +}
> >>     +
> >>     =A0static grub_err_t
> >>     =A0find_path (struct grub_btrfs_data *data,
> >>     =A0 =A0 =A0 =A0 =A0 =A0const char *path, struct grub_btrfs_key *ke=
y,
> >>     @@ -1678,14 +1848,26 @@ find_path (struct grub_btrfs_data *data,
> >>     =A0 =A0char *origpath =3D NULL;
> >>     =A0 =A0unsigned symlinks_max =3D 32;
> >>
> >>     -=A0 err =3D get_root (data, key, tree, type);
> >>     -=A0 if (err)
> >>     -=A0 =A0 return err;
> >>     -
> >>     =A0 =A0origpath =3D grub_strdup (path);
> >>     =A0 =A0if (!origpath)
> >>     =A0 =A0 =A0return grub_errno;
> >>
> >>     +=A0 if (data->fs_tree)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
> >>     +=A0 =A0 =A0 *tree =3D data->fs_tree;
> >>     +=A0 =A0 =A0 /* This is a tree root, so everything starts at objec=
tid 256 */
> >>     +=A0 =A0 =A0 key->object_id =3D grub_cpu_to_le64_compile_time
> >>     (GRUB_BTRFS_OBJECT_ID_CHUNK);
> >>     +=A0 =A0 =A0 key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
> >>     +=A0 =A0 =A0 key->offset =3D 0;
> >>     +=A0 =A0 }
> >>     +=A0 else
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 err =3D get_root (data, key, tree, type);
> >>     +=A0 =A0 =A0 if (err)
> >>     +=A0 =A0 =A0 =A0return err;
> >>     +=A0 =A0 }
> >>     +
> >>     =A0 =A0while (1)
> >>     =A0 =A0 =A0{
> >>     =A0 =A0 =A0 =A0while (path[0] =3D=3D '/')
> >>     @@ -1858,9 +2040,21 @@ find_path (struct grub_btrfs_data *data,
> >>     =A0 =A0 =A0 =A0 =A0 path =3D path_alloc =3D tmp;
> >>     =A0 =A0 =A0 =A0 =A0 if (path[0] =3D=3D '/')
> >>     =A0 =A0 =A0 =A0 =A0 =A0 {
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0err =3D get_root (data, key, tree, typ=
e);
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0if (err)
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return err;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0if (data->fs_tree)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0{
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0*type =3D GRUB_BTRFS_DIR_ITEM_=
TYPE_DIRECTORY;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0*tree =3D data->fs_tree;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0/* This is a tree root, so eve=
rything starts at
> >>     objectid 256 */
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0key->object_id =3D grub_cpu_to=
_le64_compile_time
> >>     (GRUB_BTRFS_OBJECT_ID_CHUNK);
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0key->type =3D GRUB_BTRFS_ITEM_=
TYPE_DIR_ITEM;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0key->offset =3D 0;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0else
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0{
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0err =3D get_root (data, key, t=
ree, type);
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (err)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return err;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> >>     =A0 =A0 =A0 =A0 =A0 =A0 }
> >>     =A0 =A0 =A0 =A0 =A0 continue;
> >>     =A0 =A0 =A0 =A0 }
> >>     @@ -2101,6 +2295,20 @@ grub_btrfs_read (grub_file_t file, char *bu=
f,
> >>     grub_size_t len)
> >>     =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0data->tree, file->offset, buf, len);
> >>     =A0}
> >>
> >>     +static char *
> >>     +btrfs_unparse_uuid(struct grub_btrfs_data *data)
> >>     +{
> >>     +=A0 return=A0 grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%0=
4x",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[0]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[1]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[2]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[3]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[4]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[5]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[6]),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[7]));
> >>     +}
> >>     +
> >>     =A0static grub_err_t
> >>     =A0grub_btrfs_uuid (grub_device_t device, char **uuid)
> >>     =A0{
> >>     @@ -2112,15 +2320,7 @@ grub_btrfs_uuid (grub_device_t device, char
> >>     **uuid)
> >>     =A0 =A0if (!data)
> >>     =A0 =A0 =A0return grub_errno;
> >>
> >>     -=A0 *uuid =3D grub_xasprintf ("%04x%04x-%04x-%04x-%04x-%04x%04x%0=
4x",
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[0]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[1]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[2]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[3]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[4]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[5]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[6]),
> >>     -=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_be_to_cpu=
16 (data->sblock.uuid[7]));
> >>     +=A0 *uuid =3D btrfs_unparse_uuid(data);
> >>
> >>     =A0 =A0grub_btrfs_unmount (data);
> >>
> >>     @@ -2177,6 +2377,242 @@ grub_btrfs_embed (grub_device_t device
> >>     __attribute__ ((unused)),
> >>     =A0}
> >>     =A0#endif
> >>
> >>     +static grub_err_t
> >>     +grub_cmd_btrfs_info (grub_command_t cmd __attribute__ ((unused)),
> >>     int argc,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 char **argv)
> >>     +{
> >>     +=A0 grub_device_t dev;
> >>     +=A0 char *devname;
> >>     +=A0 struct grub_btrfs_data *data;
> >>     +=A0 char *uuid;
> >>     +
> >>     +=A0 if (argc < 1)
> >>     +=A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name re=
quired");
> >>     +
> >>     +=A0 devname =3D grub_file_get_device_name(argv[0]);
> >>     +
> >>     +=A0 if (!devname)
> >>     +=A0 =A0 return grub_errno;
> >>     +
> >>     +=A0 dev =3D grub_device_open (devname);
> >>     +=A0 grub_free (devname);
> >>     +=A0 if (!dev)
> >>     +=A0 =A0 return grub_errno;
> >>     +
> >>     +=A0 data =3D grub_btrfs_mount (dev);
> >>     +=A0 if (!data)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 grub_device_close(dev);
> >>     +=A0 =A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "failed to =
open fs");
> >>     +=A0 =A0 }
> >>     +
> >>     +=A0 if (data->sblock.label)
> >>     +=A0 =A0 grub_printf("Label: '%s' ", data->sblock.label);
> >>     +=A0 else
> >>     +=A0 =A0 grub_printf("Label: none ");
> >>     +
> >>     +=A0 uuid =3D btrfs_unparse_uuid(data);
> >>     +
> >>     +=A0 grub_printf(" uuid: %s\n\tTotal devices %" PRIuGRUB_UINT64_T
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 " FS bytes used %" PRIuGRUB_UINT64_T =
"\n",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0uuid, grub_cpu_to_le64(data->sblock.nu=
m_devices),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0grub_cpu_to_le64(data->sblock.bytes_us=
ed));
> >>     +
> >>     +=A0 grub_btrfs_unmount (data);
> >>     +
> >>     +=A0 return 0;
> >>     +}
> >>     +
> >>     +static grub_err_t
> >>     +get_fs_root(struct grub_btrfs_data *data, grub_uint64_t tree,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_uint64_t objectid, grub_uint64_t off=
set,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_uint64_t *fs_root)
> >>     +{
> >>     +=A0 grub_err_t err;
> >>     +=A0 struct grub_btrfs_key key_in =3D {
> >>     +=A0 =A0 .object_id =3D objectid,
> >>     +=A0 =A0 .type =3D GRUB_BTRFS_ROOT_ITEM_KEY,
> >>     +=A0 =A0 .offset =3D offset,
> >>     +=A0 }, key_out;
> >>     +=A0 struct grub_btrfs_leaf_descriptor desc;
> >>     +=A0 grub_disk_addr_t elemaddr;
> >>     +=A0 grub_size_t elemsize;
> >>     +=A0 struct grub_btrfs_root_item ri;
> >>     +
> >>     +=A0 err =3D lower_bound(data, &key_in, &key_out, tree,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &elemaddr, &elemsize, &de=
sc, 0);
> >>     +
> >>     +=A0 if (err)
> >>     +=A0 =A0 return err;
> >>     +
> >>     +=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM || elema=
ddr =3D=3D 0)
> >>     +=A0 =A0 return grub_error(GRUB_ERR_FILE_NOT_FOUND,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 N_("can't find fs root fo=
r subvol
> >>     %"PRIuGRUB_UINT64_T"\n"),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 key_in.object_id);
> >>     +
> >>     +=A0 err =3D grub_btrfs_read_logical (data, elemaddr, &ri, sizeof =
(ri), 0);
> >>     +=A0 if (err)
> >>     +=A0 =A0 return err;
> >>     +
> >>     +=A0 *fs_root =3D ri.tree;
> >>     +
> >>     +=A0 return GRUB_ERR_NONE;
> >>     +}
> >>     +
> >>     +static const struct grub_arg_option options[] =3D {
> >>     +=A0 {"output", 'o', 0, N_("Output to a variable instead of the
> >>     console."),
> >>     +=A0 =A0N_("VARNAME"), ARG_TYPE_STRING},
> >>     +=A0 {"path-only", 'p', 0, N_("Show only the path of the subvolume=
."),
> >>     0, 0},
> >>     +=A0 {"id-only", 'i', 0, N_("Show only the id of the subvolume."),=
 0, 0},
> >>     +=A0 {0, 0, 0, 0, 0, 0}
> >>     +};
> >>     +
> >>     +static grub_err_t
> >>     +grub_cmd_btrfs_list_subvols (struct grub_extcmd_context *ctxt,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int argc,=
 char **argv)
> >>     +{
> >>     +=A0 struct grub_btrfs_data *data;
> >>     +=A0 grub_device_t dev;
> >>     +=A0 char *devname;
> >>     +=A0 grub_uint64_t tree;
> >>     +=A0 struct grub_btrfs_key key_in =3D {
> >>     +=A0 =A0 .object_id =3D grub_cpu_to_le64_compile_time
> >>     (GRUB_BTRFS_FS_TREE_OBJECTID),
> >>     +=A0 =A0 .type =3D GRUB_BTRFS_ROOT_REF_KEY,
> >>     +=A0 =A0 .offset =3D 0,
> >>     +=A0 }, key_out;
> >>     +=A0 struct grub_btrfs_leaf_descriptor desc;
> >>     +=A0 grub_disk_addr_t elemaddr;
> >>     +=A0 grub_uint64_t fs_root =3D 0;
> >>     +=A0 grub_size_t elemsize;
> >>     +=A0 grub_size_t allocated =3D 0;
> >>     +=A0 int r =3D 0;
> >>     +=A0 grub_err_t err;
> >>     +=A0 char *buf =3D NULL;
> >>     +=A0 int print =3D 1;
> >>     +=A0 int path_only =3D ctxt->state[1].set;
> >>     +=A0 int num_only =3D ctxt->state[2].set;
> >>     +=A0 char *varname =3D NULL;
> >>     +=A0 char *output =3D NULL;
> >>     +
> >>     +=A0 if (ctxt->state[0].set) {
> >>     +=A0 =A0 varname =3D ctxt->state[0].arg;
> >>     +=A0 =A0 print =3D 0;
> >>     +=A0 }
> >>     +
> >>     +=A0 if (argc < 1)
> >>     +=A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name re=
quired");
> >>     +
> >>     +=A0 devname =3D grub_file_get_device_name(argv[0]);
> >>     +=A0 if (!devname)
> >>     +=A0 =A0 return grub_errno;
> >>     +
> >>     +=A0 dev =3D grub_device_open (devname);
> >>     +=A0 grub_free (devname);
> >>     +=A0 if (!dev)
> >>     +=A0 =A0 return grub_errno;
> >>     +
> >>     +=A0 data =3D grub_btrfs_mount(dev);
> >>     +=A0 if (!data)
> >>     +=A0 =A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "could not open=
 device");
> >>     +
> >>     +=A0 tree =3D data->sblock.root_tree;
> >>     +=A0 err =3D get_fs_root(data, tree, grub_cpu_to_le64_compile_time
> >>     (GRUB_BTRFS_FS_TREE_OBJECTID),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 0, &fs_root);
> >>     +=A0 if (err)
> >>     +=A0 =A0 goto out;
> >>     +
> >>     +=A0 err =3D lower_bound(data, &key_in, &key_out, tree,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &elemaddr, &elemsize, &de=
sc, 0);
> >>     +
> >>     +=A0 if (err)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 grub_btrfs_unmount(data);
> >>     +=A0 =A0 =A0 return err;
> >>     +=A0 =A0 }
> >>     +
> >>     +=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF || elemad=
dr =3D=3D 0)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 r =3D next(data, &desc, &elemaddr, &elemsize, &key_ou=
t);
> >>     +=A0 =A0 }
> >>     +
> >>     +=A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF) {
> >>     +=A0 =A0 err =3D GRUB_ERR_FILE_NOT_FOUND;
> >>     +=A0 =A0 grub_error(GRUB_ERR_FILE_NOT_FOUND, N_("can't find root r=
efs"));
> >>     +=A0 =A0 goto out;
> >>     +=A0 }
> >>     +
> >>     +=A0 do
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 struct grub_btrfs_root_ref *ref;
> >>     +=A0 =A0 =A0 char *p =3D NULL;
> >>     +
> >>     +=A0 =A0 =A0 if (key_out.type !=3D GRUB_BTRFS_ITEM_TYPE_ROOT_REF)
> >>     +=A0 =A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 =A0 r =3D 0;
> >>     +=A0 =A0 =A0 =A0 =A0 break;
> >>     +=A0 =A0 =A0 =A0 }
> >>     +
> >>     +=A0 =A0 =A0 if (elemsize > allocated)
> >>     +=A0 =A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 =A0 grub_free(buf);
> >>     +=A0 =A0 =A0 =A0 =A0 allocated =3D 2 * elemsize;
> >>     +=A0 =A0 =A0 =A0 =A0 buf =3D grub_malloc(allocated + 1);
> >>     +=A0 =A0 =A0 =A0 =A0 if (!buf)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 r =3D -grub_errno;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 }
> >>     +=A0 =A0 =A0 =A0 }
> >>     +=A0 =A0 =A0 ref =3D (struct grub_btrfs_root_ref *)buf;
> >>     +
> >>     +=A0 =A0 =A0 err =3D grub_btrfs_read_logical(data, elemaddr, buf, =
elemsize, 0);
> >>     +=A0 =A0 =A0 if (err)
> >>     +=A0 =A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 =A0 r =3D -err;
> >>     +=A0 =A0 =A0 =A0 =A0 break;
> >>     +=A0 =A0 =A0 =A0 }
> >>     +=A0 =A0 =A0 =A0 buf[elemsize] =3D 0;
> >>     +
> >>     +=A0 =A0 =A0 find_pathname(data, ref->dirid, fs_root, ref->name, &=
p);
> >>     +
> >>     +=A0 =A0 =A0 if (print)
> >>     +=A0 =A0 =A0 =A0 {
> >>     +=A0 =A0 =A0 =A0 =A0 if (num_only)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_printf("ID %"PRIuGRUB_UINT64_T"\n", =
key_out.offset);
> >>     +=A0 =A0 =A0 =A0 =A0 else if (path_only)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_printf("%s\n", p);
> >>     +=A0 =A0 =A0 =A0 =A0 else
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_printf("ID %"PRIuGRUB_UINT64_T" path=
 %s\n",
> >>     key_out.offset, p);
> >>     +=A0 =A0 =A0 =A0 } else {
> >>     +=A0 =A0 =A0 =A0 =A0 char *old =3D output;
> >>     +=A0 =A0 =A0 =A0 =A0 if (num_only)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 output =3D grub_xasprintf("%s%"PRIuGRUB_U=
INT64_T"\n",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 old ?: "", key_out.offset);
> >>     +=A0 =A0 =A0 =A0 =A0 else if (path_only)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 output =3D grub_xasprintf("%s%s\n", old ?=
: "", p);
> >>     +=A0 =A0 =A0 =A0 =A0 else
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 output =3D grub_xasprintf("%sID %"PRIuGRU=
B_UINT64_T" path
> >>     %s\n",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 old ?: "", key_out.offset, p);
> >>     +
> >>     +=A0 =A0 =A0 =A0 =A0 if (old)
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 grub_free(old);
> >>     +=A0 =A0 =A0 =A0 }
> >>     +
> >>     +=A0 =A0 =A0 r =3D next(data, &desc, &elemaddr, &elemsize, &key_ou=
t);
> >>     +=A0 } while(r > 0);
> >>     +
> >>     +=A0 if (output)
> >>     +=A0 =A0 grub_env_set(varname, output);
> >>     +
> >>     +out:
> >>     +=A0 free_iterator(&desc);
> >>     +=A0 grub_btrfs_unmount(data);
> >>     +
> >>     +=A0 grub_device_close (dev);
> >>     +
> >>     +=A0 return 0;
> >>     +}
> >>     +
> >>     =A0static struct grub_fs grub_btrfs_fs =3D {
> >>     =A0 =A0.name =3D "btrfs",
> >>     =A0 =A0.fs_dir =3D grub_btrfs_dir,
> >>     @@ -2192,12 +2628,88 @@ static struct grub_fs grub_btrfs_fs =3D {
> >>     =A0#endif
> >>     =A0};
> >>
> >>     +static grub_command_t cmd_info;
> >>     +static grub_extcmd_t cmd_list_subvols;
> >>     +
> >>     +static char *
> >>     +subvolid_set_env (struct grub_env_var *var __attribute__ ((unused=
)),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *val)
> >>     +{
> >>     +=A0 unsigned long long result =3D 0;
> >>     +
> >>     +=A0 grub_errno =3D GRUB_ERR_NONE;
> >>     +=A0 if (*val)
> >>     +=A0 =A0 {
> >>     +=A0 =A0 =A0 result =3D grub_strtoull(val, NULL, 10);
> >>     +=A0 =A0 =A0 if (grub_errno)
> >>     +=A0 =A0 =A0 =A0 return NULL;
> >>     +=A0 =A0 }
> >>     +
> >>     +=A0 grub_free (btrfs_default_subvol);
> >>     +=A0 btrfs_default_subvol =3D NULL;
> >>     +=A0 btrfs_default_subvolid =3D result;
> >>     +=A0 return grub_strdup(val);
> >>     +}
> >>     +
> >>     +static const char *
> >>     +subvolid_get_env (struct grub_env_var *var __attribute__ ((unused=
)),
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *val __attribute__=
 ((unused)))
> >>     +{
> >>     +=A0 if (btrfs_default_subvol)
> >>     +=A0 =A0 return grub_xasprintf("subvol:%s", btrfs_default_subvol);
> >>     +=A0 else if (btrfs_default_subvolid)
> >>     +=A0 =A0 return grub_xasprintf("%"PRIuGRUB_UINT64_T,
> >>     btrfs_default_subvolid);
> >>     +=A0 else
> >>     +=A0 =A0 return "";
> >>     +}
> >>     +
> >>     +static char *
> >>     +subvol_set_env (struct grub_env_var *var __attribute__ ((unused))=
,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *val)
> >>     +{
> >>     +=A0 grub_free (btrfs_default_subvol);
> >>     +=A0 btrfs_default_subvol =3D grub_strdup (val);
> >>     +=A0 btrfs_default_subvolid =3D 0;
> >>     +=A0 return grub_strdup(val);
> >>     +}
> >>     +
> >>     +static const char *
> >>     +subvol_get_env (struct grub_env_var *var __attribute__ ((unused))=
,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *val __attribute__ ((u=
nused)))
> >>     +{
> >>     +=A0 if (btrfs_default_subvol)
> >>     +=A0 =A0 return btrfs_default_subvol;
> >>     +=A0 else if (btrfs_default_subvolid)
> >>     +=A0 =A0 return grub_xasprintf("subvolid:%" PRIuGRUB_UINT64_T,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 btrfs_default=
_subvolid);
> >>     +=A0 else
> >>     +=A0 =A0 return "";
> >>     +}
> >>     +
> >>     =A0GRUB_MOD_INIT (btrfs)
> >>     =A0{
> >>     =A0 =A0grub_fs_register (&grub_btrfs_fs);
> >>     +=A0 cmd_info =3D grub_register_command("btrfs-info", grub_cmd_btr=
fs_info,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 "DEVICE",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 "Print BtrFS info about DEVICE.");
> >>     +=A0 cmd_list_subvols =3D grub_register_extcmd("btrfs-list-subvols=
",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 grub_cmd_btrfs_list_subvols, 0,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 "[-p|-n] [-o var] DEVICE",
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 "Print list of BtrFS
> >>     subvolumes on "
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 "DEVICE.", options);
> >>     +=A0 grub_register_variable_hook ("btrfs_subvol", subvol_get_env,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0su=
bvol_set_env);
> >>     +=A0 grub_register_variable_hook ("btrfs_subvolid", subvolid_get_e=
nv,
> >>     +=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0su=
bvolid_set_env);
> >>     =A0}
> >>
> >>     =A0GRUB_MOD_FINI (btrfs)
> >>     =A0{
> >>     +=A0 grub_register_variable_hook ("btrfs_subvol", NULL, NULL);
> >>     +=A0 grub_register_variable_hook ("btrfs_subvolid", NULL, NULL);
> >>     +=A0 grub_unregister_command (cmd_info);
> >>     +=A0 grub_unregister_extcmd (cmd_list_subvols);
> >>     =A0 =A0grub_fs_unregister (&grub_btrfs_fs);
> >>     =A0}
> >>     +
> >>     +// vim: si et sw=3D2:
> >>     diff --git a/include/grub/btrfs.h b/include/grub/btrfs.h
> >>     index 9d93fb6c1..234ad9767 100644
> >>     --- a/include/grub/btrfs.h
> >>     +++ b/include/grub/btrfs.h
> >>     @@ -29,6 +29,7 @@ enum
> >>     =A0 =A0 =A0GRUB_BTRFS_ITEM_TYPE_ROOT_ITEM =3D 0x84,
> >>     =A0 =A0 =A0GRUB_BTRFS_ITEM_TYPE_ROOT_BACKREF =3D 0x90,
> >>     =A0 =A0 =A0GRUB_BTRFS_ITEM_TYPE_DEVICE =3D 0xd8,
> >>     +=A0 =A0 GRUB_BTRFS_ITEM_TYPE_ROOT_REF =3D 0x9c,
> >>     =A0 =A0 =A0GRUB_BTRFS_ITEM_TYPE_CHUNK =3D 0xe4
> >>     =A0 =A0};
> >>
> >>     --=20
> >>     2.26.2
> >>
> >>
> >>     _______________________________________________
> >>     Grub-devel mailing list
> >>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >>     https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


