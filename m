Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQDy4-0005GI-Ui
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 06:48:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60336)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQDy1-0005Ew-V9
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:47:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQDxx-0003ZO-Hz
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:47:57 -0500
Received: from mail-wi0-x229.google.com ([2a00:1450:400c:c05::229]:41536)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQDxx-0003ZK-BT
	for grub-devel@gnu.org; Tue, 24 Feb 2015 06:47:53 -0500
Received: by mail-wi0-f169.google.com with SMTP id em10so26530549wid.0
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 03:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=7yv0vYUZsPyt07RGpthAerL29Yk5ytpiXZyYlqZh9O8=;
	b=Ewd1gxLvipQvX/HaENWbKEi00LuZkW2gEeTSoEWI8Ee6j1wJQ0vzgRZIcUlvpDIJEF
	eLkiOy7b04WjQJ3/m4g3NCpAPtqVnXnqVTrKIXGuPZ6gTKxzLlfe/1qlikBKmMSYcG9e
	uV9Qooe3+W9eFjsRXr5OXYvD39Q8hYORU7DjiXexOOrIpsxKuA0mUTlDENZpY3SMqV1u
	G4n1avvKy9+3N6bt9fbtJ/QOhfemyGaGjygq8L8qVtdG1TbPXP5eI2iTyXooqxlPvVuC
	HEdVr+HB35lnXuY/jkG6OL2UuoISAhIhf30/0HqocXo1sCoB/5a2Cit64AoxKMpK6bPp
	kiFQ==
MIME-Version: 1.0
X-Received: by 10.180.75.132 with SMTP id c4mr28947916wiw.78.1424778472690;
	Tue, 24 Feb 2015 03:47:52 -0800 (PST)
Received: by 10.194.157.232 with HTTP; Tue, 24 Feb 2015 03:47:52 -0800 (PST)
In-Reply-To: <CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
Date: Tue, 24 Feb 2015 12:47:52 +0100
Message-ID: <CAN9vWDLGndjv1xcQ=LVwJXaCP6vqDZiZAqVYFK80hNbc7Hgjag@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::229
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
X-List-Received-Date: Tue, 24 Feb 2015 11:47:59 -0000

thx I'll try that but wouldn't it make more sense to implement a hw
version of this function?(do I need a different compiler?)

Almost all modules use this call and I guess it could really improve
the performance.

On Tue, Feb 24, 2015 at 12:27 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> Le Tue Feb 24 2015 at 11:01:03 AM, Michael Zimmermann
> <sigmaepsilon92@gmail.com> a =C3=A9crit :
>>
>> the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
>> or hw implementation.
>
> software. Try attached patch
>>
>> Full code:
>> ASM: http://pastebin.com/FnPRZt1H
>> pseudo-C: http://pastebin.com/dH3YBk46
>>
>> On Tue, Feb 24, 2015 at 10:51 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> > Did you try to look at ASM of the function in question? Do you compile
>> > to
>> > thumb? Multiplication sometimes generates function calls in thumb. Try
>> > marking the scaling function as arm explicitly
>> >
>> > Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a
>> > =C3=A9crit
>> > :
>> >>
>> >> Any ideas what could slow down the image scaling algorithm?
>> >> The only reasons I could think of would either be slow memory or some
>> >> compiler problems. Since my Ram is mapped cachable I don't think the
>> >> RAM is too slow.
>> >>
>> >> I even forces using the Nearest neighbor algorithm already. It speeds
>> >> things up a lot but it's not as fast as you'd expect.
>> >>
>> >> Some technical info:
>> >> ARMv7
>> >> Linaro GCC 4.9
>> >> MMU setup is done by the previous bootloader(I disabled GRUB's (uboot=
)
>> >> MMU setup - it prooved to be faster)
>> >>
>> >> _______________________________________________
>> >> Grub-devel mailing list
>> >> Grub-devel@gnu.org
>> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>> >
>> > _______________________________________________
>> > Grub-devel mailing list
>> > Grub-devel@gnu.org
>> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

