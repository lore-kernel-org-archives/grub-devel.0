Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWCaF-0002db-Vk
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 17:55:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWCa7-0002d6-8D
	for grub-devel@gnu.org; Tue, 15 Oct 2013 17:55:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWCZz-0006Fg-UP
	for grub-devel@gnu.org; Tue, 15 Oct 2013 17:55:11 -0400
Received: from [50.115.112.57] (port=21438 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWCZz-00066I-Lw
	for grub-devel@gnu.org; Tue, 15 Oct 2013 17:55:03 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:62914
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VWCZv-0017UM-CC
	for grub-devel@gnu.org; Tue, 15 Oct 2013 15:54:59 -0600
Content-Type: text/plain; charset=koi8-r
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131015205844.661393b1@opensuse.site>
Date: Tue, 15 Oct 2013 15:55:01 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <49689598-BDDF-487D-ADAF-714252F3B552@colorremedies.com>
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
X-List-Received-Date: Tue, 15 Oct 2013 21:55:18 -0000


On Oct 15, 2013, at 10:58 AM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:
>=20
> I do not know whether it was the case in the past, but today there is
> *no* difference between using absolute or relative form.

OK so it's confirmed that with kernel 3.2 the subvol=3D behavior changed =
from relative to set-default subvolume to always being absolute whether =
it starts with / or not.

And subvolume set-default is intended to affect the mount command absent =
usage of subvol option.

So the change needed for GRUB is it should ignore the set-default and =
always treat prefix paths as absolute starting from top level 5 =
subvolume. That makes things more clear and less complicated and also =
won't break bootability if the user wants to e.g. always mount their =
current home subvolume by default, then nothing else is affected.


Chris Murphy=

