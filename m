Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YQCIQ-0004EL-4J
	for mharc-grub-devel@gnu.org; Tue, 24 Feb 2015 05:00:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35893)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQCIJ-00040r-Dd
	for grub-devel@gnu.org; Tue, 24 Feb 2015 05:00:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQCIF-0006lj-B4
	for grub-devel@gnu.org; Tue, 24 Feb 2015 05:00:47 -0500
Received: from mail-we0-x22b.google.com ([2a00:1450:400c:c03::22b]:34631)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YQCIE-0006kc-MD
	for grub-devel@gnu.org; Tue, 24 Feb 2015 05:00:43 -0500
Received: by wesq59 with SMTP id q59so24154175wes.1
	for <grub-devel@gnu.org>; Tue, 24 Feb 2015 02:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=3XYjc8r7VVUNVdXNlq7SZaKw6drCFnrJj7opVhCE5qU=;
	b=lkffOJUxQBKk3DJ2gdkPi5TKf5TnURFmnvkz5GgU8sbR01GEKYL9kzjCDaGJbTaL2j
	f4jISANnKC5Sinxa9S3qFpGyHjy+ycY+8BgywWAGXdOWj/m0yOnI1VY3LChJZDL8aRA0
	Am/gWCW275AoPz6LjZK+LbaXsGaVi1w/vBl41Mk289UkNqnJKhz/fFmgzl+Bxvf5csSR
	7gGJGLnPt4uOjwZqJzoVO6K0u4lF47rmXpgwYu2FQDsCyBAZ5ffhdFD59mg0fD/N1V58
	NSZXTfq5KDW8AT7MKZAXpuBhW+X7z7Z+lv1cvCebgQ/c4p9YEd21yUQ+fsjNZTxFmaDB
	vYEw==
MIME-Version: 1.0
X-Received: by 10.181.29.168 with SMTP id jx8mr26342533wid.8.1424772041598;
	Tue, 24 Feb 2015 02:00:41 -0800 (PST)
Received: by 10.194.157.232 with HTTP; Tue, 24 Feb 2015 02:00:41 -0800 (PST)
In-Reply-To: <CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
References: <CAN9vWDK5aEEuBiBV+pCHikA5gmibc10zH4z0W+iJaKNfTpqO3Q@mail.gmail.com>
	<CAEaD8JNmJNqsAa6S65+e4azZMrOdb62yCHqP=YzSSxGLCeYunw@mail.gmail.com>
Date: Tue, 24 Feb 2015 11:00:41 +0100
Message-ID: <CAN9vWDK-RCPaBZONVbkChOsqL0G7AuTdeux4ZWx+Dg9RsYh=UQ@mail.gmail.com>
Subject: Re: Image scaling performance
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::22b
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
X-List-Received-Date: Tue, 24 Feb 2015 10:00:51 -0000

the function seems to use __aeabi_uidiv. I'm not sure if this is a sw
or hw implementation.
Full code:
ASM: http://pastebin.com/FnPRZt1H
pseudo-C: http://pastebin.com/dH3YBk46

On Tue, Feb 24, 2015 at 10:51 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Did you try to look at ASM of the function in question? Do you compile to
> thumb? Multiplication sometimes generates function calls in thumb. Try
> marking the scaling function as arm explicitly
>
> Le 2015-02-24 10:39, "Michael Zimmermann" <sigmaepsilon92@gmail.com> a =
=C3=A9crit
> :
>>
>> Any ideas what could slow down the image scaling algorithm?
>> The only reasons I could think of would either be slow memory or some
>> compiler problems. Since my Ram is mapped cachable I don't think the
>> RAM is too slow.
>>
>> I even forces using the Nearest neighbor algorithm already. It speeds
>> things up a lot but it's not as fast as you'd expect.
>>
>> Some technical info:
>> ARMv7
>> Linaro GCC 4.9
>> MMU setup is done by the previous bootloader(I disabled GRUB's (uboot)
>> MMU setup - it prooved to be faster)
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

