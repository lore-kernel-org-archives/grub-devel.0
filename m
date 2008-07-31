Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOdhJ-00057P-NT
	for mharc-grub-devel@gnu.org; Thu, 31 Jul 2008 15:20:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOdhH-00053o-3y
	for grub-devel@gnu.org; Thu, 31 Jul 2008 15:20:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOdhC-0004wg-VW
	for grub-devel@gnu.org; Thu, 31 Jul 2008 15:20:22 -0400
Received: from [199.232.76.173] (port=46132 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOdhC-0004wH-Ju
	for grub-devel@gnu.org; Thu, 31 Jul 2008 15:20:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:45560)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KOdhB-0001j4-Pq
	for grub-devel@gnu.org; Thu, 31 Jul 2008 15:20:18 -0400
Received: by ti-out-0910.google.com with SMTP id u5so173149tia.10
	for <grub-devel@gnu.org>; Thu, 31 Jul 2008 12:20:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=3SD8fX4pw3vdF2Y8qYY0vtSIsc+z/jAQLFS+jmuIFHc=;
	b=kZT/nPLPP7LxgS659Mr7AhYZ0kEXWXndNN4yw83G4NyaT4FEkp7GZy0fvsUyc8quWP
	lPolFuisF+AKrb9vEixfaBkIDv02VZxpd9Br60Msl+nK29uBS4zhqCWcPF6sJ17ATgme
	zhMe7hZgCeWf7tcADVecRyaORFOhqYZ7Sy++Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=O2U9pxu5Kcf7yHdfQYQ86h4Z+uRhcf8kMxdEOJI8QhbZGvDS2i0INT7nhgs0yjE952
	FBDHgi44Cy7TBKKiWo1eO57OUd9UhNhR1BxgiJBD/BkgTEvAcbuDE5Tw4dczR7AEa+Ij
	9ngVVL4/tG9KH4uFI/2CqKLcNrH89j8QmOrY4=
Received: by 10.110.95.15 with SMTP id s15mr8473697tib.45.1217532012720;
	Thu, 31 Jul 2008 12:20:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 31 Jul 2008 12:20:12 -0700 (PDT)
Message-ID: <ca0f59980807311220h2722eb77l56f128421d94b20@mail.gmail.com>
Date: Fri, 1 Aug 2008 03:20:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87vdylj202.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807271052o18cfc7f4x57b12a4bd32a087e@mail.gmail.com>
	<20080727212509.GA24358@thorin>
	<ca0f59980807272208h1bdbf756y6e68c84b0b6fa0f6@mail.gmail.com>
	<87vdylj202.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] buffered file read
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Jul 2008 19:20:23 -0000

On Fri, Aug 1, 2008 at 3:18 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi Bean,
>
> Bean <bean123ch@gmail.com> writes:
>
>> I have added a buffer length parameter to grub_buffile_open:
>>
>> grub_file_t grub_buffile_open (const char *name, int size);
>>
>> size < 0: Load the whole file.
>> size = 0: Use default buffer size (8192 bytes)
>> size > 0: Custom buffer size = size
>>
>> The upper limit is 1m, if size > 1m, we set it to 1m.
>>
>> 2008-07-28  Bean  <bean123ch@gmail.com>
>>
>>       * conf/common.rmk (pkglib_MODULES): Add bufio.mod.
>>       (bufio_mod_SOURCES): New macro.
>>       (bufio_mod_CFLAGS): Likewise.
>>       (bufio_mod_LDFLAGS): Likewise.
>>
>>       * include/grub/bufio.h: New file.
>>
>>       * io/bufio.c: Likewise.
>>
>>       * video/png.c (grub_video_reader_png): Use grub_buffile_open to open
>>       file.
>>
>>       * video/jpeg.c (grub_video_reader_jpeg): Likewise.
>>
>>       * video/tga.c (grub_video_reader_tga): Likewise.
>>
>>       * font/manager.c (add_font): Likewise.
>
> Please mention it when you include <include/grub/bufio.h>.  The same
> for when you remove <include/grub/file.h>.
>
> Otherwise it seems good for inclusion :-)

Hi,

Oh, how the changelog would be like ?

-- 
Bean


