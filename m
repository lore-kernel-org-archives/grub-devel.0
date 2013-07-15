Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UyZKD-0004q2-9O
	for mharc-grub-devel@gnu.org; Sun, 14 Jul 2013 23:19:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyZKB-0004pv-1u
	for grub-devel@gnu.org; Sun, 14 Jul 2013 23:19:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyZKA-0004A1-7d
	for grub-devel@gnu.org; Sun, 14 Jul 2013 23:19:42 -0400
Received: from mail-vb0-x231.google.com ([2607:f8b0:400c:c02::231]:52233)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1UyZKA-00049v-2y
	for grub-devel@gnu.org; Sun, 14 Jul 2013 23:19:42 -0400
Received: by mail-vb0-f49.google.com with SMTP id 12so2755104vbf.8
	for <grub-devel@gnu.org>; Sun, 14 Jul 2013 20:19:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=F/1Wxqmrf0wFvO/aZCQQzSkkSQsayDbrhKdT0O+slOY=;
	b=dm4ckjbWEG1zbQU7VZQn+sYC7X7tAeVg4JtaakiDFWglZ8dqj2BNExsN13/ClQJsYP
	XDzoD7DeqKLAMrbj/GgjbIW0RU8nLtOWok4uZC4tvf2Bg3GNP5C8kpAs6uRtpv+sYYWl
	6x1Y2QtVQvXykx/Dd/DLXSRCj6RPyNsq2/U1Lr4XVQizc60c1S5x8FevxhBelT7LpmZz
	qB8GR1EVBBePh9Zqfxj0FiQnIxOKDbz+HfhtZQ/wWOl0U0LItbgbKFmeaixkuE4RYrG5
	QRzu5EEXlfWbX73pxJDB7bmSd5gdV02rklb7CH4+m0ANxY/EZXTTQ2XJrLkRTE4DJss4
	cLUQ==
MIME-Version: 1.0
X-Received: by 10.58.41.105 with SMTP id e9mr28127410vel.14.1373858381353;
	Sun, 14 Jul 2013 20:19:41 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Sun, 14 Jul 2013 20:19:41 -0700 (PDT)
In-Reply-To: <CALUrRGeqT560KmT6-Y_o62-v34Z8M4KM1yD2NgLcZinYP2Qz2g@mail.gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E02E16.5020404@volny.cz>
	<51E10C46.2070605@gmail.com> <51E197FC.7060905@volny.cz>
	<51E1B066.4010800@gmail.com> <51E1C52B.10204@volny.cz>
	<CALUrRGeqT560KmT6-Y_o62-v34Z8M4KM1yD2NgLcZinYP2Qz2g@mail.gmail.com>
Date: Sun, 14 Jul 2013 21:19:41 -0600
Message-ID: <CALUrRGdZJ8dVCN5mK4QFk0jB13YiUOEaHL6yC0-HFi6mE1-7kg@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::231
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
X-List-Received-Date: Mon, 15 Jul 2013 03:19:44 -0000

On 7/14/13, Javier Vasquez <j.e.vasquez.v@gmail.com> wrote:
> ...
>
> Does this mean that if do the following:
>
> bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub
>
> ...

By using trunk, and instaling grub from there, and generating the menu
wihtout and/or with:

GRUB_PRELOAD_MODULES="part_gpt part_msdos usb usb_keyboard"

And using the grub.elf provided by grub-install, that didn't change a
thing, :-)  I still can't use the usb keyboard, :-(

Seems I was mistaken, and I should have gotten, whether grub, or the
elf, from some other place.

Can you please clarify what is it I can try?

Thanks,


-- 
Javier.

