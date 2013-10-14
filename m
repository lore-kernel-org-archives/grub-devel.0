Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVrMF-0004fn-7j
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 19:15:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46384)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVrM7-0004fP-MN
	for grub-devel@gnu.org; Mon, 14 Oct 2013 19:15:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVrM1-0007ty-Q9
	for grub-devel@gnu.org; Mon, 14 Oct 2013 19:15:19 -0400
Received: from [50.115.112.57] (port=13672 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVrKD-0006Kk-DO
	for grub-devel@gnu.org; Mon, 14 Oct 2013 19:15:13 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:59396
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVrG2-000pka-Jp
	for grub-devel@gnu.org; Mon, 14 Oct 2013 17:09:03 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <525C5BB9.9030607@gmail.com>
Date: Mon, 14 Oct 2013 17:09:01 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <73968DE7-7C1B-4F3D-A7B9-2BF0BEC73A68@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
	<525C5BB9.9030607@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Mon, 14 Oct 2013 23:15:25 -0000


On Oct 14, 2013, at 3:01 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 14.10.2013 22:45, Chris Murphy wrote:
>>=20
>> On Oct 14, 2013, at 1:29 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>=20
>>>> So it seems that GRUB is using relative pathnames to the default =
subvolume.
>>> This is not intentional. When this part of code was written there =
was no
>>> set-default available at all so this couldn't be tested and I simply
>>> followed the specification. It told to take root_tree and
>>> root_dir_objectid from superblock then go to "default" directory. =
What
>>> of this needs to be changed? Just remove "default" and make it part =
of
>>> path? We would need to change grub-mkrelpath to match runtime =
behaviour.
>>> Is there a way to detect that mountinfo gives garbage and somehow =
get
>>> where the real root points?
>>=20
>> Here's the response. It seems similar but not identical to what you =
described above.
>>=20
>> http://www.mail-archive.com/linux-btrfs@vger.kernel.org/msg27955.html
>>=20
> Possibly this is the answer:
> =3D=3D=3D modified file 'grub-core/fs/btrfs.c'
> --- grub-core/fs/btrfs.c	2013-01-21 01:33:46 +0000
> +++ grub-core/fs/btrfs.c	2013-10-14 21:00:53 +0000
> @@ -1217,7 +1217,7 @@
>=20
>   *type =3D GRUB_BTRFS_DIR_ITEM_TYPE_DIRECTORY;
>   *tree =3D data->sblock.root_tree;
> -  key->object_id =3D data->sblock.root_dir_objectid;
> +  key->object_id =3D grub_cpu_to_le64_compile_time (5);
>   key->type =3D GRUB_BTRFS_ITEM_TYPE_DIR_ITEM;
>   key->offset =3D 0;
>   skip_default =3D 1;
>=20

I applied this to current bzr and built it. With the default default =
subvolume, i.e set-default is ID 5, I get:

GRUB loading ..
Welcome to GRUB!

error: file '/' not found.
Entering rescue mode=E2=80=A6
grub rescue>


Chris Murphy=

