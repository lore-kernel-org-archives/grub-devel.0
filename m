Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TSyNA-0002Pp-Ly
	for mharc-grub-devel@gnu.org; Mon, 29 Oct 2012 19:03:56 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSyN8-0002Pj-Go
	for grub-devel@gnu.org; Mon, 29 Oct 2012 19:03:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSyN4-0002jA-7y
	for grub-devel@gnu.org; Mon, 29 Oct 2012 19:03:54 -0400
Received: from mail-ie0-f169.google.com ([209.85.223.169]:45101)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TSyN4-0002hm-3y
	for grub-devel@gnu.org; Mon, 29 Oct 2012 19:03:50 -0400
Received: by mail-ie0-f169.google.com with SMTP id 10so9143969ied.0
	for <grub-devel@gnu.org>; Mon, 29 Oct 2012 16:03:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=303+CIx3IupTfoALK00lJIzBqjgNOGS0CbzBqZ4tWQg=;
	b=AYtCAZBi2IA9jSEGl1as2nlUPGA7KkPnU27fmes9t3jeLpz81FQ6MYT62eMVHgq1p4
	SYMZURQQmBRqEa4JdlmzrSvG3w20EkqjaJ/wQeYglclaa0mlkpKxpfd86WpNBQ1FnoAu
	9wfK7iDJO0kH/kCKvKZA14wRXKgADfbJAyxIaXcf8pFZRSE/vul3JEgEx+PqxRk19RZa
	+GcHOT8BgvDzJULXQTk6r7uzgeq38qW/XoVBzTx+0Hskn+7VcR8/MNTDxs/R5klgddCf
	EoiTXJrRhUlC6mNEgzZcwZuZM4JJoRIhDVgI94o06qXMGhyqV6MHWlHyYSA64swPhavH
	A9sQ==
MIME-Version: 1.0
Received: by 10.50.47.226 with SMTP id g2mr11080795ign.43.1351551829313; Mon,
	29 Oct 2012 16:03:49 -0700 (PDT)
Received: by 10.42.149.10 with HTTP; Mon, 29 Oct 2012 16:03:49 -0700 (PDT)
In-Reply-To: <1351547244.2511.11.camel@king.jenpiliny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
Date: Mon, 29 Oct 2012 17:03:49 -0600
Message-ID: <CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.223.169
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
X-List-Received-Date: Mon, 29 Oct 2012 23:03:55 -0000

On Mon, Oct 29, 2012 at 3:47 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote=
:
> Javier Vasquez wrote:
>> On Sun, Oct 28, 2012 at 11:19 AM, Vladimir '=CF=86-coder/phcoder'
>> Serbinenko <phcoder@gmail.com> wrote:
>> >
>> >> ...
>> >
>> > Is there a hub or is keyboard connected directly?
>> >
>> > --
>> > Regards
>> > Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>> The keyboard is connected directly...
>>
> According to USB keyboard: Maybe it sounds funny, but try this, please:
> Unplug and plug again keyboard when GRUB is loaded.
> Does it help?
>
> BR
> Ales


Thanks, I tried, and it didn't work, :-(

BTW, forgot to menion that I also tried adding usb and usb_keyboard as
GRUB_PRELOAD_MODULES (grub.cfg has the corresponding insmod statements
at the beginning), and that didn't work.  That's the current setup
actually...

Thanks,

--=20
Javier.

