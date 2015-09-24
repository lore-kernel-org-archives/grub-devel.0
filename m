Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zf4n4-0003eW-C5
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2015 07:34:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zf4n2-0003dx-82
	for grub-devel@gnu.org; Thu, 24 Sep 2015 07:34:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zf4n1-0004V3-0H
	for grub-devel@gnu.org; Thu, 24 Sep 2015 07:34:16 -0400
Received: from mail-yk0-x22e.google.com ([2607:f8b0:4002:c07::22e]:35361)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Zf4n0-0004Uy-Ru
	for grub-devel@gnu.org; Thu, 24 Sep 2015 07:34:14 -0400
Received: by ykdz138 with SMTP id z138so74327058ykd.2
	for <grub-devel@gnu.org>; Thu, 24 Sep 2015 04:34:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=aVbphKZCTKBKCkxC00XAkx4P7/ObAKr2dhX21zFDreQ=;
	b=pdYaDN4zZq3SeF+PgkoAT9QSP5xxZ0AMu6MX+8HQzg7/aBWSRxoPoEMFlHeJzwiC7V
	BWExif+xpWrIlKghcIHxSHJGjbAHr7wiLArsQxn1AmeL62Z41Gq3bkd8pQzFZreTmN70
	az6516OXNe6s2Eefki4ZESjre45LcN7xYdcMteKdsfYKqBHqfxbR+Hg0RwsNxWZOb5lm
	I4X0Z61OuimQJSSVhEsm5RdB6oXRrAn/UECwlrwMuQIi9dTutuV2+hW75OEj71UhRe4U
	zABg2canRNsxxdI5lFagncmscmuJsRXIH69ZAP9RKHpMNm4y3hfPWY14KaPHQ8/XuxlL
	f6/g==
MIME-Version: 1.0
X-Received: by 10.31.160.5 with SMTP id j5mr15734830vke.107.1443094454278;
	Thu, 24 Sep 2015 04:34:14 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Thu, 24 Sep 2015 04:34:14 -0700 (PDT)
In-Reply-To: <5603C4FE.10700@autoboot.org>
References: <5603C4FE.10700@autoboot.org>
Date: Thu, 24 Sep 2015 14:34:14 +0300
Message-ID: <CAA91j0VvCXdYFhBLvdi+JrFOcQ3y0Ka40=rwcLMDd6PFQwR20A@mail.gmail.com>
Subject: Re: search command doesn't find anything
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22e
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
X-List-Received-Date: Thu, 24 Sep 2015 11:34:17 -0000

On Thu, Sep 24, 2015 at 12:40 PM, Klemens Nanni <contact@autoboot.org> wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA512
>
> Hello,
>
> using GRUB as of commit 7a210304 as autoboot payload.
>
> I've got an USB device containing a file in it's root directory (ext4
> formatted SD card).
>
>         $ cat (usb0,1)/file_to_find
>
> shows me the file's content as expected. However I wasn't able find
> the device using GRUB's search command:
>
>         $ search --file file_to_find

Do you use full name starting with "/"?

>         $ search --file file_to_find --hint=usb0
>         $ search --hint=usb0
>         $ search --label SD
>         $ ...
>
> In fact, not a single variation of the search command worked: I
> couldn't find a any device no matter if looking for files, labels or
> using hints. According to search's help text, the above mentioned
> commands seem to be correct.
>
> To be clear: Every device or file I was searching for was available
> all the time and could be accessed using 'ls' and 'cat'.
>
> Am I missing something or is 'search' broken?
>
> Regards,
> Klemens Nanni
> - --
> Encrypt your messages using GNUPG if you can - nobody likes snoopers!
> For more detailed information, look at the FSF's Email Self-Defense
> Guideguide under https://emailselfdefense.fsf.org
> Autoboot Key ID: 0xB375A7EE | fingerprint: 6D43 AB28 A92C 9278 E8F8
> 40A9 0A3A 37D8 B375 A7EE
> -----BEGIN PGP SIGNATURE-----
>
> iQIcBAEBCgAGBQJWA8T2AAoJEAo6N9izdafunHIQAKnXXMGPRu10fTQBdzTRqUtG
> 7lLoVA7RSCegNCk0YYPoorWie5Qn/GTOoyV7DSyBfOYX5Hym+Qnqw9u5+hjCTOTn
> EjSuOHTI/2JAJbV170g+2/C2Sw9nic8dGBvzy4VnuORKGHq1uh1rYwlzScdX0ZUK
> uGuNlFEtNii+QtdK4KNqKy5zLMrdNHwRgCZJ92iWn6tHSDWJ/JL8UxbbH1BQui+p
> ZAKaUPWcRU9P0vcLsr2XmeLU4+ESOMPl3VZ22/5gd1WuL5IBbGYlfkfUeM0BSwi0
> co/qz1o7JFCOebVuZqG3Iy4pGLnOzVkreHjUXaFd12AaoJum9nB7670LCCHgV27F
> edyJ8/p1aipkxxJ1z0LBjgeYM3nIdwpvsgI3C/u4sQjWrDY9m9XeF5ASFji2lsv1
> cZdgMt+2AaQRUNew+xClf3J6XsjWA3EE3ahF8ehcwwDOFOUIW+PCXqidzk//8EGu
> KRea/fE7aXtJK+aJGb1ZENVD0Ci9uAuNSlStbQBCpqbEFQqBTArdmDZlfuqot/wn
> WyPHVhK0k/2T5v6SRma5EEzLw5Q3fIurX7NdzMzj2pJZVq3rHlTOTRyLOSoLTWJO
> fDNS26D7XbmSD2QitVGXoVE3qrm2k8UYx6bWKa9rpIWcRevX22pOVQLsT7t16cqp
> +9R2lFkOxlzzHp9nSXz6
> =y0ar
> -----END PGP SIGNATURE-----
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

