Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZZU2T-0006n0-4i
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2015 21:19:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub-devel@iam.tj>) id 1ZZU2Q-0006lA-6m
	for grub-devel@gnu.org; Tue, 08 Sep 2015 21:19:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub-devel@iam.tj>) id 1ZZU2M-0006wu-4z
	for grub-devel@gnu.org; Tue, 08 Sep 2015 21:19:02 -0400
Received: from yes.iam.tj ([109.74.197.121]:43312 helo=iam.tj)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub-devel@iam.tj>) id 1ZZU2L-0006vx-VH
	for grub-devel@gnu.org; Tue, 08 Sep 2015 21:18:58 -0400
Received: by iam.tj (Postfix, from userid 1013)
	id 208D734107; Wed,  9 Sep 2015 02:18:55 +0100 (BST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: cryptodisk: teach =?UTF-8?Q?grub=5Fcryptodisk=5Finsert=28=29?=
	=?UTF-8?Q?=20about=20partitions=20=28bug=20=23=34=35=38=38=39=29?=
X-PHP-Originating-Script: 1013:rcmail.php
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: quoted-printable
Date: Wed, 09 Sep 2015 02:18:55 +0100
From: TJ <grub-devel@iam.tj>
In-Reply-To: <55EF0EFB.5060103@gmail.com>
References: <a46a1edd9b7d13bcde8779dfaf795cea@iam.tj>
	<55EF0EFB.5060103@gmail.com>
Message-ID: <fb1060aac2973a78f86dd4a39b1707d1@iam.tj>
X-Sender: grub-devel@iam.tj
User-Agent: Roundcube Webmail/RCMAIL_VERSION
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 109.74.197.121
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
X-List-Received-Date: Wed, 09 Sep 2015 01:19:03 -0000

On 08-09-2015 17:38, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 06.09.2015 21:10, TJ wrote:
>> https://savannah.gnu.org/bugs/index.php?45889
>> +      if ((disk->partition && disk->partition->number =3D=3D
>> dev->partition_number) ||
>> +          (!disk->partition && dev->partition_number =3D=3D 0))
>> +        return dev;
> Please store and compare partition start, not parition number as the
> same partition can be available several times through different=20
> partiton
> schemes under different numbers. Additionally this allows to use
> get_partition_start which already has the logic of handling empty=20
> partitions

Done and tested. Works perfectly.

------
diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
index 82a3dcb..f4cd81b 100644
--- a/grub-core/disk/cryptodisk.c
+++ b/grub-core/disk/cryptodisk.c
@@ -25,6 +25,7 @@
  #include <grub/fs.h>
  #include <grub/file.h>
  #include <grub/procfs.h>
+#include <grub/partition.h>

  #ifdef GRUB_UTIL
  #include <grub/emu/hostdisk.h>
@@ -718,6 +719,7 @@ grub_cryptodisk_insert (grub_cryptodisk_t newdev,=20
const char *name,
    newdev->id =3D last_cryptodisk_id++;
    newdev->source_id =3D source->id;
    newdev->source_dev_id =3D source->dev->id;
+  newdev->partition_start =3D grub_partition_get_start=20
(source->partition);
    newdev->next =3D cryptodisk_list;
    cryptodisk_list =3D newdev;

@@ -740,7 +742,9 @@ grub_cryptodisk_get_by_source_disk (grub_disk_t=20
disk)
    grub_cryptodisk_t dev;
    for (dev =3D cryptodisk_list; dev !=3D NULL; dev =3D dev->next)
      if (dev->source_id =3D=3D disk->id && dev->source_dev_id =3D=3D=20
disk->dev->id)
-      return dev;
+      if ((disk->partition && grub_partition_get_start=20
(disk->partition) =3D=3D dev->partition_start) ||
+          (!disk->partition && dev->partition_start =3D=3D 0))
+        return dev;
    return NULL;
  }

@@ -761,6 +765,7 @@ grub_cryptodisk_cheat_insert (grub_cryptodisk_t=20
newdev, const char *name,
    newdev->cheat_fd =3D GRUB_UTIL_FD_INVALID;
    newdev->source_id =3D source->id;
    newdev->source_dev_id =3D source->dev->id;
+  newdev->partition_start =3D grub_partition_get_start=20
(source->partition);
    newdev->id =3D last_cryptodisk_id++;
    newdev->next =3D cryptodisk_list;
    cryptodisk_list =3D newdev;
diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
index f2ad2a7..32f564a 100644
--- a/include/grub/cryptodisk.h
+++ b/include/grub/cryptodisk.h
@@ -97,6 +97,7 @@ struct grub_cryptodisk
    grub_uint8_t rekey_key[64];
    grub_uint64_t last_rekey;
    int rekey_derived_size;
+  grub_disk_addr_t partition_start;
  };
  typedef struct grub_cryptodisk *grub_cryptodisk_t;



