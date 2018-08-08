Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fnOKv-0002Lc-ND
	for mharc-grub-devel@gnu.org; Wed, 08 Aug 2018 09:17:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48712)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amodra@gmail.com>) id 1fnOKt-0002KM-BT
	for grub-devel@gnu.org; Wed, 08 Aug 2018 09:17:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amodra@gmail.com>) id 1fnOKo-0005GH-Cm
	for grub-devel@gnu.org; Wed, 08 Aug 2018 09:17:11 -0400
Received: from mail-pl0-x243.google.com ([2607:f8b0:400e:c01::243]:43074)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <amodra@gmail.com>) id 1fnOKo-0005Ft-5O
	for grub-devel@gnu.org; Wed, 08 Aug 2018 09:17:06 -0400
Received: by mail-pl0-x243.google.com with SMTP id x6-v6so1020050plv.10
	for <grub-devel@gnu.org>; Wed, 08 Aug 2018 06:17:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=Tfx3EQ5Guci0/4RmtmA4srfAQSROYsUzrsQyMG2UVvk=;
	b=Y2GzChGZQV3Js4vciJ5EiAZ1E5N4CUliRQ8Iy9PBAwhN+KAv3vnD5KICLf2dtCMUuW
	HTnt7bMCpJxSUBfqUkowLvVFuN+1sWN2yKg2LsAR4xjQMb1aYmki1rvgmO9J9DRuwECr
	mTfYKVyi10fwR5+XB6SK0Jm3JHF5LTSPdRcmm5cyHW36/priyfACWi1InmPRHxzY1/9q
	nz8DygGbaH3BMbnG9YsKxR6yLKxtYWW4ID/DjBY4U6uwRFzxR+VOVzLsh76zsp4e11os
	PpjiSuHIlNSF45aHrpE4ugUIQ3yUc0LCIAL8iaNQKUd18UlFqa4vBfqS+25pd6k25osQ
	Whqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=Tfx3EQ5Guci0/4RmtmA4srfAQSROYsUzrsQyMG2UVvk=;
	b=FV80xm0HeblMUB7UHhvI55bQZA3aIkWNnhW0xt5lVS9wWhHRX83L1HvWqps9DT+n2d
	tQXbLOu88L5lIyKPMrt4+79escrnEkXWKmCaRbSACdyqyjBlSXL7ce9VsWzues43bVOr
	0qPcQVtG2izc83lI7vYanlCcwjDKMMrF3EoX/N3i5zFnGhLnDa5U7A5fcXOxua9OGJih
	xOa1tKKLNmlk7aa7CtUj64YrrdaeVA63vMX4OAuuo1AhqfaRtNld62I+vBK9xNEIbEqP
	BpoA9yPYToedVx6vnGYSGacFlPEvkf8VFkA0PnC/BfmFvoUgm7K5w1ljUTP1A4zNpA3f
	l1CQ==
X-Gm-Message-State: AOUpUlEEjIh2SG4PGCBb3Wplkh9qjBiXoDP2z0H6HwCMvu5Vn/yMpdJL
	AbYTzfbtglmvx4jRHIa+jK3GNZuH
X-Google-Smtp-Source: AA+uWPzucmtbHddUV8qTauzWWzP7vV2xyd4t2cQB5KfTlKZ+eTleK/j0d7PFZBx2lH7bdEtUfnNEfg==
X-Received: by 2002:a17:902:b785:: with SMTP id
	e5-v6mr2565893pls.339.1533734224991; 
	Wed, 08 Aug 2018 06:17:04 -0700 (PDT)
Received: from bubble.grove.modra.org ([58.175.241.133])
	by smtp.gmail.com with ESMTPSA id
	q78-v6sm7870101pfi.185.2018.08.08.06.17.03
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 08 Aug 2018 06:17:04 -0700 (PDT)
Received: by bubble.grove.modra.org (Postfix, from userid 1000)
	id 8DDA280DF3; Wed,  8 Aug 2018 22:46:59 +0930 (ACST)
Date: Wed, 8 Aug 2018 22:46:59 +0930
From: Alan Modra <amodra@gmail.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: binutils@sourceware.org, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Recent removal of a.out and COFF support for sparc
Message-ID: <20180808131659.GA1544@bubble.grove.modra.org>
References: <2d2f1c2a-1715-1348-c35a-ad562a3acbb2@physik.fu-berlin.de>
	<27449274-9250-97a3-1ff9-8b9c818659d4@physik.fu-berlin.de>
	<20180808015529.GP26457@bubble.grove.modra.org>
	<a6b5b9d3-b30c-deff-7496-5ff21e34f549@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a6b5b9d3-b30c-deff-7496-5ff21e34f549@physik.fu-berlin.de>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::243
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
X-List-Received-Date: Wed, 08 Aug 2018 13:17:12 -0000

On Wed, Aug 08, 2018 at 11:07:58AM +0200, John Paul Adrian Glaubitz wrote:
> On the other hand, why does bfd even need to be reworked so much?

You'd think that the AOUT and COFF support would be stable by now, and
that's true enough.  There are two or three problems that waste
maintainers time though.

One is that people write fuzzers and take a delight in submitting bug
reports for this old code.  Those bugs take up time Nick and I would
rather spend elsewhere.  I suppose we could just close them as "won't
fix", but they are undeniably bugs, and a bug that crashes a program
might just be exploitable when some luser runs objdump as root.

Another is that people report bugs about leaked memory.  Generally
that's also a "don't care", since none of "ld", "as" or any of the
binutils run as servers.

Finally, when anyone wants to make changes to data structures or
functions used by all the backends, we have to change all this old
code too.

It's not a matter of reworking the code.  No one wants to work on it
at all!  At least, judging by the number of people actively
maintaining most of binutils, that seems to be the case.  Are *you*
interested in maintaining sparc-aout or sparc-coff?  There are sparc
bug reports dating back to 2004 that no one has analyzed!

-- 
Alan Modra
Australia Development Lab, IBM

