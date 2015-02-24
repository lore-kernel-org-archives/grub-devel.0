Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQJnA-0003bY-OZ
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 13:01:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQJn8-0003a0-EL
	for grub-devel@gnu.org; Tue, 24 Feb 2015 13:01:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQJn7-0005U7-5N
	for grub-devel@gnu.org; Tue, 24 Feb 2015 13:01:06 -0500
Received: from mail-wg0-x22b.google.com ([2a00:1450:400c:c00::22b]:40745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQJn6-0005Tw-Vz
	for grub-devel@gnu.org; Tue, 24 Feb 2015 13:01:05 -0500
Received: by wghl18 with SMTP id l18so6976896wgh.7
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 10:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=+XaF8HvbDS2uW2agz71/M0PlaYg3ietbHR0+nlU4QaY=;
	b=nv12VIzCeyzsJBghXNxe8wKnPHzpFwvWT+rqN7OfqU8TegeHWEaqu2l8AGEGarze7H
	chqPDJLDFwTa/WAh2lZQlI2xq7JsjxL6zdZM46L8FzIM2647D5oTW49dFZykPCYz2eb8
	rC/JrGNp/LXl+2jwVKK5fDblbIG43EDchC101N2isnaDQBvdKN3yPxyiggIz7MTYmgBv
	yGVz4VkBmXFu/LhgH9yf+7CehbVvZaBOYtOnjmgA0eliDa8IBKe9rkiS27KiRl7DPvqg
	VRFRKkiP3/ZVR0pf0UH7xX0hMisbrX4Cos8L3dJSRZVRro+CB6XBivuzoS1d0/eXZQRa
	sCfw==
MIME-Version: 1.0
X-Received: by 10.180.75.132 with SMTP id c4mr31744295wiw.78.1424800863536;
	Tue, 24 Feb 2015 10:01:03 -0800 (PST)
Received: by 10.194.45.37 with HTTP; Tue, 24 Feb 2015 10:01:03 -0800 (PST)
In-Reply-To: <CAEaD8JMOX+G23vTCKzMRjZXtGsfkosJvb8tyN9UOC_uv9qvF1g@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
	<CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
	<CAEaD8JOb4eVQRa+o6Fq0qVTqRsvKb5dFJ=Oa4wb1o-Nbss7hNw@mail.gmail.com>
	<CAN9vWDLGndjv1xcQ=LVwJXaCP6vqDZiZAqVYFK80hNbc7Hgjag@mail.gmail.com>
	<CAEaD8JMOX+G23vTCKzMRjZXtGsfkosJvb8tyN9UOC_uv9qvF1g@mail.gmail.com>
Date: Tue, 24 Feb 2015 19:01:03 +0100
Message-ID: <CAN9vWDKUFSYwakyBN=Oj2nV3Zt_FGYgy0CMNBCJGx1sZw3bSJQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22b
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
X-List-Received-Date: Tue, 24 Feb 2015 18:01:07 -0000

what do u mean with "which is enabled on boot time."?
what do linux kernel and userspace applications use?

On Tue, Feb 24, 2015 at 1:39 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> Le Tue Feb 24 2015 at 12:48:10 PM, Michael Zimmermann
> <sigmaepsilon92@gmail.com> a =C3=A9crit :
>>
>> thx I'll try that but wouldn't it make more sense to implement a hw
>> version of this function?(do I need a different compiler?)
>>
> AFAIK there isn't a consistent division instruction across all ARMs and
> which is enabled on boot time.
> You can implement hw version of division but it will crash on some machin=
es.
> Division is a slow operation on any platform and should be avoided as far=
 as
> possible.
>>
>> Almost all modules use this call and I guess it could really improve
>> the performance.
>>
>> On Tue, Feb 24, 2015 at 12:27 PM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>> >
>> >
>> > Le Tue Feb 24 2015 at 11:01:03 AM, Michael Zimmermann
>> > <sigmaepsilon92@gmail.com> a =C3=A9crit :
>> >>
>> >> the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
>> >> or hw implementation.
>> >
>> > software. Try attached patch
>> >>
>> >> Full code:
>> >> ASM: http://pastebin.com/FnPRZt1H
>> >> pseudo-C: http://pastebin.com/dH3YBk46
>> >>
>> >> On Tue, Feb 24, 2015 at 10:51 AM, Vladimir 'phcoder' Serbinenko
>> >> <phcoder@gmail.com> wrote:
>> >> > Did you try to look at ASM of the function in question? Do you
>> >> > compile
>> >> > to
>> >> > thumb? Multiplication sometimes generates function calls in thumb.
>> >> > Try
>> >> > marking the scaling function as arm explicitly
>> >> >
>> >> > Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com=
>
>> >> > a
>> >> > =C3=A9crit
>> >> > :
>> >> >>
>> >> >> Any ideas what could slow down the image scaling algorithm?
>> >> >> The only reasons I could think of would either be slow memory or
>> >> >> some
>> >> >> compiler problems. Since my Ram is mapped cachable I don't think t=
he
>> >> >> RAM is too slow.
>> >> >>
>> >> >> I even forces using the Nearest neighbor algorithm already. It
>> >> >> speeds
>> >> >> things up a lot but it's not as fast as you'd expect.
>> >> >>
>> >> >> Some technical info:
>> >> >> ARMv7
>> >> >> Linaro GCC 4.9
>> >> >> MMU setup is done by the previous bootloader(I disabled GRUB's
>> >> >> (uboot)
>> >> >> MMU setup - it prooved to be faster)
>> >> >>
>> >> >> _______________________________________________
>> >> >> Grub-devel mailing list
>> >> >> Grub-devel@gnu.org
>> >> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>> >> >
>> >> >
>> >> > _______________________________________________
>> >> > Grub-devel mailing list
>> >> > Grub-devel@gnu.org
>> >> > https://lists.gnu.org/mailman/listinfo/grub-devel
>> >> >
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

