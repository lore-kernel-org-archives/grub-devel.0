Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVv3b-00075n-1W
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 23:12:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVv3U-00074n-7Q
	for grub-devel@gnu.org; Mon, 14 Oct 2013 23:12:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVv3M-0003J6-NH
	for grub-devel@gnu.org; Mon, 14 Oct 2013 23:12:20 -0400
Received: from [50.115.112.57] (port=10906 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVv3M-0003Ic-EU
	for grub-devel@gnu.org; Mon, 14 Oct 2013 23:12:12 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:60775
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVv3J-002JUL-R7
	for grub-devel@gnu.org; Mon, 14 Oct 2013 21:12:10 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131015063327.4f44ced2@opensuse.site>
Date: Mon, 14 Oct 2013 21:12:06 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <F80C3F37-5BF7-4A23-B136-DA23413CFCEB@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
	<525C5902.3050104@gmail.com>
	<20131015063327.4f44ced2@opensuse.site>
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
X-List-Received-Date: Tue, 15 Oct 2013 03:12:26 -0000


On Oct 14, 2013, at 8:33 PM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

> =D0=92 Mon, 14 Oct 2013 22:50:10 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> On 14.10.2013 22:45, Chris Murphy wrote:
>>>=20
>>> On Oct 14, 2013, at 1:29 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>>=20
>>>>> So it seems that GRUB is using relative pathnames to the default =
subvolume.
>>>> This is not intentional. When this part of code was written there =
was no
>>>> set-default available at all so this couldn't be tested and I =
simply
>>>> followed the specification. It told to take root_tree and
>>>> root_dir_objectid from superblock then go to "default" directory. =
What
>>>> of this needs to be changed? Just remove "default" and make it part =
of
>>>> path? We would need to change grub-mkrelpath to match runtime =
behaviour.
>>>> Is there a way to detect that mountinfo gives garbage and somehow =
get
>>>> where the real root points?
>>>=20
>>> Here's the response. It seems similar but not identical to what you =
described above.
>>>=20
>>> =
http://www.mail-archive.com/linux-btrfs@vger.kernel.org/msg27955.html
>>>=20
>> I don't see what is the difference between that and what GRUB =
currently
>> does. Will look tomorrow morning.
>=20
>=20
> I have a feeling that there was some misunderstanding about the
> problem. Or btrfs developers do not really intend to have multiple
> "active filesystems" at the same time and see "set-default" as the =
only
> legal way to switch between filesystem instances.


There are a number of use cases, and already for a while Fedora and =
openSuse leverage it, where boot, root, and home, are each subvolumes =
and each is mounted at the proper mount points. In effect three file =
systems are mounted at the same time.

A possible use of set-default would be as follows, each of the items is =
a subvolume:

[top level 5]
	home ID 274
	Fedora 19 ID 259
		boot ID 260
		root ID 261
		home ID 262
	Fedora 20 ID 270
		boot ID 271
		root ID 272
		home ID 273
	openSuse ID 265
		boot ID 266
		home ID 267
		usr ID 268
		var ID 269


By merely changing the set-default subvolume from 259 to 270, I'm =
booting a different version of Fedora. The same principle can work for =
making a subvolume "Fedora19-snapshot<date>" and then snapshotting the =
subvolumes in the Fedora 19 subvolume. Now I can use set-default to =
rollback to the snapshotted version.

This works because at least Fedora's kernel command line, and fstab use =
relative subvolume  paths. So by changing the default subvolume, the =
relative paths are valid for a different version/snapshot of Fedora. And =
actually it works because of the unintended behavior I've found, where =
what looks like an absolute path for prefix, is relative. If it were =
followed absolutely regardless of default subvolume, prefix=3D would =
always point to the exact same grub folder and hence the same grub.cfg.

So actually, this is a bit more than somewhat messy, whether the prefix =
should be formatted relative to the default subvolume, or absolute from =
top level 5 subvolume. It depends on the use case.

So just like '-o subvol=3Droot' has a different meaning than '-o =
subvol=3D/root' there is a difference between =
prefix=3D(hd0,msdos1)boot/grub/ and prefix=3D(hd0,msdos1)/boot/grub/

Chris Murphy=

