Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVaqr-00088h-99
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 08:05:09 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47445)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dimitri.ledkov@surgut.co.uk>) id 1hVaqo-00088a-RK
	for grub-devel@gnu.org; Tue, 28 May 2019 08:05:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dimitri.ledkov@surgut.co.uk>) id 1hVaqn-0003xT-B9
	for grub-devel@gnu.org; Tue, 28 May 2019 08:05:06 -0400
Received: from mail-lj1-f194.google.com ([209.85.208.194]:42082)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <dimitri.ledkov@surgut.co.uk>)
	id 1hVaqn-0003wU-4M
	for grub-devel@gnu.org; Tue, 28 May 2019 08:05:05 -0400
Received: by mail-lj1-f194.google.com with SMTP id 188so17415136ljf.9
	for <grub-devel@gnu.org>; Tue, 28 May 2019 05:05:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=X3LvqFHfOYLX0UqGBW1uAGfxPoYptVG2aPxFFIbfyG8=;
	b=W483B2d0Qm+qYsXbxh5MlS4CnscHT0hZJAnDMeUXWKhUTyP8fpwYTPFEqfJwJMyg+I
	Hdcc4ziER2nTzTqvKCTRuOjmB2DOaqMVwMpM/0AadPllZdRiJQ8Evtfu5z4F2wjbZvSL
	0OPpRv8I5YkEStIiZT7OubNPmXyNqzTWZeIAwoeZ+3xRnNwxZ3hNgG0wRnIpE+uLCk0n
	ixGPrBPXCVmVuI1UA3EG1jevV+oKE09GxrDaAu4mdd2sEJ1RJHIiutQY0/ZhjBBdz9Dz
	pMtXBWEf2vgcafytc1hKerqSnk1a8P8OymUDnPUEDQVHCh2sX3rtO9YL96hZinQMF7ez
	aRMg==
X-Gm-Message-State: APjAAAUBK4elCFbl0TZLE//HWYnTfkmdRhUkdBl3YWBMW1On5KdJpunW
	S6utlpgm+NHQT9cCWCnaIarDLHOUqIuPGlEMjZ0y3c8g/bJcqA==
X-Google-Smtp-Source: APXvYqyur994S+NGyPA5fbk0HlEUW68kaMAViOs7QilGaMCOhDpauwKmvDTkXUOti2Z+Y/ysSuul3Ad9KMSbfc10P8c=
X-Received: by 2002:a2e:4701:: with SMTP id u1mr58474193lja.38.1559045102900; 
	Tue, 28 May 2019 05:05:02 -0700 (PDT)
MIME-Version: 1.0
References: <20190523213113.1457-1-xnox@ubuntu.com>
	<20190528092708.p5bvug222mppi56w@tomti.i.net-space.pl>
	<20190528110102.jmllsinsvcj46wk5@bivouac.eciton.net>
In-Reply-To: <20190528110102.jmllsinsvcj46wk5@bivouac.eciton.net>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Tue, 28 May 2019 13:04:51 +0100
Message-ID: <CANBHLUgzbPN22tY2gaixaCvMnsqZyMvL92MEh9JYpp+fJo+ODg@mail.gmail.com>
Subject: Re: [PATCH] 10_linux: Add devicetree command, if a dtb is present.
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>, agraf@csgraf.de
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.208.194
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
X-List-Received-Date: Tue, 28 May 2019 12:05:08 -0000

On Tue, 28 May 2019 at 12:01, Leif Lindholm <leif.lindholm@linaro.org> wrote:
>
> On Tue, May 28, 2019 at 11:27:08AM +0200, Daniel Kiper wrote:
> > On Thu, May 23, 2019 at 10:31:13PM +0100, Dimitri John Ledkov wrote:
> > > Specifically support dtb paths as created by flash-kernel package on
> > > Debian/Ubuntu systems, and a generic one. Possibly this needs to be
> > > extended to support other devicetree blob paths as installed on other
> > > distributions (similar to how multiple initrd paths are
> > > supported).
> > >
> > > This is particularly useful during new platforms bring up, which may
> > > not yet be fully supported by Linux kernel. Currently I have tested
> > > this patch, on top of Debian grub2 packaging/distro-patches to
> > > successfully boot Asus Novago TP3700QL. Similarly other laptops would
> > > find this useful, like Lenovo Mixx 630, Lenovo Yoga C630, and HP Envy
> > > X2.
> > >
> > > Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> >
> > LGTM but I would like to hear Leif and/or Alex (CC-ed) opinion here.
>
> This is not my preferred solution to this problem (Dimitri, I'll ping
> you offline regarding this).
>
> Also it is fundamentally incompatible with UEFI Secure Boot (see
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=927888).
>
> We should probably look into disabling the devicetree command by
> default for the UEFI port. I'll revisit that point post release.
>

Yes, in an ideal world all devices would boot correctly with
SecureBoot enforced, using plain ACPI and no dtbs would be needed and
no devicetree command would be needed in grub at all. And when bugs in
ACPI are discovered vendors would issue firmware updates promptly that
would get applied by users in a timely manner using fwupd mechanism /
uefi capsules / windows updater.

In practice, I have had to patch dtbs on Intel NUCs, arm64 servers and
laptops. I suspect we will experience broken ACPI on other devices and
architectures in the future too (RISC-V comes to mind). This is an
unsecureboot crutch, that works in concert with other crutches already
available in the distros (i.e. at package upgrade time copying things
to /boot & generating matching sets of kernel/initrd/dtb). And makes
crutches look like a useful matching set, and works today. And yes,
this is not the preferred way of doing things. But I hope it will be
useful, however temporary, to whomever is working on new devices
brings-ups / iterating kernels&dtbs. In those cases automatic
integration of devicetree command in grub.cfg generator would be a
nice touch.

The alternative proposal would probably still end up reading the dtbs
from these very same paths, if we expect to ship dtbs in distro's and
make them upgradable using package managers. Unless they are
statically embeded / signed in the alternative utility to poke them
into UEFI environment.

Originally I submitted this as a distro patch to Debian, with
maintainer requesting it to be forwarded upstream - as this is a
universally general feature, rather than something distro specific:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=929427


Regards,

Dimitri.


> Regards,
>
> Leif
>
> > And this is not a release material.
> >
> > Daniel
> >
> > > ---
> > >  util/grub.d/10_linux.in | 15 +++++++++++++++
> > >  1 file changed, 15 insertions(+)
> > >
> > > diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> > > index 4532266be..bb6c8912f 100644
> > > --- a/util/grub.d/10_linux.in
> > > +++ b/util/grub.d/10_linux.in
> > > @@ -153,6 +153,13 @@ EOF
> > >      sed "s/^/$submenu_indentation/" << EOF
> > >     echo    '$(echo "$message" | grub_quote)'
> > >     initrd  $(echo $initrd_path)
> > > +EOF
> > > +  fi
> > > +  if test -n "${dtb}" ; then
> > > +    message="$(gettext_printf "Loading device tree blob...")"
> > > +    sed "s/^/$submenu_indentation/" << EOF
> > > +   echo    '$(echo "$message" | grub_quote)'
> > > +   devicetree  ${rel_dirname}/${dtb}
> > >  EOF
> > >    fi
> > >    sed "s/^/$submenu_indentation/" << EOF
> > > @@ -236,6 +243,14 @@ while [ "x$list" != "x" ] ; do
> > >      gettext_printf "Found initrd image: %s\n" "$(echo $initrd_display)" >&2
> > >    fi
> > >
> > > +  dtb=
> > > +  for i in "dtb-${version}" "dtb-${alt_version}" "dtb"; do
> > > +    if test -e "${dirname}/${i}" ; then
> > > +      dtb="$i"
> > > +      break
> > > +    fi
> > > +  done
> > > +
> > >    config=
> > >    for i in "${dirname}/config-${version}" "${dirname}/config-${alt_version}" "/etc/kernels/kernel-config-${version}" ; do
> > >      if test -e "${i}" ; then
> > > --
> > > 2.20.1



-- 
Regards,

Dimitri.

