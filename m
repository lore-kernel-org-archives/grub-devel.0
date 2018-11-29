Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSRuB-0001A9-OX
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 14:23:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54919)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gSRu9-00010v-Iu
	for grub-devel@gnu.org; Thu, 29 Nov 2018 14:23:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthewgarrett@google.com>) id 1gSRu8-0002QA-P2
	for grub-devel@gnu.org; Thu, 29 Nov 2018 14:23:17 -0500
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:55926)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <matthewgarrett@google.com>)
	id 1gSRu8-0002Hr-JH
	for grub-devel@gnu.org; Thu, 29 Nov 2018 14:23:16 -0500
Received: by mail-it1-x141.google.com with SMTP id o19so5418214itg.5
	for <grub-devel@gnu.org>; Thu, 29 Nov 2018 11:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=sppsO5y5EU7QIa5r+I8hRzujWjZbABv6DlSg/PQIHFI=;
	b=oh6SIObZEEOjitWDH/lJ/IQksiCoBNuBjZghteiIO2lsGxYNPX2ph5fMJkvRTzE0Zc
	cC+QQRqBGv7e5UdVtLikHd15pzW4MMJfirkLMTmRNIreBQpNrr3wjG7NNgqGvBl6MLc5
	+0pXFC7vjj9DBzn1UH5MORYG0zGPvDbsX3eS2Ych+bq97sqPS3NRAIMQOKp6KCXOyHwD
	nvcPsHdu6+LzYRjD0Rke7rXX64REjAmU2oqI9fPS6PrmxNJpY3xJ0ns3fN98UpkgGHvZ
	kGNGI/yswRkqNJLNNPYdfSYKoS+h+TqHDM/UslAw46yDAIRzmvz3QF5W1OvmdHh5EBZb
	kEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=sppsO5y5EU7QIa5r+I8hRzujWjZbABv6DlSg/PQIHFI=;
	b=ADGvMhqN602CcNCphUf4eYZss8mHcYjLnK9lg9ViRhK3ky8K4YsE63OFbaoYDPOSoK
	oorP4BkoKP7emfxQK5Pubhy/5PcmXfgvphfv7kNFS3wOgF3FOsJ/h8O14j0u/76/KNEi
	R3gw/+sIh+9+XQTzuwgRoez1Zo3/2szx7+XyRD8FiC9TLXl9PAolozMEj3qt9jjwGj+L
	V1F6Y0lVrqVdy0N9Gw6cdOAF52X0fAMMKl1wI55s6nx89uOVctI3o+IuXtzGyvMTzNgo
	WTP0cIjzJ9Wtm5vi3ednpDjacQAErStGGLk07D331nUSvUf38JvYURR2FD+b9dVEbWPB
	o59Q==
X-Gm-Message-State: AA+aEWbkU2gljb6pQVbbwamBCpDMXZBUz1EUiUomYV+JLtCKCZ9chNwD
	F700yy4boyULhAIY+7zkiWA0gxvHnfrID9ygKWwumQ==
X-Google-Smtp-Source: AFSGD/Ujmp2poVuq6VBOxMEdsSgrZ94wVybngFcMcS5mR8AoRWxX2gM//Ndc7+TMxgIaHJCPySwQ12iRKhlGXC07s+E=
X-Received: by 2002:a02:7fca:: with SMTP id r193mr2609526jac.63.1543519394441; 
	Thu, 29 Nov 2018 11:23:14 -0800 (PST)
MIME-Version: 1.0
References: <20181114232454.45350-1-matthewgarrett@google.com>
	<20181114232454.45350-2-matthewgarrett@google.com>
	<eee82a8a-d680-477e-34ba-6c3b44fff6ff@gmail.com>
	<CACdnJut=1Z=_qXWCLt4o9TDM+FM9VVK62Mi-D_33-HBbQXrH=w@mail.gmail.com>
	<20181121164716.uz6oar4wg367nh4m@tomti.i.net-space.pl>
	<CACdnJuvSpBYe9U5xjRJ5-Gw_7hGrAYgqv98jbmco86jbTTeqLQ@mail.gmail.com>
	<20181127160001.pc6m3tp3htajft6o@tomti.i.net-space.pl>
In-Reply-To: <20181127160001.pc6m3tp3htajft6o@tomti.i.net-space.pl>
From: Matthew Garrett <mjg59@google.com>
Date: Thu, 29 Nov 2018 11:23:03 -0800
Message-ID: <CACdnJus32ZTU7kRNh0Fx5Kygds+weMrpRKNA4j+o8pTPTnKk1Q@mail.gmail.com>
Subject: Re: [PATCH V2 2/3] verifiers: Core TPM support
To: dkiper@net-space.pl
Cc: dpsmith.dev@gmail.com, dpsmith@apertussolutions.com, 
	The development of GNU GRUB <grub-devel@gnu.org>,
	Philip Tricca <flihp@twobit.us>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 Nov 2018 19:23:18 -0000

On Tue, Nov 27, 2018 at 8:37 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Nov 26, 2018 at 05:00:03PM +1100, Matthew Garrett wrote:
> > The implementation here should work fine with TPM 1.2, so the only
>
> Hmmm... IIRC UEFI interface only supports TPM 2.0. However, there is
> a chance that I am missing something.

There are separate UEFI interfaces for TPM 1.2 and TPM 2.0, but only
UEFI has a spec for TPM 2.0.

> > reason to avoid the UEFI implementation is if it's buggy - but given
> > current versions of Windows will use the TPM by default if it's
> > available, I'd be surprised if there's any significant bugs in the
> > wild. I'm not sure there's a real case where you'd have a TPM on a
> > UEFI system without having working firmware support, and if you don't
> > have the firmware support I don't know how you'd discover the TPM in
> > the first place (eg, if it's on SPI we'd need a full SPI
> > implementation in grub to talk to it)
>
> OK, let's go ahead then. If at some point it come out that we need direct
> communication with TPM then we can add it later.

Cool. I'll fix up the nits and resend.

