Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrkxQ-0001pU-08
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 06:29:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56305)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrkxN-0001pO-IJ
	for grub-devel@gnu.org; Mon, 11 May 2015 06:29:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrkxM-0005yO-EM
	for grub-devel@gnu.org; Mon, 11 May 2015 06:29:05 -0400
Received: from mail-qg0-x231.google.com ([2607:f8b0:400d:c04::231]:36514)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrkxM-0005yJ-AU
	for grub-devel@gnu.org; Mon, 11 May 2015 06:29:04 -0400
Received: by qgeb100 with SMTP id b100so65148754qge.3
	for <grub-devel@gnu.org>; Mon, 11 May 2015 03:29:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Uz0EZKqv1knl9HCW6bjzhWfRdQvpLBTA5J7YOKLA7jk=;
	b=I/uPOkL0EzwfY+Bs/yJxfuJRnht76A6Ao1juDfF5pcL0Ez369NCbi3TJFkCg/YCn7I
	3/F2+3uYPMlYeCU4cxEhkhOI9jaICsom0XpG6fXSy0Vzdb8z46Qo9+s/mKDZa/7GglR2
	VxILJklA/8gqATm3Ie88PmI39JsGzNlQL0uzGZYRgfuy3ewpJFNQW6tFOgesbK9wsxl9
	2LiU7KZdUzHYfjE8ein+kxz/ZLL8aYAgFdLuIwckGwLKFVBpriWOg4r79EX3PqNGqUnU
	QvodD5UhQLlnianW6H1laX95W7q+2yz8rjN5ULTvWHznFLCRH7gVKoNhfYCb+6UeQ5pU
	uGxQ==
MIME-Version: 1.0
X-Received: by 10.140.36.137 with SMTP id p9mr12312040qgp.16.1431340143897;
	Mon, 11 May 2015 03:29:03 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Mon, 11 May 2015 03:29:03 -0700 (PDT)
In-Reply-To: <20150511094320.GB17438@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
Date: Mon, 11 May 2015 13:29:03 +0300
Message-ID: <CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::231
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
X-List-Received-Date: Mon, 11 May 2015 10:29:06 -0000

On Mon, May 11, 2015 at 12:43 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
>> As said previously, allowing setting arbitrary variables from command line will
>> not be an accepted behavior. Also the code should be generic enough to allow
>> handling of other platforms if need be but surely without including any
>> unnecessary code for platforms that don't need it.

Each platform has own ways to pass arguments, so I'm not sure it makes
sense to really share this code. To this extent patch is OK as it is
specific to xen.

>                                                                                   Until there is an agreement
>> on how to handle the arguments, the only patch I would accept is to remove the
>> parser in ieee1275 code
>
> The function as is looks generic enough to be used by xen and ieee1275.
> Not sure why they went for ';' as separator, I'm sure the firmware does
> not require that.
> I dont have an EFI capable box around, someone familiar with that could
> make use of that function. I'm sure EFI has something like
> /chosen/bootargs.
>

EFI application gets analog of (argc, argv) directly. EFI arguments
are arbitrary binary blobs, but this is up to application to define
what is acceptable.

> Futhermore what freedom would you like to hand out to those who
> implement the scripts? In my testing some variables such as root= and
> prefix= are overriden anyway.
>

You do not know what variables will be used by modules/configuration files.

