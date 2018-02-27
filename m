Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eqeUu-0000lr-N3
	for mharc-grub-devel@gnu.org; Tue, 27 Feb 2018 07:36:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52571)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eqeUt-0000li-1a
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:36:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1eqeUs-0008Qy-6X
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:36:43 -0500
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:39057)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1eqeUr-0008Qa-Ti
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:36:42 -0500
Received: by mail-wr0-x243.google.com with SMTP id w77so24659949wrc.6
	for <grub-devel@gnu.org>; Tue, 27 Feb 2018 04:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=viy1d8kOP37OG6zMxt0q0Y9nXlU17Yc3wcRpDrrjgR4=;
	b=c17hfd3xKAKPdX5d/M+bjoclR1SS/MkprFLazxi8mFYQ2GlG46Oa4eSNooBh0f4WNS
	O9m6UemIiBapOKZAxjyGTMEVOp7xfEbLbAgBeHJu+/E8uWqq9KovWR7SuDjB4BnyCvVT
	jYaPF3toRkGKhMm75PX+zfnfLAzHXOQig/f7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=viy1d8kOP37OG6zMxt0q0Y9nXlU17Yc3wcRpDrrjgR4=;
	b=Stlzcx8As8mj7wK3r9krV1vOdoEUDShbm2imht2yC04A9RFO9TfQk4hQJQrRY2c5ra
	rKO563FL3cyFiI/oid/Do53hTkI9EZ03pLybD+lpQNo0wdaeQB+TqETF/KPiQzctKoXe
	0wai2WlSywQxS6ID38D1iHAb6JSk5VsziEfOkmzVxQ2KKJsPd1rxbaOWzTM9KFBdfC4b
	ueM5wOdkIMAvNIzKL77gYuJP5DubRO+/d+MWHWVWdV72aHpWmTUK06h6i8kl4nJ6cels
	+P1sRLIk9BaweYKi/U8Hbz3e/2XhHytfdGwTwzwIlF/34QOCIn72oy3xNKHIcM2QXVe+
	m59g==
X-Gm-Message-State: APf1xPBzDsAh9ef2EofjPedqrj0yfg/U0eVjqjyaka4q1Ys2Gel2sk3l
	rj3gC6lKcmxd3aoM+Or1WwIfUA==
X-Google-Smtp-Source: AH8x227nZCPvf7vURgsZCMeEOlOcLOLyO44FSfGzO0RJe8NG9VgHA9fdvLFdb0gAl0gQ5V8SR2MhPg==
X-Received: by 10.223.163.136 with SMTP id l8mr13363919wrb.270.1519735000581; 
	Tue, 27 Feb 2018 04:36:40 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id d5sm4246797wma.18.2018.02.27.04.36.39
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 27 Feb 2018 04:36:39 -0800 (PST)
Date: Tue, 27 Feb 2018 12:36:37 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org,
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [PATCH 09/10] commands/file: use definitions from arm/linux.h
Message-ID: <20180227123637.25letziowziloypy@bivouac.eciton.net>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-10-leif.lindholm@linaro.org>
	<20180215103032.GP19041@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180215103032.GP19041@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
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
X-List-Received-Date: Tue, 27 Feb 2018 12:36:44 -0000

On Thu, Feb 15, 2018 at 11:30:32AM +0100, Daniel Kiper wrote:
> On Thu, Feb 01, 2018 at 06:18:57PM +0000, Leif Lindholm wrote:
> > Clean up code for matching IS_ARM slightly by making use of struct
> > linux_arm_kernel_header and GRUB_LINUX_ARM_MAGIC_SIGNATURE.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/commands/file.c | 14 ++++++--------
> >  1 file changed, 6 insertions(+), 8 deletions(-)
> >
> > diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
> > index 63c84499b..fad191202 100644
> > --- a/grub-core/commands/file.c
> > +++ b/grub-core/commands/file.c
> > @@ -27,6 +27,7 @@
> >  #include <grub/elf.h>
> >  #include <grub/xen_file.h>
> >  #include <grub/efi/pe32.h>
> > +#include <grub/arm/linux.h>
> >  #include <grub/i386/linux.h>
> >  #include <grub/xnu.h>
> >  #include <grub/machoload.h>
> > @@ -383,21 +384,18 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
> >        }
> >      case IS_ARM_LINUX:
> >        {
> > -	grub_uint32_t sig, sig_pi;
> > -	if (grub_file_read (file, &sig_pi, 4) != 4)
> > +	struct linux_arm_kernel_header lh;
> > +	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
> >  	  break;
> >  	/* Raspberry pi.  */
> > -	if (sig_pi == grub_cpu_to_le32_compile_time (0xea000006))
> > +	if (lh.code0 == grub_cpu_to_le32_compile_time (0xea000006))
> 
> Could you define 0xea000006 as a constant? If you add the comment
> what does it mean that will be perfect.

I'll be completely honest here and say "I don't have a clue".

Well, that's not true, I'm broken enough to see that that is a short
forward branch in the A32 ("ARM") instruction set. What I don't
understand is what significance that has for Raspberry Pi.
I just kept the logic for compatibility.

Vladimir?

/
    Leif

