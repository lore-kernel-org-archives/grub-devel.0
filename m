Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0YRc-00087D-50
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 05:57:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0YRZ-00086I-Ek
	for grub-devel@gnu.org; Sun, 03 May 2009 05:57:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0YRY-00085f-33
	for grub-devel@gnu.org; Sun, 03 May 2009 05:57:08 -0400
Received: from [199.232.76.173] (port=57760 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0YRX-00085U-DC
	for grub-devel@gnu.org; Sun, 03 May 2009 05:57:07 -0400
Received: from qw-out-1920.google.com ([74.125.92.150]:35507)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M0YRX-0001yS-3Y
	for grub-devel@gnu.org; Sun, 03 May 2009 05:57:07 -0400
Received: by qw-out-1920.google.com with SMTP id 4so2449866qwk.24
	for <grub-devel@gnu.org>; Sun, 03 May 2009 02:57:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=GpMOH51sSOZFIjEt+RQiUuBYlrYqFd3n4BOR5b2k++4=;
	b=asb3O8JvvR+v16KpJF7XCobm2g0w429UVaKYf2uhG1QFvuQoN4A5U2O/oZh16BNRKU
	Apx6K9VZ7v4vQtGzpRaNw/xF2OrQMgM7xtXo9xtc1GQRQWa7wFD7wKGfp9+zmFElCWED
	Ona5Qo8A7NTi98sFw5+uyZ84t9I4QokeJAyWY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JEf/06VRDDmoT/9Nw9xVpR1kUztRt5ThFcA341C6dh5e4Rfbbj1OtbMaTzZNqsB5YA
	nEm8UQ4JMSep749wmTValRlKqT7lU/pvs8/h/wduDrh8+hh2wx+tHnIoITA3vNCMcfqL
	FOSYtaD2jsFsSxrXVfY2qf6u8vGU1MsyBMurE=
MIME-Version: 1.0
Received: by 10.220.73.203 with SMTP id r11mr7470282vcj.61.1241344626405; Sun, 
	03 May 2009 02:57:06 -0700 (PDT)
In-Reply-To: <1241339051.3750.5.camel@fz.local>
References: <7abf96460905021929l28a15f55g769a99abb0f644e6@mail.gmail.com>
	<1241339051.3750.5.camel@fz.local>
Date: Sun, 3 May 2009 19:57:06 +1000
Message-ID: <7abf96460905030257r1fe6b2a3i9718bd8be8d9cde2@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: REQUEST: Tutorial on how to add a patch to GRUB2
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
X-List-Received-Date: Sun, 03 May 2009 09:57:10 -0000

Well, I didn't know that command.

Thanks, you've just given me an accurate tutorial!

On Sun, May 3, 2009 at 6:24 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 03.05.2009, 12:29 +1000 schrieb Chip Panarchy:
>> Hello
>>
>> Can someone please provide me with a tutorial on how to add a patch to GRUB2?
>>
>> Thanks in advance,
>>
>> Panarchy
>>
>> PS: The patch I want to add is the 64-bit FreeBSD one.
>>
>
> Why do you need a tutorial for this?
> Just checkout the source code and then apply the patch with `cd grub2;patch -p1 < patchfile'.
>
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


