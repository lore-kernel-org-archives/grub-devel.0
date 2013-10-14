Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVn3j-0005vw-4e
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 14:40:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVn3b-0005u4-9z
	for grub-devel@gnu.org; Mon, 14 Oct 2013 14:40:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVn3U-0002A2-8M
	for grub-devel@gnu.org; Mon, 14 Oct 2013 14:39:55 -0400
Received: from [50.115.112.57] (port=55500 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVn3U-00029I-00
	for grub-devel@gnu.org; Mon, 14 Oct 2013 14:39:48 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:52637
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVn3P-003Lzg-Rk
	for grub-devel@gnu.org; Mon, 14 Oct 2013 12:39:44 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131014092807.6917958c@opensuse.site>
Date: Mon, 14 Oct 2013 12:39:41 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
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
X-List-Received-Date: Mon, 14 Oct 2013 18:40:01 -0000


On Oct 13, 2013, at 11:28 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Sun, 13 Oct 2013 17:58:41 -0600
> Chris Murphy <lists@colorremedies.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> On Oct 13, 2013, at 5:31 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>=20
>>> On 13.10.2013 22:59, Chris Murphy wrote:
>>>>=20
>>>> How does one create a subvolume without a name? All subvolumes have =
had ID's since at least 2008, and it's been possible to mount by name or =
ID for quite a few years at least as well.
>>>>=20
>>> Then this illusion was created by the /proc/mountinfo listing =
mounted
>>> subdirectory as "/" when mounted by id (or something like that).
>>=20
>> The top level subvolume (id 5) is likely reported as "/" just like is =
the case when mounting any file system.
>>=20
>> It's possible that changing the default subvolume causes this same =
behavior rather than mount reporting the full path. I haven't tested =
this.
>>=20
>=20
> No, it is inconsistent behavior for named subvolume and subvolume ids
> mounts.
>=20
> For named subvolume btrfs internally mounts top level directory
> (actually using subvolid=3D0 for this internal mount) and then =
performs
> equivalent of bind mount on subvolume. For subvolid it actually
> sets root of filesystem to subvolume during mount. As mountinfo
> displays path relative to filesystem root, it is always "/" if =
subvolid
> was used. I do not know if there are practical differences between the
> two.

I'm finding partial corroboration with this. Mounting subvolid=3D does =
not show either subvolume id or name, which seems like a problem.

At the moment, I'm unable to confirm/deny that mountinfo correctly shows =
full path because when I change the default subvolume, I'm dropped to a =
grub rescue prompt on the next boot. This isn't expected because set =
reveals:

prefix=3D(hd0,msdos1)/boot/grub2
root=3Djd0,msdos1

In fact, /boot is a subvolume under top level 5. So if GRUB is using =
full paths, which it seems to be, it should be able to still resolve =
this even though the default subvolume is not the top level 5 subvolume. =
Yet it's not working. So it seems that GRUB is using relative pathnames =
to the default subvolume. That's a problem also because it effectively =
means btrfs subvolume set-default can't be used without breaking =
bootability.


>=20
> Why full paths are cumbersome? The
>=20
> mount -o subvol=3Dpath/to/boot /dev/sdX /mnt
> vi /mnt/grub/boot.cfg
>=20
> is 100% equivalent to
>=20
> mount -o subvolid=3D0 /dev/sdX /mnt
> vi /mnt/path/to/boot/grub/boot.cfg

It's not 100% equivalent in behavior. For one, paths can become quite =
long depending on the snapshotting strategy and complexity of the =
hierarchy. If that hierarchy ever changes, now the mount option must =
change and the grub.cfg must change or the system is unbootable. That's =
not the case with ids; the system remains bootable without having to =
modify fstab or grub.cfg.


>=20
> And GRUB is concerned only with value of $prefix. So as long as
> grub-install can resolve path name of /boot/grub to full path from
> btrfs root including subvolumes it is OK.

I'm uncertain about this, because upon changing the default subvolume, I =
can't boot. Hence at least core.img appears to treat what looks like a =
full path, as relative to the default subvolume, whereas full paths =
should always be treated relative to top level 5 subvolume.

> And to use subvolume ID you
> will need to detect that path is on subvolume anyway.

I don't know what this means. The file system clearly can resolve the =
location of a subvolume independent of path.

>=20
>> Today, maybe it's not the best scenario to have two or three OS's =
installed on one btrfs volume, in separate subvolumes, each with =
hundreds of snapshots. But it's designed to enable such a workflow once =
it's stable. I think using full paths (always relative to the top level =
subvolume which never changes even if the default subvolume is changed) =
is fine in the near term. And it may be some workflows simply prefer the =
(human user) transparency that comes with full paths. But from my =
perspective, a fixed number means I can completely reorganize a =
hierarchy with no other changes.
>>=20
>=20
> Could you please provide example of what you mean here?

If I use subvolid's everywhere, it means I could grab Fedora's default =
hierarchy: boot root home, which are subvolumes, and move them into a =
either a folder or subvolume called "Fedora 20" and upon reboot =
everything still works. Right now, that's not the case. If I move these =
things, or rename them, boot breaks.

It's sortof like using volume labels or partition names to quality =
paths. There's a reason why UUID is preferred to labels, because if the =
user depends on labels, then relabels a volume, they can't boot. So =
there's a better way to do this that preserves the user's ability to =
name user domain things like volume labels, while not breaking system =
domain things like an immutable way of booting the system.

It's about making bootability more robust.



>>> The rename may very well be
>>> intentional in order to make other OS and/or version to boot.
>>=20
>> Yes, and I'm not suggesting the end to supporting either full path, =
or relative path referencing of subvolumes. Just that it's also possible =
to use subvolid.
>>=20
>=20
> What about grub-mkconfig? It does not pass explicit subvolume if it is
> not present in mountinfo, which means a) if someone changes default
> subvolume it will end up mounting wrong root and b) it breaks if mount
> by subvolid is used.

Clearly there are some things returned by mountinfo that need fixing and =
enhancement. The same can be said about the mount command. And tools =
like gnome-disk-utility need some things about=20=

