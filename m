Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KO2fr-0002FQ-G5
	for mharc-grub-devel@gnu.org; Tue, 29 Jul 2008 23:48:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KO2fp-0002DE-2t
	for grub-devel@gnu.org; Tue, 29 Jul 2008 23:48:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KO2fm-0002AS-T1
	for grub-devel@gnu.org; Tue, 29 Jul 2008 23:48:24 -0400
Received: from [199.232.76.173] (port=42803 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KO2fm-0002A1-LN
	for grub-devel@gnu.org; Tue, 29 Jul 2008 23:48:22 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:15863)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KO2fm-0000d1-KQ
	for grub-devel@gnu.org; Tue, 29 Jul 2008 23:48:22 -0400
Received: by ti-out-0910.google.com with SMTP id u5so48226tia.10
	for <grub-devel@gnu.org>; Tue, 29 Jul 2008 20:48:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Yzra3xgbXAIGVeJG0qbiw7ptjHrue6MP3sytVkDWE2o=;
	b=SluX8WuCxmqjYSrbukM9GCHocIMFYRyRHW8KsmkfKayNvUtFShJFngbboh9hWOIy20
	MKmtvIFvNQ0EcB3sV2JiDpl1PDw0Bkc5Ufe9b+z4gcE9vkF8i1QSNcAqE7UZlWlIQjlo
	nFc6tC4gar0iqg+ARHoYLUYhqkdapcjb8cSM4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=B0VfAD47YOqbEIe2RzgZwy8ANNRsAGaf29BPD071ZY/gvAJwwsTLPtrY7Mh3LLfWKh
	vMzE/hN51hQgqfznRfvQOCdtj3qFDiJICeLxpiUi/I8iYhhhhNp9GHjul165gFoedoSO
	yLIU+lwmY2Gf4zDnRYjLmPJsuPXR+xR3sqdww=
Received: by 10.110.47.17 with SMTP id u17mr8130070tiu.46.1217389699995;
	Tue, 29 Jul 2008 20:48:19 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 29 Jul 2008 20:48:19 -0700 (PDT)
Message-ID: <ca0f59980807292048h4144a455p8781d96f92ea6e6b@mail.gmail.com>
Date: Wed, 30 Jul 2008 11:48:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807272208h1bdbf756y6e68c84b0b6fa0f6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807271052o18cfc7f4x57b12a4bd32a087e@mail.gmail.com>
	<20080727212509.GA24358@thorin>
	<ca0f59980807272208h1bdbf756y6e68c84b0b6fa0f6@mail.gmail.com>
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
X-List-Received-Date: Wed, 30 Jul 2008 03:48:25 -0000

On Mon, Jul 28, 2008 at 1:08 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> I have added a buffer length parameter to grub_buffile_open:
>
> grub_file_t grub_buffile_open (const char *name, int size);
>
> size < 0: Load the whole file.
> size = 0: Use default buffer size (8192 bytes)
> size > 0: Custom buffer size = size
>
> The upper limit is 1m, if size > 1m, we set it to 1m.
>
> 2008-07-28  Bean  <bean123ch@gmail.com>
>
>        * conf/common.rmk (pkglib_MODULES): Add bufio.mod.
>        (bufio_mod_SOURCES): New macro.
>        (bufio_mod_CFLAGS): Likewise.
>        (bufio_mod_LDFLAGS): Likewise.
>
>        * include/grub/bufio.h: New file.
>
>        * io/bufio.c: Likewise.
>
>        * video/png.c (grub_video_reader_png): Use grub_buffile_open to open
>        file.
>
>        * video/jpeg.c (grub_video_reader_jpeg): Likewise.
>
>        * video/tga.c (grub_video_reader_tga): Likewise.
>
>        * font/manager.c (add_font): Likewise.

Hi,

If no one objects, I'd commit this patch soon.

-- 
Bean


