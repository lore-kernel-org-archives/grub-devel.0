Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rvv3J-0005ql-64
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2012 13:18:33 -0500
Received: from eggs.gnu.org ([140.186.70.92]:35837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv3H-0005qd-77
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:18:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv39-0000Mn-Th
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:18:31 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:46990)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1Rvv39-0000Mj-RO
	for grub-devel@gnu.org; Fri, 10 Feb 2012 13:18:23 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 8FE8E7E90; Fri, 10 Feb 2012 13:18:23 -0500 (EST)
Date: Fri, 10 Feb 2012 13:18:23 -0500
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: Various build failures in current bzr tree
Message-ID: <20120210181823.GD27742@caffeine.csclub.uwaterloo.ca>
References: <20120209190204.GW27742@caffeine.csclub.uwaterloo.ca>
	<20120209193301.GX27742@caffeine.csclub.uwaterloo.ca>
	<20120209205045.GY27742@caffeine.csclub.uwaterloo.ca>
	<20120209205603.GZ27742@caffeine.csclub.uwaterloo.ca>
	<4F34509C.5050005@gmail.com>
	<20120210155450.GB27742@caffeine.csclub.uwaterloo.ca>
	<4F3541A4.10502@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4F3541A4.10502@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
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
X-List-Received-Date: Fri, 10 Feb 2012 18:18:32 -0000

On Fri, Feb 10, 2012 at 05:11:16PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Imagine following setup: 2 disks with msdos and one with gpt. GPT
> one is missing on install time and so no part_gpt is inserted. On
> boot time is then one of msdos disks is missing and so GPT one is
> needed to complete a readable device but it's inaccessible since no
> GPT module is loaded.

Well I only hit this because one of Debian's update-grub scripts tried to
do a grub-probe and failed.  It wasn't an important one in my case,
so I disabled that script.  I do think most people would have a fully
working system before installing the boot loader so not a major problem.

> This and the rest of your e-mail is because of confusion of 2
> concepts: grub_device and install_device.
> grub_device is whereever GRUB modules reside and is determined from
> $boot_directory/grub (default is /boot/grub)
> install_device is whereever the core is and is the argument to grub-ins=
tall.
> They are independent since you want to put core wherever firmware
> will find it independently of where your root is.
> install_device is not infered from grub_device or vice-versa.
> In mdraid example grub_device=3Dmduuid/<UUID> but install_device is
> still /dev/sdaX

So if I tell grub-install to use /dev/sda1 as install_device, should
it not include the partition table support for sda?  Currently it only
tries to include partition table support for grub_device, which being
an md raid returns nothing.

--=20
Len Sorensen

