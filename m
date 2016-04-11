Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1apY9A-0001d4-7U
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2016 05:28:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1apY97-0001Vi-Fv
	for grub-devel@gnu.org; Mon, 11 Apr 2016 05:28:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1apY96-0000d5-4g
	for grub-devel@gnu.org; Mon, 11 Apr 2016 05:28:37 -0400
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:34961)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1apY95-0000d1-VN
	for grub-devel@gnu.org; Mon, 11 Apr 2016 05:28:36 -0400
Received: by mail-io0-x231.google.com with SMTP id g185so201248106ioa.2
	for <grub-devel@gnu.org>; Mon, 11 Apr 2016 02:28:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-transfer-encoding;
	bh=Tg0mr3HcV0myZR2m0uDtG5SuCDt7NSXzgGva8PeW1AQ=;
	b=a22NKyvJ9f1QPNGvb8iZyfqveLNUQyHJ9F9jeoIiS06P3XSaYMWamckHESkTDNVZQh
	kqGf/meK5awCdd9QgApk0kSdxQTkjjgKFzlDxqzVt19mKFXunrDwhc5r3wweTQVgAlKX
	XzelGV3yn3v4rqUJ/f+Hc7/0hKzKGqFURn+bJO9CLIwzYVROA40uNn/Yvi8F4/mzx7jW
	3db7zIfvuLlw8MaPGMXCx0Hfz30kSw3BFxbfszpYriPXQWoOSqOO6aeGGuV+ekw30afA
	O/7GTt4ap3ej+BvFpzMgdExKnwDnbZ8yJLQEJcBiRc81TTTCugLRWAQ0i1r2csiY3akq
	s7pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-transfer-encoding;
	bh=Tg0mr3HcV0myZR2m0uDtG5SuCDt7NSXzgGva8PeW1AQ=;
	b=OA3ZtazUvoa2QvQac8kcJxKg0iqiTP8hTxyruKAR/tAoocl2TxEA/ZzUuM5h3OZGw8
	Tf8SaFuo0jV2FoAM6NIY44YbavLLgVdI6TXddzs618wXLcPDDV5Z+EMBm75q+KEL8pgo
	DzpKHXB+TEibOenz2UlKFFtN3fq28UHIDNu1z+oF0C2m5HZbxup+05C+5KwHTSZ5wfZ4
	vhtiCoiapz9up1XyG+YYBmsiP39t3URLl5V+tWnhKpa14kRZtiU/nz1ZI4cJbrPWvHXX
	GW09lKd7NgPC+w5gXfZHy0paoWnSbktc99pMnaABlKGAv85qMTA9JoF66G9xEEsFRGmG
	mG/g==
X-Gm-Message-State: AD7BkJLYJjLrZHm/1Kx5p4vbAY+zSInViNvE4J4oKFau+eXUDdOSIEhEfHsmxQRUD1qRtmq1Knvs6DLnCOn+Fw==
MIME-Version: 1.0
X-Received: by 10.107.157.70 with SMTP id g67mr20264067ioe.38.1460366915484;
	Mon, 11 Apr 2016 02:28:35 -0700 (PDT)
Received: by 10.107.16.218 with HTTP; Mon, 11 Apr 2016 02:28:35 -0700 (PDT)
In-Reply-To: <20160411040002.GA4508@linux-9gqx.suse>
References: <20160408064322.GA15761@linux-9gqx.suse>
	<57087EAE.6070903@gmail.com>
	<20160411040002.GA4508@linux-9gqx.suse>
Date: Mon, 11 Apr 2016 12:28:35 +0300
Message-ID: <CAA91j0V+_pgWcq3YnaTp7JUrFXh2pEwQTYLdS-iH_TWTot5ZfQ@mail.gmail.com>
Subject: Re: [PATCH] grub-file: fix segmentation fault
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::231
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
X-List-Received-Date: Mon, 11 Apr 2016 09:28:38 -0000

On Mon, Apr 11, 2016 at 7:00 AM, Michael Chang <mchang@suse.com> wrote:
> On Sat, Apr 09, 2016 at 07:01:50AM +0300, Andrei Borzenkov wrote:
>> 08.04.2016 09:43, Michael Chang =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> > In grub_file_open the file handle returned by file filters has no file=
->name
>> > set which leads to segmentation fault later referenced by grub_elf_fil=
e. We
>> > move the file->name value assignment after file filters to make sure i=
t will be
>> > set and returned.
>> >
>>
>> This now makes filename unavailable to progress module (which gets the
>> last grub_file in a chain) and it still does not cover corner case of
>> failing grub_strdup in grub_file_open.
>
> I don't get why the filename would, in the other way round to this patch =
trying
> to fix, become unavailable to progress module? As far as I see the file
> progress read hook in grub_file_read would use the file handle returned
> from grub_file_open and do not hold another chaining of opened files ..
>

porogress module for disk IO relies on file hooks; what we have is

  if (!file->read_hook)
    {
      file->read_hook =3D grub_file_progress_hook;
      file->read_hook_data =3D file;
      file->progress_offset =3D file->offset;
    }

Each filter is implemented as pseudo-fs with own ->read function. This
function calls lower fs or filter as needed. So we basically have

grub_file_read (filter1)
  filter1->read
    grub_file_read (filter2)
      filter2->read
        grub_file_read (real_file)
          real_file->read
            disk_read

Each grub_file_read will re-set file hooks to progress on its
argument, but only the very last disk_read will actually interpret
them. And it will get as data pointer to real_file and will fetch file
name from there.

Note that network code explicitly calls progress and does not rely on
above framework at all.

Oh ... and it looks like if user explicitly set file hooks on top
level filter, these hooks are not propagated at all. Which may or may
not be intentional.

This is a mess, and needs cleanup.

> About covering the grub_strdup failure, the patch didn't do because it's =
not
> the cause for the segfault so leaving it as it is, if you think it necess=
ary we
> can handle the error by returning null handle of course.

I do not know if this is intentional. Vladimir? Personally I'd say
that if we could not allocate several bytes for file name, we unlikely
can continue to do anything useful.

>>
>> Fixing the former requires some redesign. But as long as we allow
>> filename to remain empty in grub_file_open every user must explicitly
>> check for it being NULL.
>
> For what reason the filename returned by grub_file_open would be empty an=
d how
> to know it reasonable from the user ? Adding the check is fine, but still=
 a bug
> to me a filename is provided during grub_file_open but get ditched in ret=
urned
> handle without a reason.
>
> Thanks,
> Michael
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

