Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFu41-0004co-S6
	for mharc-grub-devel@gnu.org; Tue, 31 Jul 2007 11:55:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFu40-0004cb-Km
	for grub-devel@gnu.org; Tue, 31 Jul 2007 11:55:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFu3z-0004cH-1a
	for grub-devel@gnu.org; Tue, 31 Jul 2007 11:55:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFu3y-0004cE-Qt
	for grub-devel@gnu.org; Tue, 31 Jul 2007 11:55:10 -0400
Received: from wr-out-0506.google.com ([64.233.184.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IFu3y-0006yV-DM
	for grub-devel@gnu.org; Tue, 31 Jul 2007 11:55:10 -0400
Received: by wr-out-0506.google.com with SMTP id i30so802604wra
	for <grub-devel@gnu.org>; Tue, 31 Jul 2007 08:55:09 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=B/NSp8JdcAGyAmGGqgpvUnROwyo2oxLj0aHvb5Qz9sCD6N3Kcj52Nvmkpt1mPJd0t4NCrz4i73EVJQTANn+j8ySEWyKzN9vaBfCC6TexJQvAJ9n14UlLhiq3oo2ZEcG7u87Pc1zPpAe9UgAj1AR+enxCvenNn9aA1H4N6rqAkiw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=jKEbXp+ev2oWe5dpA7DEz3jZmamrW/pUOvQlNixpfhMacl8J/CfJ7pPgv6K9Ak0bRUwm1x/LCdKI7PrUYSF2jjDeVKT5CaEsdo8n34Fr+Dfa3jt2AXME4Al9FHHZDxPbomObDyC7TlF+hJvV9L4iO8XXW4LZGOdMiqaXyxixXGQ=
Received: by 10.90.89.5 with SMTP id m5mr3354764agb.1185897309511;
	Tue, 31 Jul 2007 08:55:09 -0700 (PDT)
Received: by 10.90.100.13 with HTTP; Tue, 31 Jul 2007 08:55:09 -0700 (PDT)
Message-ID: <fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
Date: Tue, 31 Jul 2007 10:55:09 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070731143823.GA16557@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070724195946.GA3336@aragorn> <20070725200805.GA17393@aragorn>
	<fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
	<20070727080500.GA17986@aragorn> <20070727103310.GA1539@powerlinux.fr>
	<20070727191514.GA3461@aragorn> <20070729193011.GA7033@aragorn>
	<20070730201138.GA27359@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
X-Google-Sender-Auth: 04b76da73d8a81ba
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Cc: Sven Luther <sven@powerlinux.fr>
Subject: Re: [PATCH] efika memory issues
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
X-List-Received-Date: Tue, 31 Jul 2007 15:55:13 -0000

On 7/31/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Jul 30, 2007 at 05:35:28PM -0500, Hollis Blanchard wrote:
> > >         When GRUB_IEEE1275_FLAG_EFIKA_SECRET_AVAILABLE_REGION was set,
> > >         release hardcoded 0x4000:0xffc000 region.
> >
> > Hmm, does this actually work? Since GRUB itself falls within that
> > regions, the grub_ieee1275_release() call will mark all the memory
> > that the GRUB kernel and modules occupy as free, which means they will
> > be clobbered by heap usage.
>
> Didn't think of this.. (by chance it worked here, though).  How about using
> max(_end,0x4000) instead of 0x4000 ?
>
> (and adjusting region length not to overflow 0x1000000)

That won't quite work because the modules are loaded in the area
immediately following the kernel. However, because they are added in a
post-processing step, we don't know their end address at link time.

I think the simplest solution will be to allocate Efika's heap high,
as we talked about earlier. If the first "available" region is above
4MB, just reserve 4MB and don't worry about where it is. In general we
should try to keep 4MB free, but at the end of the day it's Efika's
fault and probably won't be a big deal for them anyways.

-Hollis


