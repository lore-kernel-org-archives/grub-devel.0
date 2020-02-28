Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j7kLI-0004HV-Mj
	for mharc-grub-devel@gnu.org; Fri, 28 Feb 2020 13:26:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57782)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mattst88@gmail.com>) id 1j7kLG-0004HM-Rx
 for grub-devel@gnu.org; Fri, 28 Feb 2020 13:26:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mattst88@gmail.com>) id 1j7kLF-0003uE-R5
 for grub-devel@gnu.org; Fri, 28 Feb 2020 13:26:30 -0500
Received: from mail-io1-xd2e.google.com ([2607:f8b0:4864:20::d2e]:46064)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <mattst88@gmail.com>) id 1j7kLF-0003tn-L6
 for grub-devel@gnu.org; Fri, 28 Feb 2020 13:26:29 -0500
Received: by mail-io1-xd2e.google.com with SMTP id w9so4408917iob.12
 for <grub-devel@gnu.org>; Fri, 28 Feb 2020 10:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=tapSeWMUJH2iGIS8qn+E8ovjBvG5dx2J6C6NUQnrN38=;
 b=VBiZHRnHJN7ZlsF1b33Aki9Zv5UNuZIJXXQQtXMXHLHLM2gooAuF+Cx0rffF1j0B7P
 77sdAvCa6xp3pBfclqycvIj+RpwRQnJc9F5P3Ww57L8iebDAc0G1KK3tgj/EP5SAR907
 BVuQPF2fDIpAY+DDTMfM1ElpbIeqb/9NSWI2LsL8lqtvD85BoTSWCATDRtGA7gP1wmFP
 zwpN3H7S9XYXBoU/4z82DbNbZZZlESJnBjdOoy0HXkW4SO28suru2Icyth+ik4tl0JTb
 mB8lFaj0lVnFuypzUnMG+ZTDK3Hkfuqf0wV2clvPiCITfFwRuXabJKWYel/OdIxstQHm
 r8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=tapSeWMUJH2iGIS8qn+E8ovjBvG5dx2J6C6NUQnrN38=;
 b=HxGBuFL39a04EwajgDDAqF93EoDoG4EqebG2OyOwRkeTHa32hD0mLVZw118VCsLdCC
 ZDnXe+6ZtLxt/Eo/1fCWBKsWQUYyZ6tNFmKfdUZhivY3KEzhQ/sk6x8MNAjQMtvc9Pj2
 Dd48HjNuHpiHgwUSGwtcGgZ2zyx+v6NSk0t2Psru2yg7hhJbnLT6S1qzhwWeaHHEbRpx
 HbyuXLg1JS/p0N8v5j6D+IKQr7VBO+u2EaVMYqaDWoYG1UlOqNoYXjHzzGUu/0OGPXg2
 leeoG2TPKa5eE3lLalChZ05A6rWt2d3Tqs3Zeijc4lIOysZHTe48u6vQBsylQVEo/ZL/
 DGpA==
X-Gm-Message-State: APjAAAUXTa5XwURsejLWQSyTF7gB8pHVzewdEcJrBMk3UukF+zK5PZ2P
 gSrte0IkDiYwLwIBhOTCi0o4ZiNLu6HfQWygHTY=
X-Google-Smtp-Source: APXvYqysJZM0qy4Optr5EEXIMXd0MWBAXIga51LF9bTzClyDT7exLCieg+ZzhGyC3z4ATz0LPetHMJzUUqsXJgCoTdU=
X-Received: by 2002:a02:144a:: with SMTP id 71mr3138154jag.68.1582914388745;
 Fri, 28 Feb 2020 10:26:28 -0800 (PST)
MIME-Version: 1.0
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <19224b16-fc8d-814e-8190-df19d655f9c2@physik.fu-berlin.de>
 <c180d316-36ec-b3c2-00fe-d3680aad1dab@physik.fu-berlin.de>
 <20200228124619.bez2m3e5gggumv5s@tomti.i.net-space.pl>
In-Reply-To: <20200228124619.bez2m3e5gggumv5s@tomti.i.net-space.pl>
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 28 Feb 2020 10:26:17 -0800
Message-ID: <CAEdQ38Gx3SsToAUkceReZYiC357Zd7x0VC=cGBaqrfCoeRRJ-g@mail.gmail.com>
Subject: Re: GRUB 2.06 release
To: Daniel Kiper <dkiper@net-space.pl>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Mike Gilbert <floppym@gentoo.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d2e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Feb 2020 18:26:31 -0000

On Fri, Feb 28, 2020 at 4:46 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Feb 25, 2020 at 02:15:16PM +0100, John Paul Adrian Glaubitz wrote:
> > Hi!
> >
> > On 2/20/20 9:46 AM, John Paul Adrian Glaubitz wrote:
> > > On 2/19/20 4:01 PM, Daniel Kiper wrote:
> > >> As I told during my FOSDEM 2020 presentation we are preparing for
> > >> GRUB 2.06 release. Tentative schedule is below:
> > >>   - code freeze: 15th of March, 23:59:59 UTC; everything posted after
> > >>     that date will not be considered as a release material,
> > >>   - release: taking into account last experience I think that it will
> > >>     happen no later than June; hopefully earlier; exact date depends
> > >>     on number of bugs found, etc.
> > >>
> > >> So, please plan accordingly...
> > >
> > > Let me know when you want me to start the build tests on all architectures.
> >
> > FWIW, it would be great if both these fixes could be included in the 2.06 release:
> >
> >       * build: Disable PIE in TARGET_CCASFLAGS if needed
> >         * build: Move TARGET_* assignments earlier
>
> All are in right now...
>
> Matt, Mike, I added SOB on behalf of you. I hope this is not a problem for you.

Thank you, Daniel. That's perfectly okay with me.

