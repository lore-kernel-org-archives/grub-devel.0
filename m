Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xduth-0001on-VY
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 01:43:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59678)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1Xdutf-0001of-Jx
	for grub-devel@gnu.org; Tue, 14 Oct 2014 01:43:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1Xdute-00032J-7n
	for grub-devel@gnu.org; Tue, 14 Oct 2014 01:43:47 -0400
Received: from mail-qg0-x230.google.com ([2607:f8b0:400d:c04::230]:35136)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1Xdute-00032B-3d
	for grub-devel@gnu.org; Tue, 14 Oct 2014 01:43:46 -0400
Received: by mail-qg0-f48.google.com with SMTP id i50so7942306qgf.35
	for <grub-devel@gnu.org>; Mon, 13 Oct 2014 22:43:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=8UdimEKkiyeMLuXwgy8dj9zIzZskjX7lN6NbdLfdPxI=;
	b=XOW7TMKV1PPKChybInaLK3IQvvZUke1vsdhd0o8iPGyiBeNuercoQGJ+C9AqTAVqkf
	IuBldrlkd5AkHTEXnt3FArBfRz2UYpCi6oWKxfjA0ark75rINJfqWyWUqDoNj0jwIHL7
	godFFbCtBSVChFQ1JtVw5kguniPQTlaHrD9g4ASmR/GNufB0K36HWSOPMSFybIpTPe1V
	MqjKCqhyjjln9YCoCHpA3CvvWbbh4rb0yv9vdwZkD0QEyxUk3vgZrem5z1SZVR4S5vVS
	5zfk4P7BOdNztuX5rFi8XrAYRQWYkwMj6v/wRdHIuikYL5TcJQ164oGiaeAHuFM8T+CV
	Wkjg==
MIME-Version: 1.0
X-Received: by 10.224.67.136 with SMTP id r8mr5781609qai.24.1413265423309;
	Mon, 13 Oct 2014 22:43:43 -0700 (PDT)
Received: by 10.140.89.146 with HTTP; Mon, 13 Oct 2014 22:43:43 -0700 (PDT)
In-Reply-To: <CAA91j0VcpHPy5XuBZUkz0dcTT+YTPiCtk12NSiBLeTwzo++shQ@mail.gmail.com>
References: <543C8E49.9000303@gluglug.org.uk>
	<CAA91j0VcpHPy5XuBZUkz0dcTT+YTPiCtk12NSiBLeTwzo++shQ@mail.gmail.com>
Date: Mon, 13 Oct 2014 22:43:43 -0700
Message-ID: <CAJ+oik08VFYU5wJS7VMkMNovL9rTzB+8hxtq3i1=b+oChEjJPA@mail.gmail.com>
Subject: Re: build issue with 631a820: missing initialiser
	[-Werror=missing-field-initializers]
From: Bryan Hundven <bryanhundven@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::230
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
X-List-Received-Date: Tue, 14 Oct 2014 05:43:48 -0000

On Mon, Oct 13, 2014 at 10:33 PM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Tue, Oct 14, 2014 at 6:45 AM, The Gluglug <info@gluglug.org.uk> wrote:
>> -----BEGIN PGP SIGNED MESSAGE-----
>> Hash: SHA1
>>
>> Here is how I try to build GRUB (to be used as a coreboot payload):
>>
>> git clone git://git.savannah.gnu.org/grub.git
>> cd grub
>> ./autogen.sh
>> ./configure --with-platform=coreboot
>> make
>>
>> Usually this works, but recently I get this error:
>>
>> loader/i386/pc/linux.c: In function 'grub_cmd_initrd':
>> loader/i386/pc/linux.c:391:10: error: missing initialiser
>> [-Werror=missing-field-initializers]
>> loader/i386/pc/linux.c:391:10: error: (near initialisation for
>> 'initrd_ctx.components') [-Werror=missing-field-initializers]
>
> Hmm ... it builds fine here, with gcc 4.8. What compiler and version?

Also builds fine for me:
gcc (Debian 4.9.1-16) 4.9.1

-Bryan

>> cc1: all warnings being treated as errors
>> make[3]: *** [loader/i386/pc/linux16_module-linux.o] Error 1
>> make[3]: Leaving directory `/home/user/libreboot/grub/grub-core'
>> make[2]: *** [all] Error 2
>> make[2]: Leaving directory `/home/user/libreboot/grub/grub-core'
>> make[1]: *** [all-recursive] Error 1
>> make[1]: Leaving directory `/home/user/libreboot/grub'
>> make: *** [all] Error 2
>>
>> I tracked it down to commit 631a82003851ca68bfaf87e12be5c94e14cd2a91.
>> Short of reverting the commit, what is the best way to go about
>> solving this issue?
>>
>>
>> -----BEGIN PGP SIGNATURE-----
>> Version: GnuPG v1.4.11 (GNU/Linux)
>>
>> iQEcBAEBAgAGBQJUPI5IAAoJEP9Ft0z50c+Ug64IAMeQEmnQcj82JEBllTh1rAs7
>> 2YT39SxdzUmQK2LG5Lq6yv7Soh3hgVhObHhokGrs8lEgzV4jVELkPnzIrLFG/Mqk
>> akOXQSUlM8ra7ZNwTW5ThlDETqQjkj98T2yL2sDXClBCm/u9FFzN6eybcM0jUIfd
>> pa8rW53B4snG5DOmcmjvo5VQX1Gr7WPYUGPiSuqfqlqePhsiUkea6jzMmkTwhukW
>> oqeyFmNrZ3VIzobhy/4wKmD104/IzLeyaaMBlWOLl4qc9/HSLJhR5i62BaqC2GAS
>> jEjDfO0uvrE7C24St902lBezCPxyB11lhZEU18uy/KA1BY08C2Ie0qmHPmvaGls=
>> =mk/h
>> -----END PGP SIGNATURE-----
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

