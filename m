Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YEbC2-0000vS-LS
	for mharc-grub-devel@gnu.org; Fri, 23 Jan 2015 05:10:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38805)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEbBw-0000l5-1X
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:10:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEbBu-0004n8-TZ
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:10:15 -0500
Received: from mail-qg0-x22d.google.com ([2607:f8b0:400d:c04::22d]:59517)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YEbBu-0004n0-PJ
	for grub-devel@gnu.org; Fri, 23 Jan 2015 05:10:14 -0500
Received: by mail-qg0-f45.google.com with SMTP id q107so5330591qgd.4
	for <grub-devel@gnu.org>; Fri, 23 Jan 2015 02:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=9Y89wp81HlgGmFrPQ6NJe+/qHfAw81EzjVCccTUjbcw=;
	b=FMlPpM4GiYJOJkGIB9DW0IYI7AnvIvxdcB6PV8FzXU2eIgcbT+A3EtYJ1fv54JqwBE
	ZW1QQbsD1Y1uhZbn1w7m1qJXhe0PESDp0qCSe15aq+Y/B86P/s6jUgxIdb9aui9KZLBH
	b8SR7lxthHpuWnCs3qgbg3bYyeZsctxSR2IK0i9K07Sex05FSwxH8Ve3TA7Wpe4dFKg8
	cCN4NP2q55c1AU9r85iSjZPa4ilFTuntAyTOo6etpw4H8t0ZlOV3FVTCaLzPIqxRJxaM
	uDMW2Fp6u3hpG4KGXR0qoSeEk04jKlsEyxyWEaCV8J44VQ5J6OK5gKkD8oO2nFhEp3Fq
	38aA==
MIME-Version: 1.0
X-Received: by 10.140.18.131 with SMTP id 3mr11694979qgf.50.1422007814415;
	Fri, 23 Jan 2015 02:10:14 -0800 (PST)
Received: by 10.140.142.206 with HTTP; Fri, 23 Jan 2015 02:10:14 -0800 (PST)
In-Reply-To: <54C21824.6060407@gmail.com>
References: <54C16AD2.7090808@pcbsd.org> <54C17680.9080804@gmail.com>
	<CAA91j0Ue=vv8nRa_2uYTu5RrLGr6zKX4O1-qMv-4qk5szV71WQ@mail.gmail.com>
	<54C21824.6060407@gmail.com>
Date: Fri, 23 Jan 2015 13:10:14 +0300
Message-ID: <CAA91j0VJGnHwxvbOs4Txc_8BcbaLAUcj5826XGqq6TPcYTeSsw@mail.gmail.com>
Subject: Re: Does grub-mkrescue support UEFI hybrid USB/DVD images?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22d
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
X-List-Received-Date: Fri, 23 Jan 2015 10:10:21 -0000

On Fri, Jan 23, 2015 at 12:45 PM, Vladimir '=CF=86-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
> On 23.01.2015 10:40, Andrei Borzenkov wrote:
>> On Fri, Jan 23, 2015 at 1:15 AM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>>> On 22.01.2015 22:25, Kris Moore wrote:
>>>>
>>>> Hey all,
>>>>
>>>> We are trying to create hybrid USB/DVD images, and they work just fine
>>>> on BIOS. However it doesn't seem to work when creating UEFI.
>>>>
>>> Try this:
>>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.=
c
>>> index 3b12c34..983afdb 100644
>>> --- a/grub-core/disk/efi/efidisk.c
>>> +++ b/grub-core/disk/efi/efidisk.c
>>> @@ -862,9 +862,7 @@ grub_efidisk_get_device_name (grub_efi_handle_t *ha=
ndle)
>>>           if (! ctx.partition_name)
>>>             {
>>>               grub_disk_close (parent);
>>> -             if (is_cdrom)
>>> -               return grub_strdup (device_name);
>>> -             return 0;
>>> +             return grub_strdup (device_name);
>>
>> How is it possible? So we have EFI device path that refers to
>> partition (or at least to something that does not start on device
>> first block) but grub does not see this partition? In case of CD-ROM
>> this happens because CD-ROM media subtype actually refers to ESP and
>> so points inside CD-ROM. But how it can happen for hard disk?
>>
> I think his EFI uses eltorito even from the stick. In that case we end
> up in exactly the same scenario as CD-ROM.

That's fine but then I expect CD-ROM subtype. I'd love to see full device p=
ath.

>> Kris, could you add output of device path (grub_efi_print_device_path)
>> at the beginning?
>>
>>
>>>             }
>>>
>>>           dev_name =3D grub_xasprintf ("%s,%s", parent->name,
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

