Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvIuS-0000oL-1k
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 22:43:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvIuJ-0000nc-Vp
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:43:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvIuC-00044C-JP
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:43:47 -0500
Received: from [50.115.112.57] (port=58747 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VvIuC-00043f-BC
	for grub-devel@gnu.org; Mon, 23 Dec 2013 22:43:40 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:51380
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VvIu7-000n99-Rk; Mon, 23 Dec 2013 20:43:35 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
Date: Mon, 23 Dec 2013 20:43:34 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
	<20131016065045.51027e72@opensuse.site>
	<CD46B769-CB60-4513-A082-54325A140E1E@colorremedies.com>
	<526DB36A.7090201@gmail.com>
	<20131219201350.289470c7@opensuse.site>
	<52B3376A.7030301@gmail.com>
	<CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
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
X-List-Received-Date: Tue, 24 Dec 2013 03:43:54 -0000


On Dec 23, 2013, at 7:26 PM, Michael Chang <mchang@suse.com> wrote:

> Now I tend to agree that supporting config for snapshot booting
> shouldn't be upstream's consideration due to it's compliexity and
> dependency to system, Despite on this, I still like to ask : Did
> upstream think about any patch trying to provide relative path support
> for btrfs subvolume name or id's a worthy work or not?

My vague recollection is that it did used to work this way before 2.00, =
but maybe was unintended?

> Thanks.  It can be a solution for some use cases but for the one I
> want to achieve it's insufficent. What I'm looking for is to list the
> available snapshots in the boot menu for selecting and then booting to
> it.

OK in that case the tool creates the snapshots, modifies its fstab, and =
updates grub.cfg so they're displayed.

Direct editing of grub.cfg is fragile in that the user could run =
grub-mkconfig at any time. It's better for the tool to use an existing =
entry as a template, and add snapshot entries to 40_custom, then run =
grub-mkconfig.=20

Another thing to note is that there are UEFI computers shipping that =
don't have USB initialized by the firmware by default at boot time. So =
the user couldn't use this menu on such systems - which some have =
suggested will become increasingly common. This implies a snapshot tool =
that provides the UI to choose snapshots prior to rebooting into that =
snapshot.

> Meanwhile the snapshot is not for os installation,
> people occasionally want to boot into it for special reasons like he
> want to find from when his system performance start downgrading. I'd
> consider such multiboot should not consider os installtion be in
> snapshots .. because it makes no sense.

I understand. I mean it's eventually feasible for a single Btrfs volume =
to contain multiple distributions in their own subvolumes, because Btrfs =
volumes are designed to be large, and easily extend to multiple devices.

It's essentially the same as multiboot without Btrfs at all, the =
core.img would point to a stable "master" grub.cfg that in turn uses =
configfile to point to the grub.cfg for each distribution. Each =
distribution maintains its own grub.cfg without modifying the "master" =
that core.img is pointing to. It would be nice if distributions made =
this configuration easy for users to implement.

I think this might be better than doing it with set-default and leave =
that strictly a user domain function/short cut to being able to mount =
without -o subvol=3D option.

>=20
>>=20
>> I think the idea of snapshots in the domain of a boot manager/boot =
loader is really overly complicated. For another thing, it's not really =
appropriate to do a rollback and then immediately start modifying it by =
booting from it. What you'd want to do is snapshot the rollback, and =
then use that "cloned" copy of the rollback, leaving the original =
rollback in place. Otherwise the provenance of that <inserttime> =
snapshot is obliterated.
>=20
> I think that's like seed device and yes there should have such
> handling in initrd to use a clone copy of read-only snapshots when
> your kernel parameters are asking to mount it as /.

Yes good point. Your snapshot tool could first create a read only =
snapshot, then for no space cost also create a rw snapshot of the read =
only one, then add the rw snapshot to the grub.cfg. The tool could give =
the user the option to always "revert" the changes caused by booting a =
snapshot - this would cause the rw snapshot being deleted and a new rw =
snapshot created from the read only one.


Chris Murphy


