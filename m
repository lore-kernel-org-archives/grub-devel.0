Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2dZa-0000Ld-IM
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 04:12:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37890)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2dZX-0000HW-3c
	for grub-devel@gnu.org; Mon, 13 Jan 2014 04:12:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2dZV-0004Yl-26
	for grub-devel@gnu.org; Mon, 13 Jan 2014 04:12:39 -0500
Received: from mail-ie0-x22a.google.com ([2607:f8b0:4001:c03::22a]:60350)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2dZU-0004Xc-RZ
	for grub-devel@gnu.org; Mon, 13 Jan 2014 04:12:36 -0500
Received: by mail-ie0-f170.google.com with SMTP id tq11so6973997ieb.1
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 01:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=qUPN7Od+hDtPY82iXUnFkQ0ObKVINTnlJOcQP5WRN50=;
	b=pnxQ2tZWUGW7H4UY6sjjiGAS+pv6f3nCfcd67VQvwkiZdX4zsmKDHPHpthENVIvxjE
	AGeUfOrGkFj8Vzt1qYOOpQJysOzK64MCLgREif2MJeTFf3fezhZugatANC4p8kkIJvAx
	RD6UgpVdhGmmseW26SRg7rPdfABo07CS7Ztb4BI56VEnCyoruqexS5U5kH9zJU1mdbIT
	Kgo6NeJOsR4xo1l1RUahosh//6X9N7Im9VOHcz4RAgVybwqvPiG6/B/lwusd1um4tdV/
	LToWgE+3Ca8a2ALnkt3d8d8XPRauV3vcFASbOQM0XLT+XZ4xI065jnV6SjpJm1z6sXnA
	UmVQ==
MIME-Version: 1.0
X-Received: by 10.43.78.78 with SMTP id zl14mr20026393icb.5.1389604355841;
	Mon, 13 Jan 2014 01:12:35 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Mon, 13 Jan 2014 01:12:35 -0800 (PST)
In-Reply-To: <CAA91j0X=H7bkTBxcMhm20Dr72dZAzAcSF-fGYeN0oOf8omd10w@mail.gmail.com>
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
	<CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
	<CAA91j0X=H7bkTBxcMhm20Dr72dZAzAcSF-fGYeN0oOf8omd10w@mail.gmail.com>
Date: Mon, 13 Jan 2014 17:12:35 +0800
X-Google-Sender-Auth: 8tH8V9nEdVoSgIgl8Olf6pFb92s
Message-ID: <CAOx4COU3yqu1W6SwvGL_ak5Di5iaUtiDyRXOdPpsrcSp0wiqSA@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22a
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
X-List-Received-Date: Mon, 13 Jan 2014 09:12:41 -0000

2014/1/13 Andrey Borzenkov <arvidjaar@gmail.com>:
> On Mon, Jan 13, 2014 at 9:05 AM, Michael Chang <mchang@suse.com> wrote:
>> 2014/1/11 Andrey Borzenkov <arvidjaar@gmail.com>:
>>> =A7=A3 Tue, 24 Dec 2013 05:20:19 +0100
>>> Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com> =A7=E1=
=A7=DA=A7=EA=A7=D6=A7=E4:
>>>
>>>> On 24.12.2013 04:43, Chris Murphy wrote:
>>>> > d point. Your snapshot tool could first create a read only snapshot,=
 then for no space
>>>> > cost also create a rw snapshot of the read only one, then add the rw=
 snapshot to the grub.cfg.
>>>> > The tool could give the user the option to always "revert" the chang=
es caused by booting a snapshot
>>>> > - this would cause the rw snapshot being deleted and a new rw snapsh=
ot created from the read only one.
>>>> I don't like the idea of constantly modifying grub.cfg.
>>>> Points to consider:
>>>> - core of GRUB be it in embedding area or efi executable isn't snapsho=
ttable
>>>> - core and modules version have to match.
>>>> - translations should match originating strings.
>>>> Three together imply that snapshotting $prefix/$cpu-$platform is usele=
ss
>>>> if not outright harmful. modules should reside either in .efi
>>>> (mkstandalone way) or in a separate volume, never to be snapshotted.
>>>> The path to this volume would be baked in core, so default volume
>>>> changes won't create core/module mismatch.
>>>>
>>>
>>> This is true if we mandate that embedded core image is *the*
>>> bootloader. But it can simply chainload core.img from $prefix which wil=
l
>>> guarantee that core.img always matches its modules. This would allow
>>> snapshot $prefix on grub update (or any grub change for that matter) to
>>> have fallback case if anything goes wrong.
>>>
>>> So this is similar to stage1.5, which also in principle could be
>>> installed once and never changed.
>>
>> My concern is on chainloading /fs/core.img appropriate ? It looked to
>> me would likely to fail because the installed lba address has been
>> hardcoded on it and would go back to the origin (stage1.5 per your
>> instance.)
>>
>
> No. LBA is updated in image that is embedded - it is not the same as
> what is kept in core.img. grub-bios-setup modifies it in memory before
> writing into embedding area.

OK. To be more verbose, the question of mine is that I'm uncertain if
we don't explicitly install to a partition using blocklists, the
/fs/core.img would still automatically get blocklists of itself
updated on it's own diskboot.S header or stay with default?

>
>> Or we need a way to control "boot" by jumping to it's loaded second sect=
or.
>>
>>>
>>>> The configuration of master GRUB could have a list of all
>>>> snapshots/distros/w/e
>>>
>>> That exactly means "constantly modifying grub.cfg" on every
>>> snapshot creation, unless I'm mistaken? :)
>>
>> For snapshot creation is possible to not update master config if it's
>> using "dynamic" way of syntax to find the snapshots, as Vladmir has
>> been demonstrated in it's examples.
>>
>
> I replied specifically to "configuration could have a list of all
> snapshots". It is not dynamic :)

Oh. OK.

>
>>>
>>>>                       (alternatively they could be listed at runtime)
>>>> and source a grub.cfg from this snapshot (either directly or after use=
r
>>>> has chosen the submenu) setting some variable to indicate the path to
>>>> snapshot. This slave grub.cfg would contain only entries.
>>>>
>>>
>>> This is a bit cumbersome today. Snapshot is done from master; and as
>>> far as I understand from this discussion, most people like to avoid
>>> special steps to prepare snapshot for booting. Which means that
>>> snapshot contains exactly the same entries as master. We need to either
>>> somehow filter entries, or change how grub configuration is generated.
>>>
>>> Something like
>>>
>>> grub-mkconfig --split
>>>
>>> which creates separate configuration file for each script
>>> in /etc/grub.d allowing master to selectively source (extract entries
>>> from) only parts of it. Or always generate two different configs -
>>> "master" and "slave".
>>
>> It seems like generating a slave config sourced by master in snapshot
>> is less work and intrusive to current grub-mkconfig.
>>
>> I like the idea of --split, and would be great to see the extending of
>> it with ability to update on specified configuration files. For
>> example, we don't forced to run os-prober or other scripts after new
>> kernel entries created.
>>
>>   --split --run=3D10_linux,20_linux_xen
>>
>
> Yes, that would be of course interesting extension in this case.

For your reference, there's reports on openSUSE that os-prober entries
should only be created once and not updated with every grub-mkconfig.
They wanted to update os-prober entries manually since no notification
about foreign os changes thus manual work is more reasonable (to
them). They wanted to avoid the unneeded calls form being taken place
on purpose that is ideally isolated. I think the problem could be
solved more generally by introducing this change.

>
>>>
>>> BTW 30_os-prober will happily fetch boot entries from every existing
>>> snapshot, presenting them all with identical names and "merging" all
>>> boot entries from all snapshots because it generates the same menu id
>>> (it includes only fs UUID, but no subvolume information).
>>
>> Are you suggesting to use os-prober, instead sourced by master config
>> directly for inclusion of boot entries of snapshots ? Or I've
>> misinterpreted it?
>>
>
> Oh, sorry for confusion. I simply meant that current 30_os-prober is
> buggy and needs fixing. I think I have an idea how.

You meant fixing 30_os-prober or getting btrfs snapshot booting to
work ? You already know I've been working on the latter. :)

Thanks,
Michael

>
>>>
>>>> Configuration like themes and timeouts would be set on master level.
>>>> In case of submenu it's possible to change resolution/theme/font and s=
o
>>>> on but it seems like only waste of time.
>>>>
>>>
>>> Another possibility would be to a) snapshot /boot/grub together with th=
e
>>> rest of / and b) chainload grub from snapshot. Then nothing needs
>>> changing at all (except some small magic to set BTRFS subvolume at
>>> runtime). The only problem here is to pass $prefix on chainloaded grub.
>>> For EFI we get this almost for free, but for other platforms I'm not
>>> sure. Could we pass this information as parameter when multiboot'ing
>>> core.img?
>>
>> If the concept could work that's definitely more feasible solution to
>> me as well, if the problems could be sorted out and fixed.
>>
>> Regards,
>> Michael
>>
>>>
>>>> Init scripts will take care of creating rw clone of snapshot if necess=
arry.
>>>>
>>>> In this scenario you don't care what the default volume is, and that's
>>>> the way it should be as single btrfs may contain several distributions
>>>> but only one can own the default.
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

