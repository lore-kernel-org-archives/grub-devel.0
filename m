Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bRgeV-00007q-06
	for mharc-grub-devel@gnu.org; Mon, 25 Jul 2016 10:14:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48764)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1bRgeT-00006U-1G
	for grub-devel@gnu.org; Mon, 25 Jul 2016 10:14:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1bRgeP-0007jU-0J
	for grub-devel@gnu.org; Mon, 25 Jul 2016 10:14:36 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:48402)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1bRgeO-0007jK-Qe
	for grub-devel@gnu.org; Mon, 25 Jul 2016 10:14:32 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[IPv6:2620:101:f000:4901:c5c:0:caff:e12e])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id E13A3121534
	for <grub-devel@gnu.org>; Mon, 25 Jul 2016 10:14:29 -0400 (EDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=csclub.uwaterloo.ca;
	s=csc; t=1469456070;
	bh=Jy/kLmoP6ngcuhyJ+ROSL7HyLN+TXt0d+APXZLGZLaE=;
	h=From:Date:To:Subject:References:In-Reply-To:From;
	b=iX0+jYHsyrnBaOO0F1PX2DDdjBeZpUJShDqhQWDZRc9d1oD4y12qXAMJRm8vyoydL
	HF3aYpQ/iwBVS7xX3uP7n4i7vBF8gyOH2hpjNyyArIRLVJwxrTXmQajuetiTXEXUJi
	2a4snVrpTeoMBUVUAZpWp9IfrsUt/l5MHlZ4d5To=
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Mon, 25 Jul 2016 10:14:29 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Mon, 25 Jul 2016 10:14:29 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Grub2 please help
Message-ID: <20160725141429.GE26597@csclub.uwaterloo.ca>
References: <2}8.15zAh.4C0}4SFSZVZ.1NbFqj@seznam.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2}8.15zAh.4C0}4SFSZVZ.1NbFqj@seznam.cz>
User-Agent: Mutt/1.5.23 (2014-03-12)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 129.97.134.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Jul 2016 14:14:38 -0000

On Sun, Jul 24, 2016 at 07:38:53PM +0200, slavikfm@seznam.cz wrote:
> I=C2=A0 am searching and finding info how chainloading whole ISO to usi=
ng his=C2=A0
> original bootloader. As well=C2=A0as Ubuntu ISO, Puppy ISO, Windows ins=
tall ISO=C2=A0
> and similarly. I spent much time and i did not successful and erudite=C2=
=A0man=20
> from local Ubuntu forum wrote that is impossible. I am unbelieving :-)=C2=
=A0and=20
> so ask to you as development team.

If the software expects to read an ISO, then it expects to talk to some
hardware optical drive.

Tools like unetbootin makes things work by knowing how each image it
supports works, and extracting required boot files and booting them
differently than the ISO would (the ISO tends to use el torito boot),
and relying on the thing being booted to work without an optical drive
(many linux installers support ISO files on USB sticks after all).

So since the OS being booted has native drivers for acciding the optical
drive to read the ISO it is supposed to be booted from, unless you
implement a virtualmachine/hypervisor that fully emulates the hardware
of that optical drive, you are not going to make the OS believe there
is an optical drive there.  Of course at that point you are not installin=
g
on the native machine anymore, which probably defeats the purpose.

chainloading works for OSs on a hard disk because everything involved
expects to be run from a harddrive.  There is nothing that has to be
emulated.

So really, the claim that it can't be done is correct.

There exists a USB key you can buy which has a lot of smarts inside
it which emulates a full USB optical drive using an ISO selected from
the USB key.  That works, because it looks exactly like a physical USB
optical drive.  As long as the OS supports USB, it would work.  But pure
software, it can't be done.  Anything you do, will be bypassed by any
real OS (so DOS you can probably get away with tricking with BIOS hooks),=
.

--=20
Len Sorensen

