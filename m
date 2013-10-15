Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWAaZ-0002OZ-Ab
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 15:47:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60098)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWAaS-0002NV-CC
	for grub-devel@gnu.org; Tue, 15 Oct 2013 15:47:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWAaM-0000YW-Mw
	for grub-devel@gnu.org; Tue, 15 Oct 2013 15:47:24 -0400
Received: from [50.115.112.57] (port=61896 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWAaM-0000XP-DS
	for grub-devel@gnu.org; Tue, 15 Oct 2013 15:47:18 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:62475
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VWAaI-000CNS-Ey
	for grub-devel@gnu.org; Tue, 15 Oct 2013 13:47:15 -0600
Content-Type: text/plain; charset=koi8-r
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131015205844.661393b1@opensuse.site>
Date: Tue, 15 Oct 2013 13:47:14 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <5DE05F7F-50B6-4726-9341-B8532A10FD56@colorremedies.com>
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
	<F80C3F37-5BF7-4A23-B136-DA23413CFCEB@colorremedies.com>
	<20131015205844.661393b1@opensuse.site>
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
X-List-Received-Date: Tue, 15 Oct 2013 19:47:30 -0000


On Oct 15, 2013, at 10:58 AM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:

>=20
> I do not know whether it was the case in the past, but today there is
> *no* difference between using absolute or relative form.

There is a difference because I have a case where one works and the =
other doesn't. But I think some regression has occurred, because this =
case is a subvol that won't mount relative to its top level subvolume =
set as the default subvolume; it can still be mounted with absolute =
path.

http://www.mail-archive.com/linux-btrfs@vger.kernel.org/msg27979.html

The FAQ and changelogs still indicate a distinction between full path =
names and relative ones. But it might be related to a different =
regression where I can't move subvols into subvols.


> I'm not sure when and how top level may become !=3D 5.

starting where you left off with the sub2 subvolume mounted

# btrfs subvol create /mnt/nested
# btrfs subvol list /mnt
ID 262 gen 135 top level 5 path dir1/sub1
ID 263 gen 140 top level 5 path dir2/sub2
ID 264 gen 140 top level 263 path nested


Chris Murphy


