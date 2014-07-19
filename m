Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X8ccH-0006pF-Q8
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2014 17:56:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1X8cc8-0006oN-M3
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:56:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1X8cc0-0000od-K2
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:56:20 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:31331)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1X8cc0-0000gX-Dm
	for grub-devel@gnu.org; Sat, 19 Jul 2014 17:56:12 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id s6JLt79J021996
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sat, 19 Jul 2014 21:55:08 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	s6JLt60I027657
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Sat, 19 Jul 2014 21:55:06 GMT
Received: from ubhmt109.oracle.com (ubhmt109.oracle.com [156.151.24.14])
	by userz7022.oracle.com (8.14.5+Sun/8.14.4) with ESMTP id
	s6JLt5OU011522
	for <grub-devel@gnu.org>; Sat, 19 Jul 2014 21:55:05 GMT
Received: from [192.168.2.154] (/73.189.216.229)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sat, 19 Jul 2014 14:55:05 -0700
From: "seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
Subject: Re: Booting FreeBSD 10 from grub on Solaris 11.1 (grub 1.99)
Message-Id: <5F8AAA4B-6039-416C-B267-5420785FFE62@oracle.com>
Date: Sat, 19 Jul 2014 14:55:02 -0700
References: <CAGfO01xqQ0wVYp91Pz9kZFe4VC44YKOzkGCEzgOVQivBGphJAA@mail.gmail.com>
In-Reply-To: <CAGfO01xqQ0wVYp91Pz9kZFe4VC44YKOzkGCEzgOVQivBGphJAA@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: iPhone Mail (11D257)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Sat, 19 Jul 2014 21:56:28 -0000

Hi,

  If you can try this from qemu, you can get down to the machine level to fi=
gure out what's going wrong.  Booting FreeBSD is something we never really t=
ested unfortunately but if there are issues that perhaps existed in the trun=
k at the point we forked grub for Solaris, we might need to add some patches=
. If you can help to figure out which those are, I'll get those integrated. =
 Sorry about the inconvenience!

  Thanks,
  --S

> On Jul 19, 2014, at 2:44 PM, Noel Hunt <noel.hunt@gmail.com> wrote:
>=20
> I have a FreeBSD 10.0/Solaris 11.1 dual-boot machine. Solaris was
> installed after FreeBSD and since it uses grub by default I am using
> that to boot. Currently I am just invoking /boot/loader from grub.cfg
> in Solaris to boot FreeBSD, but I would like to boot directly. This
> just doesn't work.
>=20
> I have installed grub2 on FreeBSD via ports, and run `grub-mkconfig'
> to get some entries for grub.cfg which I have simply applied to the
> Solaris installation (via the custom.cfg script).
>=20
> But, this entry just doesn't work. I have tried running each command
> by hand at the grub CLI with debugging but after all the debug output
> is printed (not revealing anything abnormal) the screen goes black
> and the machine reverts to the normal power-on screen, and the
> boot selection process starts all over again.
>=20
> This is the entry:
>=20
> menuentry 'FreeBSD, with kFreeBSD kernel' {
>         insmod part_gpt
>         insmod ufs2
>         search --no-floppy --fs-uuid --set=3Droot 53a87fa1e9b6256d
>         echo 'Loading kernel of FreeBSD kernel ...'
>         kfreebsd  /boot/kernel/kernel
>         kfreebsd_loadenv   /boot/device.hints
>         kfreebsd_module_elf     /boot/kernel/ufs.ko
>         set kFreeBSD.vfs.root.mountfrom=3Dufs:ufsid/53a87fa1e9b6256d
>         set kFreeBSD.vfs.root.mountfrom.options=3Drw
> }
>=20
> If I could see what actually happens at the grub `boot' I might be
> able to fix this, but it doesn't look like there are any other debug
> mechanisms for grub apart from `set debug=3Dall'.
>=20
> I tried to add different flags to the kernel invocation, -v and -d but
> nothing happened. The screen goes black and reverts to a normal
> grub boot menu.
>=20
> Are there any mechanisms inside grub to get more debugging
> information?
>=20
> Noel Hunt
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

