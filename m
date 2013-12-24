Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvMQG-00069a-Vw
	for mharc-grub-devel@gnu.org; Tue, 24 Dec 2013 02:29:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvMQD-000699-Bi
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:28:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvMQC-0006ee-1i
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:28:57 -0500
Received: from mail-ig0-x22f.google.com ([2607:f8b0:4001:c05::22f]:62667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvMQB-0006eZ-RB
	for grub-devel@gnu.org; Tue, 24 Dec 2013 02:28:55 -0500
Received: by mail-ig0-f175.google.com with SMTP id j1so23143064iga.2
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 23:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=NyGqucHr0Gl3qz4PlAEhvj2RIsIzRNCN21c8fFXpIRE=;
	b=AVDodAel97qlMNd9Mbax2nAchkyizF6zvwlBxEq5pFO0cVEsbP0zwDPiL/YIpCng1F
	5qGwpkKQFMEApdY/xqpTZjhzo6XFGpNIr2/MdPbZhSarfcDK3x01fuj+P0qFL7OPd9ag
	2Ft0DGgjVzSsFfv+DuWtRk2kh+nzHje5xEgS6ZEBcuXD1zjhlb4owxEwZnUr05vZuxZ+
	qVfDzmX9R4dH/lwU6ggZ97jpmQD7qo2HK2v/ewFfiBHz/0kMzxkaYT7JkWHn81yR0XyJ
	WRgHRH6dw5z48iIsyQqXX5yvAlCMFQ0EN152W7reEtYBCmNkTG7TrNJ7e+60GJEFizdY
	ncqQ==
MIME-Version: 1.0
X-Received: by 10.42.148.200 with SMTP id s8mr234916icv.67.1387870135164; Mon,
	23 Dec 2013 23:28:55 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Mon, 23 Dec 2013 23:28:54 -0800 (PST)
In-Reply-To: <52B928D0.5060405@gmail.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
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
	<089F5D53-DF80-44BD-A163-2FB5D489C969@colorremedies.com>
	<52B928D0.5060405@gmail.com>
Date: Tue, 24 Dec 2013 15:28:54 +0800
X-Google-Sender-Auth: BwQ112ilY862RfvU5wOzeQHaSmE
Message-ID: <CAOx4COXRmpQvgJm-M9AN8NwSkS_GVR5pEMG2WS57k=9-ijg3+Q@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::22f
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
X-List-Received-Date: Tue, 24 Dec 2013 07:28:59 -0000

2013/12/24 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 24.12.2013 07:12, Chris Murphy wrote:
>>
>> On Dec 23, 2013, at 9:20 PM, Vladimir '=F6-coder/phcoder' Serbinenko <ph=
coder@gmail.com> wrote:
>>
>>> On 24.12.2013 04:43, Chris Murphy wrote:
>>>> d point. Your snapshot tool could first create a read only snapshot, t=
hen for no space
>>>> cost also create a rw snapshot of the read only one, then add the rw s=
napshot to the grub.cfg.
>>>> The tool could give the user the option to always "revert" the changes=
 caused by booting a snapshot
>>>> - this would cause the rw snapshot being deleted and a new rw snapshot=
 created from the read only one.
>>> I don't like the idea of constantly modifying grub.cfg.
>>
>> OK. But in any case, is it valid that we want grub-mkconfig to still be =
able to produce complete and valid grub.cfgs? We don't want it to revert to=
 a snapshot incapable grub.cfg. If the grub.cfg is corrupt or accidentally =
deleted, or /boot must be restored, we'd probably want grub-mkconfig to pro=
duce a fully correct and capable grub.cfg, yes?
>>
> you can use source_extract / configfile_extract to take only entries.
>>> Points to consider:
>>> - core of GRUB be it in embedding area or efi executable isn't snapshot=
table
>>> - core and modules version have to match.
>>> - translations should match originating strings.
>>> Three together imply that snapshotting $prefix/$cpu-$platform is useles=
s
>>> if not outright harmful. modules should reside either in .efi
>>> (mkstandalone way) or in a separate volume, never to be snapshotted.
>>> The path to this volume would be baked in core, so default volume
>>> changes won't create core/module mismatch.
>>
>> Yeah I agree. There's a possible work around if someone can think of why=
 /boot should be snapshotable:
> Did I mention /boot at all? I spoke only about stuff under $prefix.
>> /boot is a subvolume and /boot/grub is also a subvolume;
>
>> if a snapshot is made of /boot it will not contain /boot/grub at all (th=
e creation of a snapshot does not
>
>> recursively create snapshots of subvolumes within a subvolume). So in ef=
fect if /boot/grub is a subvolume
>
>> that will make it immune to being dragged along in a snapshot unintentio=
nally. *shrug* But I'm
>
>> still not imagining a significant advantage to snapshotting /boot.
>>
> /boot has to be snapshotted together with / to ensure coherency between
> kernel, modules and userland. Only $prefix needs exclusion with grub.cfg
> requiring special handling.
>
>>
>>> The configuration of master GRUB could have a list of all
>>> snapshots/distros/w/e (alternatively they could be listed at runtime)
>>> and source a grub.cfg from this snapshot (either directly or after user
>>> has chosen the submenu) setting some variable to indicate the path to
>>> snapshot. This slave grub.cfg would contain only entries.
>>>
>>> Configuration like themes and timeouts would be set on master level.
>>> In case of submenu it's possible to change resolution/theme/font and so
>>> on but it seems like only waste of time.
>>>
>>> Init scripts will take care of creating rw clone of snapshot if necessa=
rry.
>>
>> The user space tool that manages these snapshots, and whatever modificat=
ions
>> need to be made to make them bootable,
> You need special init handling as you need ability to revert several
> times to a given snapshot every time branching to a new series.
>> should be able to give grub whatever
>> it needs to boot these snapshots. If it's possible that grub, via a modu=
le or
>> grub.cfg, can dynamically adjust the menu to show available snapshots to=
 boot
>> from, without constantly modifying grub.cfg, I think that sounds much mo=
re stable.
>>
> insmod regexp
> for x in /debian/*; do
>   if [ -f $x/boot/grub/grub.cfg ]; then
>     submenu "Debian (snapshot at $x)" "$x" {
>       configfile_extract $1/boot/grub/grub.cfg
>     }
> done

As a follow up to your previous example. If we want the grub.cfg
unmodfied from it's snapshot source, we need to dynamically set it's
new subvolume to boot. I suppose a more complete config would
therefore like this.

insmod regexp
for x in /debian/*; do
    if [ -f $x/boot/grub/grub.cfg ]; then
       submenu "Debian (snapshot at $x)" "$x" {
       bootdir=3D"$1"
       rootdir=3D"$1"
       export bootdir
       export rootdir
       configfile_extract $1/boot/grub/grub.cfg
    }
done

Having a way to retain unmodfied copy of grub.cfg in snapshot is
pretty important imho, not only because the snapshot could be
read-only, but also we can diff with snapshots to track it's changes.

And very thankful for the "$1" magic, it heals my headache of variable
assignment per each (sub)menu entries.

Regards,
Michael

>
>>
>>>
>>> In this scenario you don't care what the default volume is, and that's
>>> the way it should be as single btrfs may contain several distributions
>>> but only one can own the default.
>>
>> Yes, I'm strongly leaning toward the user alone should own the default
>> subvolume. Consider that the user can still change the default subvolume=
,
>> and this can't be taken away from them. If a distro uses it, and success=
ful
>> boot depends on the correct subvolume being set as default, the user can
>> inadvertently break boot by changing the set-default. It doesn't sound O=
K
>> to put the user in that situation.
>>
> I don't see any usefullness in default subvolume for fstab-ed disks.
> Every fstab entry should contain explicit subvolume name, possibly
> derived from boot parameters. Default subvolume is mainly interesting
> for removable media.
>
>>
>> Chris Murphy
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

