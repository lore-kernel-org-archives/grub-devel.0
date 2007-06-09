Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hx3vc-0008RF-NR
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 12:36:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hx3va-0008OA-74
	for grub-devel@gnu.org; Sat, 09 Jun 2007 12:36:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hx3vW-0008Lj-GT
	for grub-devel@gnu.org; Sat, 09 Jun 2007 12:36:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hx3vW-0008Lg-AS
	for grub-devel@gnu.org; Sat, 09 Jun 2007 12:36:34 -0400
Received: from py-out-1112.google.com ([64.233.166.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Hx3ux-0001j7-WF
	for grub-devel@gnu.org; Sat, 09 Jun 2007 12:36:33 -0400
Received: by py-out-1112.google.com with SMTP id f31so1886015pyh
	for <grub-devel@gnu.org>; Sat, 09 Jun 2007 09:35:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=b9yRC51IfhfdyzJqUyQFh1gxlhG9zlVAcnUCrmLfFY9mAMgELXiRKT9K1P9XOnOxVSxjoA3H5FNC1/pgQXAc5Xh8r/a7xPhwhKZ5ACPEq2e9zsPuHCMyJV2sz+tiQqMY1XSJpp7FHSS5DCAKfaghZy8eM6PVFKWd8qSwBA2NCuw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Thq9uFZ0CqyZtwV7TZMepbiJ62XwPd6W5P+a7u1SxkcS+ouxa4sv+Viq0GnxGqbSJ378p8Z2CbUzszT+zsa1x+ivD2JMJy0tI92VS9kb/84nDEgdMT5wmy/6KSyKnvq4k9K9h3Zl/RCS09CwuRMvv+KiepwUs4cKa6WKoZvPhrc=
Received: by 10.78.200.20 with SMTP id x20mr1608185huf.1181406958506;
	Sat, 09 Jun 2007 09:35:58 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 9 Jun 2007 09:35:58 -0700 (PDT)
Message-ID: <8c0c43de0706090935m1aac49a8td2295210b6bc3ca5@mail.gmail.com>
Date: Sat, 9 Jun 2007 12:35:58 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87hcph2lh1.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
	<8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
	<87hcph2lh1.fsf@xs4all.nl>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 16:36:39 -0000

On 09/06/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Alex Roman" <alex.roman@gmail.com> writes:
>
> > On 09/06/07, Bean <bean123@126.com> wrote:
> >> I try the following command:
> >>
> >> set AA=1
> >> set BB=$AA
> >
> > Taking a quick look at command.c where the "set" command is defined,
> > it doesn't look like that feature is implemented. Even in grub_env_set
> > in env.c it isn't implemented.
> >
> > I'm willing to implement this feature... Where do you, devs, think
> > this would be better suited? In the set command, or in the
> > grub_env_set function?
>
> The problem is different.  The command line parser should insert this,
> but currently can't deal with the case where text and variables are
> concatenated, IIRC.

Ahh... I see now how it's handled. My bad.

... I wish I knew flex/yacc :(

>
> >> then type set, it shows:
> >>
> >> AA=1
> >> BB=
> >>
> >> should the value of BB be 1 ?
> >>
> >> BTW, i notice that echo.c exists, but no echo.mod is generated.
> >
> > Because echo is such a "core" command it is built right into the kernel AFAIK...
>
> No, it's even a normal mode command.

So, is it built as part of a module which needs to be loaded, or does
it get built into GRUB2 like insmod/rmmod/etc?


-- 
Alex Roman <alex.roman@gmail.com>


