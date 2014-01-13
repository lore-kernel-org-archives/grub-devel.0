Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2ZiJ-0005hs-QK
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 00:05:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58510)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2ZiG-0005hl-PR
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:05:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2ZiE-0004Mc-So
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:05:24 -0500
Received: from mail-ie0-x22e.google.com ([2607:f8b0:4001:c03::22e]:50950)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2ZiE-0004ML-Lz
	for grub-devel@gnu.org; Mon, 13 Jan 2014 00:05:22 -0500
Received: by mail-ie0-f174.google.com with SMTP id lx4so621389iec.19
	for <grub-devel@gnu.org>; Sun, 12 Jan 2014 21:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=NLi+mpW8lgvKYjqgsPwAz2WeZL7E4mFvxGqdXZR/Sqs=;
	b=nooRZszzM6K/DFpV19f23w/NrY2diIh4FFJkt1qMnuPaSn098hd0Sr3tFcJFG/Ppbd
	jr+MiNxcRN5/Vqzh+vZth5mg1nLLIIjWl0/YyQO/lQWNYxMWqe1notB3epUMGO3lUfyV
	wHn20xaP7SJ7R2/QrN9DVqFNPJwti6njn1WWK8DlfZdaYMIFywH2YOUK95WkKZhpC83Q
	Z3YFWYRj2fNU39FYoRplgBZiH2yq1VwUptJFF/PAb/nKWdqYNI+W3l064XQCIj0+/Gta
	o42e1YdkGYPk+Hf0eI38iTsbSB01B2Zws35pU9tTTq38rbXexN6wd8IYSapIONpY08UT
	4daA==
MIME-Version: 1.0
X-Received: by 10.50.29.65 with SMTP id i1mr16732374igh.39.1389589521577; Sun,
	12 Jan 2014 21:05:21 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Sun, 12 Jan 2014 21:05:21 -0800 (PST)
In-Reply-To: <20140110222338.02c17964@opensuse.site>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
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
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<20140110222338.02c17964@opensuse.site>
Date: Mon, 13 Jan 2014 13:05:21 +0800
X-Google-Sender-Auth: K_u9P5ltqEr1DfqGhxrpSPCMSP4
Message-ID: <CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22e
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
X-List-Received-Date: Mon, 13 Jan 2014 05:05:26 -0000

2014/1/11 Andrey Borzenkov <arvidjaar@gmail.com>:
> =A7=A3 Tue, 24 Dec 2013 05:20:19 +0100
> Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com> =A7=E1=A7=
=DA=A7=EA=A7=D6=A7=E4:
>
>> On 24.12.2013 04:43, Chris Murphy wrote:
>> > d point. Your snapshot tool could first create a read only snapshot, t=
hen for no space
>> > cost also create a rw snapshot of the read only one, then add the rw s=
napshot to the grub.cfg.
>> > The tool could give the user the option to always "revert" the changes=
 caused by booting a snapshot
>> > - this would cause the rw snapshot being deleted and a new rw snapshot=
 created from the read only one.
>> I don't like the idea of constantly modifying grub.cfg.
>> Points to consider:
>> - core of GRUB be it in embedding area or efi executable isn't snapshott=
able
>> - core and modules version have to match.
>> - translations should match originating strings.
>> Three together imply that snapshotting $prefix/$cpu-$platform is useless
>> if not outright harmful. modules should reside either in .efi
>> (mkstandalone way) or in a separate volume, never to be snapshotted.
>> The path to this volume would be baked in core, so default volume
>> changes won't create core/module mismatch.
>>
>
> This is true if we mandate that embedded core image is *the*
> bootloader. But it can simply chainload core.img from $prefix which will
> guarantee that core.img always matches its modules. This would allow
> snapshot $prefix on grub update (or any grub change for that matter) to
> have fallback case if anything goes wrong.
>
> So this is similar to stage1.5, which also in principle could be
> installed once and never changed.

My concern is on chainloading /fs/core.img appropriate ? It looked to
me would likely to fail because the installed lba address has been
hardcoded on it and would go back to the origin (stage1.5 per your
instance.)

Or we need a way to control "boot" by jumping to it's loaded second sector.

>
>> The configuration of master GRUB could have a list of all
>> snapshots/distros/w/e
>
> That exactly means "constantly modifying grub.cfg" on every
> snapshot creation, unless I'm mistaken? :)

For snapshot creation is possible to not update master config if it's
using "dynamic" way of syntax to find the snapshots, as Vladmir has
been demonstrated in it's examples.

>
>>                       (alternatively they could be listed at runtime)
>> and source a grub.cfg from this snapshot (either directly or after user
>> has chosen the submenu) setting some variable to indicate the path to
>> snapshot. This slave grub.cfg would contain only entries.
>>
>
> This is a bit cumbersome today. Snapshot is done from master; and as
> far as I understand from this discussion, most people like to avoid
> special steps to prepare snapshot for booting. Which means that
> snapshot contains exactly the same entries as master. We need to either
> somehow filter entries, or change how grub configuration is generated.
>
> Something like
>
> grub-mkconfig --split
>
> which creates separate configuration file for each script
> in /etc/grub.d allowing master to selectively source (extract entries
> from) only parts of it. Or always generate two different configs -
> "master" and "slave".

It seems like generating a slave config sourced by master in snapshot
is less work and intrusive to current grub-mkconfig.

I like the idea of --split, and would be great to see the extending of
it with ability to update on specified configuration files. For
example, we don't forced to run os-prober or other scripts after new
kernel entries created.

  --split --run=3D10_linux,20_linux_xen

>
> BTW 30_os-prober will happily fetch boot entries from every existing
> snapshot, presenting them all with identical names and "merging" all
> boot entries from all snapshots because it generates the same menu id
> (it includes only fs UUID, but no subvolume information).

Are you suggesting to use os-prober, instead sourced by master config
directly for inclusion of boot entries of snapshots ? Or I've
misinterpreted it?

>
>> Configuration like themes and timeouts would be set on master level.
>> In case of submenu it's possible to change resolution/theme/font and so
>> on but it seems like only waste of time.
>>
>
> Another possibility would be to a) snapshot /boot/grub together with the
> rest of / and b) chainload grub from snapshot. Then nothing needs
> changing at all (except some small magic to set BTRFS subvolume at
> runtime). The only problem here is to pass $prefix on chainloaded grub.
> For EFI we get this almost for free, but for other platforms I'm not
> sure. Could we pass this information as parameter when multiboot'ing
> core.img?

If the concept could work that's definitely more feasible solution to
me as well, if the problems could be sorted out and fixed.

Regards,
Michael

>
>> Init scripts will take care of creating rw clone of snapshot if necessar=
ry.
>>
>> In this scenario you don't care what the default volume is, and that's
>> the way it should be as single btrfs may contain several distributions
>> but only one can own the default.
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

