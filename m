Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVQ1y-0007yY-2x
	for mharc-grub-devel@gnu.org; Sun, 13 Oct 2013 14:04:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVQ1p-0007y3-45
	for grub-devel@gnu.org; Sun, 13 Oct 2013 14:04:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVQ1h-0005DX-Qb
	for grub-devel@gnu.org; Sun, 13 Oct 2013 14:04:33 -0400
Received: from [50.115.112.57] (port=28145 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVQ1Y-0005AR-Dd
	for grub-devel@gnu.org; Sun, 13 Oct 2013 14:04:25 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:60607
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVQ1K-003Yaq-EY
	for grub-devel@gnu.org; Sun, 13 Oct 2013 12:04:02 -0600
From: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: booting btrfs
Message-Id: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
Date: Sun, 13 Oct 2013 12:04:01 -0600
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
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
X-List-Received-Date: Sun, 13 Oct 2013 18:04:40 -0000

On Sep 26, 2013, at 4:15 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 26.09.2013 22:51, Chris Murphy wrote:
>>=20
>> Open question is if on BIOS hardware, if a 1MB BIOSBoot is preferred =
over the 64KB Btrfs bootloader pad? I don't know off hand if each member =
disk, or subsequently added disks, each have this 64KB pad or just the =
first member.
>>=20
> This is besides the point. I'm fine to discuss such things but in a
> separate thread.

2nd question is whether additional things are needed for /boot on btrfs. =
Using qemu/kvm and vbox I've tested maybe 6 virtual disks using btrfs =
single, raid0, raid1, and raid10 configurations, and consistently GRUB =
can boot /boot as a subvolume. I don't know how resilient this is as the =
file system is used and chunks end up on different devices or if this is =
sufficiently abstracted that it doesn't matter and just works; including =
if devices are removed and added.

3rd question, related, is if it's needed and planned work for GRUB to =
know about subvolid such as (hd0,gpt5,sv218) so that it can directly =
locate a subvolume regardless if it's been moved or renamed or if the =
default subvolume has been changed.



Chris Murphy=

