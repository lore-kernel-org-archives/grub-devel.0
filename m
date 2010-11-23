Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKyTk-0003r1-0c
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 14:24:36 -0500
Received: from [140.186.70.92] (port=39922 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKyTN-0003qM-Bk
	for grub-devel@gnu.org; Tue, 23 Nov 2010 14:24:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PKyT6-0002jr-GU
	for grub-devel@gnu.org; Tue, 23 Nov 2010 14:24:13 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:40626)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PKyT6-0002jd-Af
	for grub-devel@gnu.org; Tue, 23 Nov 2010 14:23:56 -0500
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 5EF5E12CFC
	for <grub-devel@gnu.org>; Tue, 23 Nov 2010 14:23:55 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 4F3F812D05; Tue, 23 Nov 2010 14:23:55 -0500 (EST)
Date: Tue, 23 Nov 2010 14:23:55 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101123192355.GF12909@caffeine.csclub.uwaterloo.ca>
References: <4CEBE3A8.8030104@dskd.dk>
	<20101123155758.GD12909@caffeine.csclub.uwaterloo.ca>
	<4CEC0003.8080606@dskd.dk>
	<20101123181744.GE12909@caffeine.csclub.uwaterloo.ca>
	<4CEC0702.8060200@dskd.dk>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4CEC0702.8060200@dskd.dk>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 EFI and multiboot.mod for use with Xen
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Nov 2010 19:24:34 -0000

On Tue, Nov 23, 2010 at 07:25:06PM +0100, S=C3=B8ren Gr=C3=B8nning Iverse=
n wrote:
> I have had no issues at all with grub2 on bios based PCs (only a small =
=20
> issue with the Xen pv-ops dom0 kernel needing a kernel mode line to boo=
t =20
> correctly, but I always custom compile these kernels anyhow, so that wa=
s =20
> of very minor importance ...
>
> But I'll give grub-efi-i386 an extra shot!

Is EFI on your machine 32 or 64bit?

http://grub.enbug.org/TestingOnMacbook seems to say that it matters on
the Mac.

--=20
Len Sorensen

