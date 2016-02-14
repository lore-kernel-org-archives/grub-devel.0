Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUunX-0002nX-Vt
	for mharc-grub-devel@gnu.org; Sun, 14 Feb 2016 06:25:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49204)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUunV-0002lw-EN
	for grub-devel@gnu.org; Sun, 14 Feb 2016 06:25:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUunU-0003n3-Bq
	for grub-devel@gnu.org; Sun, 14 Feb 2016 06:25:01 -0500
Received: from mail-io0-x235.google.com ([2607:f8b0:4001:c06::235]:33789)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wink@saville.com>) id 1aUunU-0003mr-6P
	for grub-devel@gnu.org; Sun, 14 Feb 2016 06:25:00 -0500
Received: by mail-io0-x235.google.com with SMTP id z135so63643487iof.0
	for <grub-devel@gnu.org>; Sun, 14 Feb 2016 03:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=saville-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=xpr8tYJhnmoyDlG0PF3jIP1Bh099+5J2bG+iXq3DTm4=;
	b=RvEgEHyc6AJwUM+IHzlzItW3MvJnG++sOnJm3WeLifWCO9Puaoldi1gbohKBYjL+C6
	BuvV82UNhLgMp01OVi6X0QXBuPpv4VIXdVHth3ITSR8dry1gpSeqdLECJm3o6XboUCno
	JYO8d/jZ7BBgpdf48kVVTpI21DxBvjfdRc/x4iuweVyEMUhYNLsX4rcElk3R/02JBwA2
	gk0q0+09D7j/IA5W8nYTaAAzrqdmhTVw17b5ndjYLUaH15x+H/rPf2i+HkStYDtMOgmu
	fOGnAH1nE3KZQ2UHkE6al6yYSal6a+swmBUp9JGlgd9vsgwaxaQ0LIWquOlB3awpMdCb
	TZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=xpr8tYJhnmoyDlG0PF3jIP1Bh099+5J2bG+iXq3DTm4=;
	b=KGaHfJ0tmwQ7ZTyvykJLzgJ9oZVbejeMZBCkr4/6S9nkreUynFVDhfRYtp5Qieglgf
	/P9UaIBOL90K9wKgE7xYvrHOLRnBdZFwHH8yAja7kLwK7UgdTMDW3U1xg/WRkE57qt0c
	dxGjXo1G179aFGHWgbXBiTGNS2djuwT5QbSk+bBe690EhG6gqQA9uPCZJXljYfGfk5eq
	rvL5hylgqznr3VqrHupcpA6GDYejZJ8ZKDc+BC17jAPIE4SoWmRCbQhPmJPMQBRgZfYl
	no2cNCbQL5/6OOJNbBMYfCiCLSH5IXJr46tQ34g/ag+0IvBcHL6luEKHDCtfLQZEPxUn
	a2DA==
X-Gm-Message-State: AG10YOQR+s6yGDcWt/lgfWBxwDUZ/hEuwiQqBK3FFjTNDDI3GvgyNE99nFnXiAwq1jyxCEC2n6n8Ra8fLySeoQ==
X-Received: by 10.107.18.101 with SMTP id a98mr11920195ioj.181.1455449099348; 
	Sun, 14 Feb 2016 03:24:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.73.2 with HTTP; Sun, 14 Feb 2016 03:24:39 -0800 (PST)
In-Reply-To: <56C028E2.5000502@gmail.com>
References: <CAKk8ispV-s2Ts7HCYLOUjucaSfNXMF0uM6n1eA18xkWYnmQ1rw@mail.gmail.com>
	<56C028E2.5000502@gmail.com>
From: Wink Saville <wink@saville.com>
Date: Sun, 14 Feb 2016 03:24:39 -0800
Message-ID: <CAKk8isrojCksNN4Y74npYY3WU4NnKEWWp5YOoj-mWygp_Vp=Og@mail.gmail.com>
Subject: Re: multiboot_mmap_entry.zero isn't zero
To: The development of GNU GRUB <grub-devel@gnu.org>, arvidjaar@gmail.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::235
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
X-List-Received-Date: Sun, 14 Feb 2016 11:25:02 -0000

I'm using multiboot2 and I see a zero field in grub/include/multiboot2.h:

struct multiboot_mmap_entry
{
  multiboot_uint64_t addr;
  multiboot_uint64_t len;
#define MULTIBOOT_MEMORY_AVAILABLE 1
#define MULTIBOOT_MEMORY_RESERVED 2
#define MULTIBOOT_MEMORY_ACPI_RECLAIMABLE       3
#define MULTIBOOT_MEMORY_NVS                    4
#define MULTIBOOT_MEMORY_BADRAM                 5
  multiboot_uint32_t type;
  multiboot_uint32_t zero;
} GRUB_PACKED;
typedef struct multiboot_mmap_entry multiboot_memory_map_t;


Although in grub/include/multiboot.h it does not exist:

struct multiboot_mmap_entry
{
  multiboot_uint32_t size;
  multiboot_uint64_t addr;
  multiboot_uint64_t len;
#define MULTIBOOT_MEMORY_AVAILABLE 1
#define MULTIBOOT_MEMORY_RESERVED 2
#define MULTIBOOT_MEMORY_ACPI_RECLAIMABLE       3
#define MULTIBOOT_MEMORY_NVS                    4
#define MULTIBOOT_MEMORY_BADRAM                 5
  multiboot_uint32_t type;
} GRUB_PACKED;
typedef struct multiboot_mmap_entry multiboot_memory_map_t;


On Sat, Feb 13, 2016 at 11:12 PM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 14.02.2016 00:20, Wink Saville =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> I'm processing multiboot_tag_mmap and the multiboot_mmap_entry.zero
>> isn't zero. As best as I can tell grub isn't initializing it. Here is
>> the code from grub-core/loader/i386/multiboot_mbi.c:
>>
>> /* Helper for grub_fill_multiboot_mmap.  */
>> static int
>> grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
>>        grub_memory_type_t type, void *data)
>> {
>>   struct multiboot_mmap_entry **mmap_entry =3D data;
>>
>>   (*mmap_entry)->addr =3D addr;
>>   (*mmap_entry)->len =3D size;
>>   (*mmap_entry)->type =3D type;
>>   (*mmap_entry)->size =3D sizeof (struct multiboot_mmap_entry) - sizeof
>> ((*mmap_entry)->size);
>>   (*mmap_entry)++;
>>
>>   return 0;
>> }
>>
>> And similar code in grub-core/loader/multiboot_mbi2.c:
>>
>> /* Helper for grub_fill_multiboot_mmap.  */
>> static int
>> grub_fill_multiboot_mmap_iter (grub_uint64_t addr, grub_uint64_t size,
>>        grub_memory_type_t type, void *data)
>> {
>>   struct multiboot_mmap_entry **mmap_entry =3D data;
>>
>>   (*mmap_entry)->addr =3D addr;
>>   (*mmap_entry)->len =3D size;
>>   (*mmap_entry)->type =3D type;
>>   (*mmap_entry)++;
>>
>>   return 0;
>> }
>>
>> And I'd expect to see:
>>
>> (*mmap_entry)->zero =3D 0;
>>
>> Is there a reason its not being zeroed?
>>
>
> Because it does not exist?
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

