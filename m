Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKvGO-0005xN-Sd
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 10:58:36 -0500
Received: from [140.186.70.92] (port=42650 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKvG7-0005tc-26
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:58:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PKvFn-0000yy-Lc
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:58:18 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:45913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1PKvFn-0000ya-IS
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:57:59 -0500
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 2B4CB1377D
	for <grub-devel@gnu.org>; Tue, 23 Nov 2010 10:57:58 -0500 (EST)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 18CF280605; Tue, 23 Nov 2010 10:57:58 -0500 (EST)
Date: Tue, 23 Nov 2010 10:57:58 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101123155758.GD12909@caffeine.csclub.uwaterloo.ca>
References: <4CEBE3A8.8030104@dskd.dk>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4CEBE3A8.8030104@dskd.dk>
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
X-List-Received-Date: Tue, 23 Nov 2010 15:58:36 -0000

On Tue, Nov 23, 2010 at 04:54:16PM +0100, S=C3=B8ren Gr=C3=B8nning Iverse=
n wrote:
>  Hi everyone,
>
> Has anybody had any success multibooting a bootia32.efi setup with Xen =
=20
> on a Mac Pro / Xserve?
>
> I have a MacPro1,1 (dual processor dual core Xeon 2.0 GHz) booting =20
> nicely with bootia32.efi, but would really like to be able to experimen=
t =20
> with having Xen on the same server, since I need to have at least 2-3 =20
> Linux installations running on that particular type of hardware and =20
> would much prefer using virtualization for this ...
>
> I understand that there has been some issues concerning the multiboot =20
> module not being built when specifying ./configure --with-platform=3Def=
i =20
> .... -Is this history now?
>
> It seems that Debian includes the multiboot.mod with the =20
> grub-efi-i386.deb, but exactly what modules does it depend on? -I have =
=20
> tried creating a GRUB2 image file with the multiboot.mod module =20
> included, but it never booted ...

Any reason not to use kvm?  Seems much simpler to use than xen and also
seems to be the way most people are going these days.

--=20
Len Sorensen

