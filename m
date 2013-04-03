Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UNOsk-0001bY-Fg
	for mharc-grub-devel@gnu.org; Wed, 03 Apr 2013 10:41:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNOsZ-0001NS-7t
	for grub-devel@gnu.org; Wed, 03 Apr 2013 10:41:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNOsT-0002Yj-AH
	for grub-devel@gnu.org; Wed, 03 Apr 2013 10:41:35 -0400
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:43376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UNOsS-0002Ya-VY
	for grub-devel@gnu.org; Wed, 03 Apr 2013 10:41:29 -0400
Received: by mail-wg0-f41.google.com with SMTP id y10so4308447wgg.4
	for <grub-devel@gnu.org>; Wed, 03 Apr 2013 07:41:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=x-received:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent:x-gm-message-state;
	bh=w/mhdB1uuR3Ijr+WqfxbYYMSbG2jcDRkKBIpvb9af5A=;
	b=ULBHii9KTYelbRp46OkYWwuXdHvA7V3Qz59e9LAAUL5JofMGstZNjA5187lQuPD77I
	wfq8uM/FhPjYPGFMUc2B4ffPsXQjPwgCw4BuAUlY36PSYW+47ccLW3+S+/NqnaBacPGl
	e0gxph6PV9bI8swuwCwCfinrBjmr158ZrZ+IyPiavzY5Ch44G2ZGhDdXnQWqSR6FGNOh
	BDeYRGXbGc7cU2nuHhb3JOTXreXxCukKXMuhe25qIzLHDbln8Llpa/Mayyu0EjVFWx76
	jRazYBeVQyEGY/qbf2nkkkj2sX4T+KLZujY4VjA9JKSQBEnsoo+z0bKEueLGHvPpiBP/
	aArg==
X-Received: by 10.180.188.141 with SMTP id ga13mr23465130wic.9.1365000088047; 
	Wed, 03 Apr 2013 07:41:28 -0700 (PDT)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPS id fg6sm9574884wib.10.2013.04.03.07.41.26
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Wed, 03 Apr 2013 07:41:27 -0700 (PDT)
Date: Wed, 3 Apr 2013 14:41:57 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/7] ARM/U-Boot basic build system additions
Message-ID: <20130403144157.GG23069@rocoto.smurfnet.nu>
References: <CAF7UmSxYa_oLCHHUic9hFBDZoB4MMgaJAhBvHnCaxwur5dJGrw@mail.gmail.com>
	<51570028.8090202@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <51570028.8090202@gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Gm-Message-State: ALoCoQnrA0DxK9uOpd6/wSP0Orn+5Z8aENP+osbQxjgKiaWL0V1invnQ4NonAVkNzDzyAgb/PP+t
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Wed, 03 Apr 2013 14:41:45 -0000

On Sat, Mar 30, 2013 at 04:09:28PM +0100, Francesco Lavra wrote:
> > +  CFLAGS_PLATFORM += -mthumb-interwork -mno-unaligned-access -mlong-calls
> > +  CCASFLAGS_PLATFORM = -Wa,-mimplicit-it=thumb
> 
> The -mimplicit-it=thumb assembler option is generally frowned upon and
> is used mostly to convert existing pieces of code from ARM to Thumb
> encoding.
> Since you are writing new code, it's better to avoid this option and
> manually insert IT instructions in the assembly where appropriate.

Sure, quite a simple change.
Will be in next version of patches.

/
    Leif

