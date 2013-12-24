Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvHhb-0005BU-JP
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53757)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhY-0005BN-Sf
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhX-0002NA-Cp
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:32 -0500
Received: from mail-ig0-x235.google.com ([2607:f8b0:4001:c05::235]:58056)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VvHhX-0002Mt-5E
	for grub-devel@gnu.org; Mon, 23 Dec 2013 21:26:31 -0500
Received: by mail-ig0-f181.google.com with SMTP id k19so14695231igc.2
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 18:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=eCRs5VJz8n5ZhndxjuU50ZqxiRB81DNwttnNmR6+STM=;
	b=QsB8SmPuQY6+7K+WaoOWJS74+GXzEiRpTsv27FLPuwxL/KNZQflIFWBHD8O4QG4r/Q
	a1R/8+GKCAOHBp0jmQ4dv+vPVm8hZyAtg4wLH0qNXoBzoUqrSWi9va3ftDIID+qN7dho
	WdDtGCPzzZAhjMN3Vgt6yAFl+Yv9f5QOqDGQpj+7ymCIsBc41TzumlkNZLS8AgBb3nt1
	td9xwQ5/dRdgYHhdO2ACqnw2j5FQTNk0AUdFpjqOzuzqCh+FxJYh8DcxfR3S5TUdy2hx
	Xy8XE9gbj6qa39vB2c+cOn/WO6f4ylyYsPCiUVs3rRKHk4V0pqLk6CZzn2dUFK91GLx6
	BEbQ==
MIME-Version: 1.0
X-Received: by 10.50.136.165 with SMTP id qb5mr24319289igb.2.1387851990052;
	Mon, 23 Dec 2013 18:26:30 -0800 (PST)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.199 with HTTP; Mon, 23 Dec 2013 18:26:29 -0800 (PST)
In-Reply-To: <52B45E02.2060006@gmail.com>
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
	<52B45E02.2060006@gmail.com>
Date: Tue, 24 Dec 2013 10:26:29 +0800
X-Google-Sender-Auth: qQqOtzCtC_GvNrtjGuq0NYhKqYc
Message-ID: <CAOx4COXB3Epw7Uhy9M4N+aArXnv-ZF9OvTVhTYm_gopnHNMgJA@mail.gmail.com>
Subject: Re: booting btrfs
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::235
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
X-List-Received-Date: Tue, 24 Dec 2013 02:26:34 -0000

2013/12/20 Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 20.12.2013 15:54, Michael Chang wrote:
>> 2013/12/20 Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>>> On 20.12.2013 10:46, Michael Chang wrote:
>>>> 2013/12/20 Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.c=
om>:
>>>>> On 19.12.2013 17:13, Andrey Borzenkov wrote:
>>>>>> =A7=A3 Mon, 28 Oct 2013 01:44:26 +0100
>>>>>> Vladimir '=A6=D5-coder/phcoder' Serbinenko <phcoder@gmail.com> =A7=
=E1=A7=DA=A7=EA=A7=D6=A7=E4:
>>>>>>
>>>>>>> I changed in trunk to make / refer to real root and modified
>>>>>>> grub-mkrelpath to follow the same convention, even if disk is mount=
ed
>>>>>>> with subvolid.
>>>>>>>
>>>>>>
>>>>>> Can it cause compatibility issues? It means if config file that work=
s
>>>>>> for grub before this change will stop working after. So e.g. attempt=
 to
>>>>>> "configfile /file/from/partition/with/old/grub-mkconfig" will fail.
>>>>>>
>>>>> Normally I'd consider this a problem but the current behaviour is the
>>>>> intended one, just back when the code was written thre were no changi=
ng
>>>>> default yes
>>>>>> May be subvolume support should use different syntax. Something like
>>>>>>
>>>>>> (hd0,1){sv=3Dsubvolume}/xxx
>>>>>> (hd0,1){svid=3DNNN}/yyy
>>>>>>
>>>>> This would complicate the code a lot and commit us to maintaining it
>>>>> long-term. Given that btrfs isn't clasified as stable, I consider thi=
s
>>>>> behaviour change acceptable and it's better to handle this now rather
>>>>> than perpetuating the issue.
>>>>
>>>> Please consider the case if a snapshot was taken against real root fs
>>>> tree to a subvolume with SNAPSHOT_ID. With syntax above providing
>>>> mount option support we can possibly boot that snapshot with this
>>>> config.
>>>>
>>>>   set root=3D(hd0,1){svid=3D<SNAPSHOT_ID>}
>>>>   set prefix=3D($root)/boot/grub2
>>>>   normal
>>>>
>>>> Without the syntax support it's almost impossible to do that. At lease
>>>> I can't figure out any.
>>>>
>>> Every volume has a name, even if you don't know it. Use grub-mkrelpath
>>> to find out.
>>
>> That means we need to modify the grub,cfg in snapshot to make files
>> used by config refer to new path output by grub-mkrelpath (relative to
>> real root), right ? That could be difficult to manage especially if
>> you have a lot of snapshots and the update takes time to finish.
>>
>> Compare to use path relative to snapshot's fs root, we can leave the
>> grub.cfg in snapshot unmodified and by setting snapshot id or name in
>> a master config to switch the snapshot we want to boot. That will make
>> things a lot easier.
>>
> This is not a reason to force part of path name to become part of device
> name. Also it leaves problem of passing right options to kernel to mount
> right root open.

OK.

> Because generated config in snapshot will reset $root, any attempt to
> alter its behaviour by setting $root will fail anyway.
> Sounds like this needs additional complications in generated grub.cfg
> when on btrfs (E.g. overrideable $subvolume variable) and attempts to
> change device naming schemes don't really solve any of problems but
> create bunch of new ones.
> The real solution for your problem has to involve sth like:
> if [ x$bootdir =3D x ]; then
>    bootdir=3D<precomputed bootdir>
> fi
> if [ x$rootdir =3D x ]; then
>    rootdir=3D<precomputed rootdir>
> fi
>
> ...
> search ....
> linux $bootdir/vmlinuz-.... root=3D.. subvol=3D$rootdir
> initrd $bootdir/initrd.img

Thanks. I will give this config a try.

>> Probably a case is in os-prober, we can use that feature to have
>> grub-mount test subvolumes without resorting to linux mount. But I
>> admit that the gain is little.
>>
> Why isn't the use of subvolume name appropriate?

OK. I realized that can use subvolume name in path and therefore don't
need the mount options.

Thanks,
Michael

> One of these days, just for the people who insist un numeric ids rather
> than names I should write a patch to Linux which ones files only by
> inode id and no file name.
>> Regards,
>> Michael
>>
>>>> Thanks,
>>>> Michael
>>>>
>>>>>> And continue to interpret old syntax as relative to default.
>>>>>>
>>>>>>
>>>>>>
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>
>>>>>
>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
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
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

