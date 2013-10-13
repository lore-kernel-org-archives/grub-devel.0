Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVVYt-00021o-Ef
	for mharc-grub-devel@gnu.org; Sun, 13 Oct 2013 19:59:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57746)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVVYk-00021V-9x
	for grub-devel@gnu.org; Sun, 13 Oct 2013 19:59:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVVYc-00039U-VZ
	for grub-devel@gnu.org; Sun, 13 Oct 2013 19:58:54 -0400
Received: from [50.115.112.57] (port=56644 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVVYc-000399-N7
	for grub-devel@gnu.org; Sun, 13 Oct 2013 19:58:46 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:55970
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVVYY-0016EW-P1
	for grub-devel@gnu.org; Sun, 13 Oct 2013 17:58:42 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <525B2D55.8060502@gmail.com>
Date: Sun, 13 Oct 2013 17:58:41 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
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
X-List-Received-Date: Sun, 13 Oct 2013 23:59:01 -0000


On Oct 13, 2013, at 5:31 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 13.10.2013 22:59, Chris Murphy wrote:
>>=20
>> How does one create a subvolume without a name? All subvolumes have =
had ID's since at least 2008, and it's been possible to mount by name or =
ID for quite a few years at least as well.
>>=20
> Then this illusion was created by the /proc/mountinfo listing mounted
> subdirectory as "/" when mounted by id (or something like that).

The top level subvolume (id 5) is likely reported as "/" just like is =
the case when mounting any file system.

It's possible that changing the default subvolume causes this same =
behavior rather than mount reporting the full path. I haven't tested =
this.

>=20
>> and some behaviors like entirely unique file systems volumes.
> I feel like subvolumes are glorified folders and would have prefered
> directories becoming more powerful rather than having a completely new
> concept.

That's not possible. It had to be this way to support snapshotting. A =
snapshot is a subvolume. The subvolume only appears as a directory, in =
reality the directory links to the subvolume which are a completely =
separate btree and analogous to a whole separate file system. And since =
its a separate file system, the inode numbers start over. Conversely a =
directory is just an item like a file in the tree, it's not a tree in =
its own right, which a subvolume is.

> On both ZFS and btrfs as far as GRUB is concerned are directories with
> just slightly different structure.

Understood, but I think this is less ideal. It offers less leverage and =
usage of  the file system as a boot, even as rootfs, file system.

> Why would numbers be preferable to names?

Without the use of subvolid=3D we  either have to always use full paths =
for subvolumes (instead of relative), or we can't use btrfs set-default =
to change the default subvolume. If the paths to subvolumes are relative =
to the default subvolume, then changing the default subvolume breaks =
booting. And full paths could become rather cumbersome, since the =
hierarchy is effectively unlimited.

Today, maybe it's not the best scenario to have two or three OS's =
installed on one btrfs volume, in separate subvolumes, each with =
hundreds of snapshots. But it's designed to enable such a workflow once =
it's stable. I think using full paths (always relative to the top level =
subvolume which never changes even if the default subvolume is changed) =
is fine in the near term. And it may be some workflows simply prefer the =
(human user) transparency that comes with full paths. But from my =
perspective, a fixed number means I can completely reorganize a =
hierarchy with no other changes.

> The rename may very well be
> intentional in order to make other OS and/or version to boot.

Yes, and I'm not suggesting the end to supporting either full path, or =
relative path referencing of subvolumes. Just that it's also possible to =
use subvolid.


Chris Murphy=

