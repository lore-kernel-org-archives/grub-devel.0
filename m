Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVSlQ-0002HL-C1
	for mharc-grub-devel@gnu.org; Sun, 13 Oct 2013 16:59:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38408)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVSlG-0002Fv-Uj
	for grub-devel@gnu.org; Sun, 13 Oct 2013 16:59:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVSl9-0001Yq-Kg
	for grub-devel@gnu.org; Sun, 13 Oct 2013 16:59:38 -0400
Received: from [50.115.112.57] (port=58137 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVSl9-0001Yi-C2
	for grub-devel@gnu.org; Sun, 13 Oct 2013 16:59:31 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:64744
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVSl7-0009ok-Js
	for grub-devel@gnu.org; Sun, 13 Oct 2013 14:59:29 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <525AF8CD.7050100@gmail.com>
Date: Sun, 13 Oct 2013 14:59:27 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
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
X-List-Received-Date: Sun, 13 Oct 2013 20:59:46 -0000



On Oct 13, 2013, at 1:47 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 13.10.2013 20:04, Chris Murphy wrote:
>> On Sep 26, 2013, at 4:15 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>=20
>>> On 26.09.2013 22:51, Chris Murphy wrote:
>>>>=20
>>>> Open question is if on BIOS hardware, if a 1MB BIOSBoot is =
preferred over the 64KB Btrfs bootloader pad?


What about this question?


>> 2nd question is whether additional things are needed for /boot on =
btrfs. Using qemu/kvm and vbox I've tested maybe 6 virtual disks using =
btrfs single, raid0, raid1, and raid10 configurations, and consistently =
GRUB can boot /boot as a subvolume. I don't know how resilient this is =
as the file system is used and chunks end up on different devices or if =
this is sufficiently abstracted that it doesn't matter and just works; =
including if devices are removed and added.
>>=20
> One thing that we would really need is some stability on the level of
> concepts. It happened several times in the past and when it happened
> again with mounting by volume id, the stance is that as long as =
concepts
> change so regularly and we get no notification or consultation from
> devs, we should keep code as-is and handle, that is handling sane =
cases
> and skip the others, like subvolumes without a name.

How does one create a subvolume without a name? All subvolumes have had =
ID's since at least 2008, and it's been possible to mount by name or ID =
for quite a few years at least as well.

What is new since kernel v3.2, almost 2 years ago, is the ability to =
mount subvolumes by full path, relative to top level subvolume rather =
than the default subvolume. This didn't change a basic concept, it just =
made an existing one a lot more flexible (and practical). So I'm =
uncertain what concepts are changing regularly.



>> 3rd question, related, is if it's needed and planned work for GRUB to =
know about subvolid such as (hd0,gpt5,sv218)
>> so that it can directly locate a subvolume regardless if it's been =
moved or renamed or if the default subvolume has been changed.
> 1) Between brackets is disk names and changing this would result in
> utter mess. On other hand something in second part is possible. E.g.
> (hd0,gpt5):btrfs,<parameters>/
> is possible.

That seems reasonable.

> But I don't see why one should handle supporting renaming subvolumes
> transparently. It would be like having to handle file renames
> transparently.

It's more like having to handle partition name changes transparently, =
which of course is the current behavior. Even if I were to move the =
partition to different blocks on a disk, as long as its partition number =
is consistent, it's locatable, including by GRUB, regardless of =
partition name.


> Should one reference all files in all config files in all
> software by inode numbers, just in event it gets renamed?

I don't think the file analogy works very well for subvolumes. =
Subvolumes have some behaviors like folders, and some behaviors like =
LVs, and some behaviors like entirely unique file systems volumes.

It might be  possible to refer to subvolume UUID, which is also unique. =
I haven't tested if mount works with this.


Chris Murphy=

