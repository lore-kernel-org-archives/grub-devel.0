Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvHi0-0005Q3-SV
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 21:27:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhx-0005Px-Pn
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhw-0002TL-DE
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:57 -0500
Received: from mail-ie0-x236.google.com ([2607:f8b0:4001:c03::236]:48904)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhw-0002TG-6W
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:56 -0500
Received: by mail-ie0-f182.google.com with SMTP id as1so6685027iec.13
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 18:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type:content-transfer-encoding;
	bh=neG6mNAaoevcnU1eOd6N8NXK8/h4P50mysSqn0yHXE8=;
	b=dqAKY8ln7gGVIEPu6D8aE3Xw0n4oxhPv0ZkFX9eudBRi90yOfSCx53GW/NoAxrVAQ2
	IyKBiMeYbYQtBsycI/bFLKYW2MD3pVfim6s4w+krQ61YbKGux8U4CPURVdd+Oit4XIas
	j8JGrVcFiBs5yu8w7Xs24z5VoL9tiA1dcUb8CpZ4/anjL955UbWIrMMWQ/5tXElFUMTl
	CdqAE9InDzFTaR8HKuIrNzx2N5EHyoV0aclLQbe7N2A5iBeMta+xq4PJctI6NXsL7sqi
	YyFfcrXrFO+nCylAI4VXbDejDTM4CpSwyk7/PkOiNtL72tlU8YBpGOcQAA0ctWcXhzYK
	QwzQ==
MIME-Version: 1.0
X-Received: by 10.50.79.196 with SMTP id l4mr24158703igx.39.1387852015720;
	Mon, 23 Dec 2013 18:26:55 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Mon, 23 Dec 2013 18:26:55 -0800 (PST)
In-Reply-To: <946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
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
Date: Tue, 24 Dec 2013 10:26:55 +0800
X-Google-Sender-Auth: siUaMq_ncqh1zEYcO8NC4HqFghE
Message-ID: <CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: Chris Murphy <lists@colorremedies.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 24 Dec 2013 02:26:59 -0000

2013/12/21 Chris Murphy <lists@colorremedies.com>:
>
> On Dec 20, 2013, at 7:54 AM, Michael Chang <mchang@suse.com> wrote:
>
>>> Every volume has a name, even if you don't know it. Use grub-mkrelpath
>>> to find out.
>>
>> That means we need to modify the grub,cfg in snapshot to make files
>> used by config refer to new path output by grub-mkrelpath (relative to
>> real root), right ? That could be difficult to manage especially if
>> you have a lot of snapshots and the update takes time to finish.
>
> This isn't just a problem for core.img looking for the wrong grub.cfg for=
 a /boot on Btrfs subvolume snapshot. It's a problem for that grub.cfg poin=
ting to the wrong root snapshot. And it's a problem for the /etc/fstab on t=
hat root snapshot, which is likewise incorrect and will be asking for the w=
rong subvolumes to be mounted.

I can't deny these problems. The snapshot booting is not possbile be
done solely by bootloader, some additional works in systems, be it
refining /etc/fstab or initrd moutning subvolues and whatever .. could
be necessary.

Now I tend to agree that supporting config for snapshot booting
shouldn't be upstream's consideration due to it's compliexity and
dependency to system, Despite on this, I still like to ask : Did
upstream think about any patch trying to provide relative path support
for btrfs subvolume name or id's a worthy work or not?

>
> I really don't think snapshot management is GRUB's job. I think all of th=
is snapshot management is a userspace tool, and it's going to have to figur=
e out a way to deal with this. And probably the simplest solution in the sh=
ort term is for this user space tool to rename the subvolumes. So e.g. subv=
olumes:
>
> boot
> root
> home
>
> And their read only snapshots:
>
> boot_ro.1
> boot_ro.2
> root_ro.1
> root_ro.2
> home_ro.1
> home_ro.2
>
> The user uses a tool to indicate they now want to boot "the most recent s=
napshot", and the tool does:
>
> mv boot boot_ro.0
> mv root root_ro.0
> mv home home_ro.0
> btrfs subvol snapshot boot_ro.1 boot
> btrfs subvol snapshot root_ro.1 root
> btrfs subvol snapshot home_ro.1 root
>
> The lack of -r makes the snapshots rw, the file system metadata contains =
relationship information: each snapshot has a uuid, and a parent uuid. And =
the parent contains information about each snapshot made of it. But all of =
this is domain of the snapshot tool. That's a lot easier than having to go =
find fstab, grub.cfg, and figure out how to get core.img to know what boot =
subvolume was intended, etc.

Thanks.  It can be a solution for some use cases but for the one I
want to achieve it's insufficent. What I'm looking for is to list the
available snapshots in the boot menu for selecting and then booting to
it.

>
>
>> Compare to use path relative to snapshot's fs root, we can leave the
>> grub.cfg in snapshot unmodified and by setting snapshot id or name in
>> a master config to switch the snapshot we want to boot. That will make
>> things a lot easier.
>
> That sounds something like the Bootloaderspec, which I like in principle =
in that it recognizes how hostile the distributions are at breaking the boo=
t behavior of the prior OS, in multiboot contexts. But there's some other t=
hings that just don't seem workable, and it's also not even adopted upstrea=
m yet by GRUB and I don't know what the status of this whole idea is.

It's not a good idea for me either that making os installation to a
subvolume, and use set-default to make it default root. That's indeed
overly complicated. Meanwhile the snapshot is not for os installation,
people occasionally want to boot into it for special reasons like he
want to find from when his system performance start downgrading. I'd
consider such multiboot should not consider os installtion be in
snapshots .. because it makes no sense.

>
> I think the idea of snapshots in the domain of a boot manager/boot loader=
 is really overly complicated. For another thing, it's not really appropria=
te to do a rollback and then immediately start modifying it by booting from=
 it. What you'd want to do is snapshot the rollback, and then use that "clo=
ned" copy of the rollback, leaving the original rollback in place. Otherwis=
e the provenance of that <inserttime> snapshot is obliterated.

I think that's like seed device and yes there should have such
handling in initrd to use a clone copy of read-only snapshots when
your kernel parameters are asking to mount it as /.

>
> And with all of these snapshots being created, something to clean up all =
these bouquets is necessary. Do we really want GRUB doing that also? I just=
 this this is out of scope for GRUB.

That's definitely not GRUB should care about. :)

>
> An FHS for Btrfs installation locations and shapshot behaviors is possibl=
y needed, so the distributions aren't stepping all over each other in an ev=
en worse way that booting already is.

Thanks for your ideas and feedbacks.

Regards,
Michael

>
> Chris Murphy

