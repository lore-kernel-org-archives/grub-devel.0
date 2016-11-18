Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7esQ-0005fL-BW
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 03:50:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7esN-0005dn-Mk
	for grub-devel@gnu.org; Fri, 18 Nov 2016 03:50:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7esM-00023i-IF
	for grub-devel@gnu.org; Fri, 18 Nov 2016 03:50:27 -0500
Received: from mail-qt0-x243.google.com ([2607:f8b0:400d:c0d::243]:33132)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c7esM-00023G-EG
	for grub-devel@gnu.org; Fri, 18 Nov 2016 03:50:26 -0500
Received: by mail-qt0-x243.google.com with SMTP id n6so16716699qtd.0
	for <grub-devel@gnu.org>; Fri, 18 Nov 2016 00:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=aJc037M02ELeesvH42/quT9g0ScLZJ/hrxgT+U/i1y4=;
	b=h+kU16zlUAgCRgHyVP/80uWAulszx5qKVsx9X2GEIwS9zm3+urn4NVw7pCrTCfCHwT
	1qikQP1BnoqrzYE2I/QvjW1uMFeFeKo5Tsvv2mh4cIl1ovKrhGAOEkCZDG1wxqFADAh0
	qFqmzqx+Yk5P7UcXAvbf9pyWYkbOqhlUMPwP7cDDEcspwpSNm+b7cLJauNLlYX7NN7oP
	LadyORaqbTAToPtMDpLHS4NMbvSDWf6tYRDPOCcvGLS0aX89ijZHA1r5YVutEp/Lau0F
	Psq0u1T7Qg2kdsngthz2tRKaOzEl+FNScUWzGwi1PjA4W5cNeyVLT+1EpTKfbnr1W8UX
	mZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=aJc037M02ELeesvH42/quT9g0ScLZJ/hrxgT+U/i1y4=;
	b=FUv0beNUhUnBSq+HhggMRTdT5eCMs/xz0G7ETfJ8x0YGj+oWim0yRQT8GXwLDXVwa2
	iOL2YzPvNbODThDJ+3FGgKQqz524n/0BjYr+2RhGk3PlxEGsN0A4CSidqCcHFUc+H8Fe
	Syzuc9e+DogeumtylSI8cCpVvrebuzeEkbrtbBI5gd+o8wTWql3yEldeCjAkcs3C5p2S
	tiSuxK6H8AsrELgqKPEe4n7ezkpUDtJwQjjsEa5ddWcL2T6dbnN0nSsu/QSBoUF81T/o
	N6go0c1tgG0phDhFZ3rBSrtuPgnQW7eVcVj3HKMTo8yHyEd8FbsixeGW4airjIOgwnEG
	ROtA==
X-Gm-Message-State: AKaTC02fHlAWbs77AfciXX79HO/0eeFmgs9lL8UVcXZLVOVz2m27cmPcoFDSwzbONrvKXFYw22myTs+ywZvJIg==
X-Received: by 10.237.53.119 with SMTP id b52mr6217489qte.74.1479459025793;
	Fri, 18 Nov 2016 00:50:25 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Fri, 18 Nov 2016 00:50:25 -0800 (PST)
In-Reply-To: <20161117190849.GC7245@router-fw-old.local.net-space.pl>
References: <20160412062412.GA16964@linux-9gqx.suse>
	<20161117190849.GC7245@router-fw-old.local.net-space.pl>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 18 Nov 2016 11:50:25 +0300
Message-ID: <CAA91j0UqwL-m+zTAsTzSkwwYXhcAYQBPrxD0mmwTs3XW7ow4dw@mail.gmail.com>
Subject: Re: [PATCH v2] grub-file: fix segmentation fault
To: Daniel Kiper <dkiper@net-space.pl>
Cc: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Nov 2016 08:50:28 -0000

On Thu, Nov 17, 2016 at 10:08 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Tue, Apr 12, 2016 at 02:24:12PM +0800, Michael Chang wrote:
>> In grub_file_open the file handle returned by file filters has no file->name
>> set which leads to segmentation fault later referenced by grub_elf_file. This
>> patch tries to fix the problem.
>>
>>  gdb --args ./grub-file --is-x86_64-xen-domu /boot/vmlinux-4.1.12-1-default.gz
>>
>>  (gdb) bt
>>  #0  0x000000000047597e in grub_strlen (s=0x0) at ../grub-core/kern/misc.c:558
>>  #1  0x00000000004757e2 in grub_strdup (s=0x0) at ../grub-core/kern/misc.c:463
>>  #2  0x0000000000406418 in grub_elf_file (file=0x6dfb50, filename=0x0) at ../grub-core/kern/elf.c:89
>>  #3  0x00000000004043b3 in grub_xen_file (file=0x6dfb50) at ../grub-core/loader/i386/xen_file.c:29
>>  #4  0x0000000000403930 in grub_cmd_file (ctxt=0x7fffffffe120, argc=1, args=0x6dfa00) at ../grub-core/commands/file.c:425
>>  #5  0x000000000047e178 in grub_extcmd_dispatcher (cmd=0x6df730, argc=2, args=0x6ddfb0, script=0x0) at ../grub-core/commands/extcmd.c:54
>>  #6  0x000000000047e1d7 in grub_extcmd_dispatch (cmd=0x6df730, argc=2, args=0x6ddfb0) at ../grub-core/commands/extcmd.c:67
>>  #7  0x0000000000402945 in main (argc=3, argv=0x7fffffffe2e8) at ../util/grub-file.c:102
>>  (gdb) frame 3
>>  #3  0x00000000004043b3 in grub_xen_file (file=0x6dfb50) at ../grub-core/loader/i386/xen_file.c:29
>>  29        elf = grub_elf_file (file, file->name);
>>
>> v2: Keep the file->name in file io handle for filters as it would be fetched by
>> progress and used modules, according to the review by Andrei Borzenkov.
>
> Vladimir, Andrei, could you take care of it?
>

Hmm ... I must admit I am confused how we can get NULL here. Filters
are called after primary file->name is set and each filter copies
previous struct file, which means returned file will inherit pointer
to the same file name.

Now after quick glance there are filters (like bufio) that do not set
file->name to NULL on close which may lead to double free. Not sure if
it can be responsible for this. This needs fixing irrespective (as
long as we use current implementation).

Anyway, exactly because filters themselves do not free file->name this
patch means memory leak.

Michael, could you provide reproducer for it?

