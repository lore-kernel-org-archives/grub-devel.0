Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMKzI-0001VA-BD
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 11:15:36 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38182)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKzB-0001Tm-Eg
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:15:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKz1-0003Ld-CA
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:15:29 -0400
Received: from out1b.mail.omroep.nl ([145.58.30.185]:57129)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Leo.Baltus+grub2@tech.omroep.nl>) id 1SMKz0-0003Jp-To
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:15:19 -0400
Received: from localhost (ou1bclean [10.10.30.159])
	by out1b.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	F13C7400333
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 17:15:16 +0200 (CEST)
X-Virus-Scanned: NPO ICT
Received: from tech1a.mail.omroep.nl (tech1a.mail.omroep.nl [145.58.71.108])
	by out1b.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTP id
	DB68C400332
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 17:15:16 +0200 (CEST)
Received: from localhost (unknown [IPv6:2a02:458:101:13:21f:29ff:fe39:5d45])
	by tech1a.mail.omroep.nl (Postfix MTA - NPO ICT) with ESMTPSA id
	C231A2015AC0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 17:15:16 +0200 (CEST)
Date: Mon, 23 Apr 2012 17:15:16 +0200
From: Leo Baltus <Leo.Baltus+grub2@tech.omroep.nl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 md-linear unsupported?
Message-ID: <20120423151516.GE31280@omroep.nl>
References: <20120423131942.GB31280@omroep.nl> <4F95607A.8070300@kiilerich.com>
	<20120423142543.GD31280@omroep.nl>
	<CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
X-Disclaimer: Geregistreerd bij Kamer van Koophandel Gooi & Eemland onder nr
	32043579 Registered at the Chamber of Commerce
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 145.58.30.185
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
X-List-Received-Date: Mon, 23 Apr 2012 15:15:35 -0000

Op 23/04/2012 om 23:02:45 +0800, schreef Bean:
> I believe it only support raid level 0/1/4/5/6/10. It's easy to add
> linear support, but i guess grub2 is currently in frozen state so you
> might need to wait a bit.

Thanks, I'll wait.=20

>=20
> On Mon, Apr 23, 2012 at 10:25 PM, Leo Baltus
> <Leo.Baltus+grub2@tech.omroep.nl> wrote:
> > Op 23/04/2012 om 16:00:26 +0200, schreef Mads Kiilerich:
> >> On 04/23/2012 03:19 PM, Leo Baltus wrote:
> >> >Hi,
> >> >
> >> >I just tested with grub2-1.99-13 (fedora16) on an md-device with ra=
id-
> >> >level 'linear'.
> >> >
> >> >On grub2-install is says:
> >>
> >> Exactly which full command is it that fails?
> >
> > Im am working from a busybox shell, prepare my disk, mount on /mnt,
> > polulate it with rsync, bind mount dev on it and do
> >
> > =A0 =A0 =A0 =A0chroot /mnt grub2-install /dev/sda
> >>
> >> What do you have in /boot/grub2/device.map?
> >>
> >
> > I'm not using a device.map
> >
> >>
> >> >error: unsupported RAID level: -1.
> >> >/sbin/grub2-probe: error: no such disk.
> >> >Auto-detection of a filesystem of /dev/md0 failed.
> >> >
> >> >Is this really unsupported?
> >> >
> >>
> >

--=20
Leo Baltus, internetbeheerder                         /\
NPO ICT Internet Services                            /NPO/\
Sumatralaan 45, 1217 GP Hilversum, Filmcentrum, west \  /\/
beheer@omroep.nl, 035-6773555                         \/

