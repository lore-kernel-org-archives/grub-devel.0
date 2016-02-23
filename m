Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aYHHD-0001BO-5j
	for mharc-grub-devel@gnu.org; Tue, 23 Feb 2016 13:01:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53310)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aYHH9-00018C-UA
	for grub-devel@gnu.org; Tue, 23 Feb 2016 13:01:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aYHH8-0007nf-Tr
	for grub-devel@gnu.org; Tue, 23 Feb 2016 13:01:31 -0500
Received: from mail-io0-x22c.google.com ([2607:f8b0:4001:c06::22c]:33331)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aYHH8-0007nV-Mj
	for grub-devel@gnu.org; Tue, 23 Feb 2016 13:01:30 -0500
Received: by mail-io0-x22c.google.com with SMTP id z135so221691175iof.0
	for <grub-devel@gnu.org>; Tue, 23 Feb 2016 10:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=saville-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=Bh34Z0JbOxS6jPMvhNN26xnKYM90Q2pdbq21V94KCwU=;
	b=LZ5VttvVbzVlskE32SqfvjMA6B96Mk8+0MfUPtmcTCMo1MUHXhPKOWQO/qOZlmOtPi
	VZNINcH3l6oPty4YRCGFCi5ElkiQkOBuDgwuaOccirs72p3a6PMr0djr2XJCK2RDnlvz
	QGu1vMmDTrA2OJKvqUvbyg0b5YncB4/DZ9VtMpV2iB6mYj/zF1NPj1na4J8cbWTt4fKC
	oUPWpYaeXX8wQTvDY4DubmNIsTf4PNZfvTvsU86CKG4pe0PJZxOHhJgZqa8+nC5Dzeo4
	B5c/yYZuZOFxXmatI5xdlfl1HWdBLLbH2XG5u2Ztalv8drdLZ8AVYcnCzvU1pvnTTcnV
	biMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-type:content-transfer-encoding;
	bh=Bh34Z0JbOxS6jPMvhNN26xnKYM90Q2pdbq21V94KCwU=;
	b=fbaI4aRm/kzuOV8CwwK7QmP3zfA+Bkv4YpMDRALsVYejd/P1V8a3i/+144zMYuDypf
	7UVvxdfqUHp6Eop/Qa6x6ahKekiROAhmYHxs6MnWXL0Y1F5M5TkKbpP+wnqBrbpvM+om
	Ctp7qpbRDQiwgKPbPaGaO2wZ7zvXILx/zozg2Q9Hx+UEU7iebl9NSbh11EhGPUlB7qSi
	HRSScTTT88yyBmxB+svXNypuZXhSvY9xwvLVOUepdLg0qZckexhKJiBIT60XnNdyg1lB
	OaUMQCdOtbN4EDsxteYtQ6ivyGBfXzw1fWt0VjkrOX3mucmNL9GULeaWILmu+dB+5x30
	QvYQ==
X-Gm-Message-State: AG10YOQjAhnDIIpRgXLWrav8WQRbo2EvOj0POQCOIB/YAQEXwhzkjAsuU7Ttx+0now66vOAB1hi0qJXiqAWk9g==
X-Received: by 10.107.132.214 with SMTP id o83mr36609254ioi.32.1456250489683; 
	Tue, 23 Feb 2016 10:01:29 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.73.2 with HTTP; Tue, 23 Feb 2016 10:01:10 -0800 (PST)
In-Reply-To: <56CBF8BB.6020201@gmail.com>
References: <CAKk8ispV-s2Ts7HCYLOUjucaSfNXMF0uM6n1eA18xkWYnmQ1rw@mail.gmail.com>
	<56C028E2.5000502@gmail.com>
	<CAKk8isrojCksNN4Y74npYY3WU4NnKEWWp5YOoj-mWygp_Vp=Og@mail.gmail.com>
	<56CBF8BB.6020201@gmail.com>
From: Wink Saville <wink@saville.com>
Date: Tue, 23 Feb 2016 10:01:10 -0800
Message-ID: <CAKk8iso2sQnbpbRYLunK7NTDqsgp3po+ryz8LnKorqs6ah_7ZA@mail.gmail.com>
Subject: Re: multiboot_mmap_entry.zero isn't zero
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22c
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
X-List-Received-Date: Tue, 23 Feb 2016 18:01:33 -0000

Thanks!

On Mon, Feb 22, 2016 at 10:14 PM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 14.02.2016 14:24, Wink Saville =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> I'm using multiboot2 and I see a zero field in grub/include/multiboot2.h=
:
>>
>> struct multiboot_mmap_entry
>> {
>>   multiboot_uint64_t addr;
>>   multiboot_uint64_t len;
>> #define MULTIBOOT_MEMORY_AVAILABLE 1
>> #define MULTIBOOT_MEMORY_RESERVED 2
>> #define MULTIBOOT_MEMORY_ACPI_RECLAIMABLE       3
>> #define MULTIBOOT_MEMORY_NVS                    4
>> #define MULTIBOOT_MEMORY_BADRAM                 5
>>   multiboot_uint32_t type;
>>   multiboot_uint32_t zero;
>> } GRUB_PACKED;
>> typedef struct multiboot_mmap_entry multiboot_memory_map_t;
>>
>
> OK, I pushed fix (although documentation also says OS should ignore this
> field :) )
>
>>
>> Although in grub/include/multiboot.h it does not exist:
>>
>> struct multiboot_mmap_entry
>> {
>>   multiboot_uint32_t size;
>>   multiboot_uint64_t addr;
>>   multiboot_uint64_t len;
>> #define MULTIBOOT_MEMORY_AVAILABLE 1
>> #define MULTIBOOT_MEMORY_RESERVED 2
>> #define MULTIBOOT_MEMORY_ACPI_RECLAIMABLE       3
>> #define MULTIBOOT_MEMORY_NVS                    4
>> #define MULTIBOOT_MEMORY_BADRAM                 5
>>   multiboot_uint32_t type;
>> } GRUB_PACKED;
>> typedef struct multiboot_mmap_entry multiboot_memory_map_t;
>>
>>
>> On Sat, Feb 13, 2016 at 11:12 PM, Andrei Borzenkov <arvidjaar@gmail.com>=
 wrote:
>>> 14.02.2016 00:20, Wink Saville =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> I'm processing multiboot_tag_mmap and the multiboot_mmap_entry.zero
>>>> isn't zero. As best as I can tell grub isn't initializing it. Here is
>>>> the code from grub-core/loader/i386/multiboot_mbi.c:
>>>>
>>>> /* Helper for grub_fill_multiboot_mmap.  */
>>>> static int
>>>> grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
>>>>        grub_memory_type_t type, void *data)
>>>> {
>>>>   struct multiboot_mmap_entry **mmap_entry =3D data;
>>>>
>>>>   (*mmap_entry)->addr =3D addr;
>>>>   (*mmap_entry)->len =3D size;
>>>>   (*mmap_entry)->type =3D type;
>>>>   (*mmap_entry)->size =3D sizeof (struct multiboot_mmap_entry) - sizeo=
f
>>>> ((*mmap_entry)->size);
>>>>   (*mmap_entry)++;
>>>>
>>>>   return 0;
>>>> }
>>>>
>>>> And similar code in grub-core/loader/multiboot_mbi2.c:
>>>>
>>>> /* Helper for grub_fill_multiboot_mmap.  */
>>>> static int
>>>> grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
>>>>        grub_memory_type_t type, void *data)
>>>> {
>>>>   struct multiboot_mmap_entry **mmap_entry =3D data;
>>>>
>>>>   (*mmap_entry)->addr =3D addr;
>>>>   (*mmap_entry)->len =3D size;
>>>>   (*mmap_entry)->type =3D type;
>>>>   (*mmap_entry)++;
>>>>
>>>>   return 0;
>>>> }
>>>>
>>>> And I'd expect to see:
>>>>
>>>> (*mmap_entry)->zero =3D 0;
>>>>
>>>> Is there a reason its not being zeroed?
>>>>
>>>
>>> Because it does not exist?
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>

