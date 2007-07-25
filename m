Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDmNK-0007sL-66
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 15:18:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDmNI-0007pp-Vs
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:18:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDmNG-0007kn-R0
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:18:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDmNG-0007kC-KQ
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:18:18 -0400
Received: from an-out-0708.google.com ([209.85.132.247])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IDmNG-0003sc-BE
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:18:18 -0400
Received: by an-out-0708.google.com with SMTP id c25so50095ana
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 12:18:17 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WZQpyrzUzH2+pqdmWU5LqfdgARDW4uo7RvZywJZKkFTMVzCJL/90+V4dfLicuOdi9iMsgBcv4L6MMqWTeRVigOudUnyPEbtPF8RPj0oiU3PKCG6Li3h5MkGq0K6eEmv13rbX97gg7aEK3bE8YFdYvHrEVfWtYLHUIeZoUyyQMMc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=bEzG0GBJs3zqZaJmkTp6DrrLutpJFNOkvZ+mQs/JMdS2mCVm6eoxrHiHALSD89YCQzg/h8JlriCq0c6xxOH0I3qxpslCGJELStxBEuU3SdJJvNcQdpaUSKXifn+E8X40O35LCNMK16RW1bRe/1tyWKmujaPV8naamZvRut4HyWE=
Received: by 10.100.10.20 with SMTP id 20mr565024anj.1185391096469;
	Wed, 25 Jul 2007 12:18:16 -0700 (PDT)
Received: by 10.100.47.3 with HTTP; Wed, 25 Jul 2007 12:18:16 -0700 (PDT)
Message-ID: <9f50a7a00707251218hf9bdf40r4c86f4800e34c8c0@mail.gmail.com>
Date: Wed, 25 Jul 2007 14:18:16 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070725100323.GA28527@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
	<9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
	<87d4ykfu8c.fsf@xs4all.nl>
	<9f50a7a00707241104h5c518500yb6337a4e4ff53f5@mail.gmail.com>
	<877iooajxy.fsf@xs4all.nl> <20070725100323.GA28527@coresystems.de>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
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
X-List-Received-Date: Wed, 25 Jul 2007 19:18:21 -0000

Yes multiboot 1 for i386-pc is very much still supported and
functional (one thing I made sure wouldn't break with all this new
stuff). I went through and changed a lot of the function declarations
to match up with GCS...many where not. Hopefully this will really
kickstart things in the Multiboot 2 arena and start to get things
moving in this area. There will be patches to probably change variable
names and some fixes to come in the future. For now the base
functional code is now there :-)


On 7/25/07, Stefan Reinauer <stepan@coresystems.de> wrote:
> * Marco Gerards <mgerards@xs4all.nl> [070725 11:53]:
> > "Jerone Young" <jerone@gmail.com> writes:
> >
> > > I'm going to submit a new patch shortly. I'll also check it in. So it
> > > will not suffer from code rot :-) Need to make sure some stuff works
> > > on ppc then it'll be in. Probably tonight or tomorrow.
> >
> > Great to have multiboot2!  Having multiboot2 on the PPC was actually
> > the main reason I started working on GRUB 2 in the first place.
> >
> > You didn't leave me much time to go over it ;-).  Do you want me to
> > review it so you can fix up the GCS issues in CVS or did you take care
> > of these issues already? :-)
>
> Will grub2 still be able to boot multiboot(1) binaries on x86?
>
> Stefan
>
> --
> coresystems GmbH =95 Brahmsstr. 16 =95 D-79104 Freiburg i. Br.
>       Tel.: +49 761 7668825 =95 Fax: +49 761 7664613
> Email: info@coresystems.de  =95 http://www.coresystems.de/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


