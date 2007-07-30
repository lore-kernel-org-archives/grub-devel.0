Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IFdpr-00021s-Tu
	for mharc-grub-devel@gnu.org; Mon, 30 Jul 2007 18:35:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IFdpq-00021X-J8
	for grub-devel@gnu.org; Mon, 30 Jul 2007 18:35:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IFdpp-000215-KD
	for grub-devel@gnu.org; Mon, 30 Jul 2007 18:35:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IFdpp-000210-Et
	for grub-devel@gnu.org; Mon, 30 Jul 2007 18:35:29 -0400
Received: from wr-out-0506.google.com ([64.233.184.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IFdpp-0006SA-5a
	for grub-devel@gnu.org; Mon, 30 Jul 2007 18:35:29 -0400
Received: by wr-out-0506.google.com with SMTP id i22so777762wra
	for <grub-devel@gnu.org>; Mon, 30 Jul 2007 15:35:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=UpZCSK07+KGaKmiBA81uuPyXoJGVk8SCYRIQYGehjXIx+Th2UNz+WBNzJ5VowDdy6zxivizQ6o5CO8rgM18NG+lB6BtxYlSX6miY176q2sMIyao3BvU/Tacx+85CxQrao58pxLKwiqGKRXMb58k0IEw9eWqGh/YxC6lTQNJc7cM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=dlaatetSb/UhmRIrEyyg0ROsy2490iNHPVQA8OocJ05Ex3WxA/w7sMANVPli3DGgvw4adW2IWFvq1aTnwnkqL3nxJ4wTK55e9Lz+j6ssRCgoiHOp8N1KFi22+5sNe05iK+tbddqEpu3y0rMU/BRlq+2i7EEOL5gUCiKKX6dMJP0=
Received: by 10.90.98.3 with SMTP id v3mr2648617agb.1185834928312;
	Mon, 30 Jul 2007 15:35:28 -0700 (PDT)
Received: by 10.90.34.12 with HTTP; Mon, 30 Jul 2007 15:35:28 -0700 (PDT)
Message-ID: <fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
Date: Mon, 30 Jul 2007 17:35:28 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "Robert Millan" <rmh@aybabtu.com>
In-Reply-To: <20070730201138.GA27359@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1184099550.9495.76.camel@basalt> <20070724195946.GA3336@aragorn>
	<fb412d760707251051u3b07dc32l1a5642fbee9bd8b4@mail.gmail.com>
	<20070725200805.GA17393@aragorn>
	<fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
	<20070727080500.GA17986@aragorn> <20070727103310.GA1539@powerlinux.fr>
	<20070727191514.GA3461@aragorn> <20070729193011.GA7033@aragorn>
	<20070730201138.GA27359@aragorn>
X-Google-Sender-Auth: 2410276a9396024b
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Sven Luther <sven@powerlinux.fr>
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
X-List-Received-Date: Mon, 30 Jul 2007 22:35:30 -0000

On 7/30/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Jul 29, 2007 at 09:30:11PM +0200, Robert Millan wrote:
> >
> > Hi Sven,
> >
> > I have a pair of questions about the memory issue..
> >
> > [...]
>
> Ok, after some discussion on IRC, and invaluable help by Sven in documenting
> smartfirmware behaviour, I came up with this patch.
>
> Please let me know what you think.  If there are no objections I'll check it
> in in a few days.
>
> 2007-07-30  Robert Millan  <rmh@aybabtu.com>
>
>         * include/grub/ieee1275/ieee1275.h (grub_ieee1275_flag): Add
>         GRUB_IEEE1275_FLAG_EFIKA_SECRET_AVAILABLE_REGION flag.
>         * kern/powerpc/ieee1275/cmain.c (grub_ieee1275_find_options): Set
>         GRUB_IEEE1275_FLAG_EFIKA_SECRET_AVAILABLE_REGION flag when running
>         on an Efika (SmartFirmware).
>         * kern/powerpc/ieee1275/init.c (grub_claim_heap): Fail gracefuly when
>         addr > heaplimit.
>         Use grub_printf instead of grub_error for error reporting, since
>         grub_error doesn't work at this point of execution.
>         When GRUB_IEEE1275_FLAG_EFIKA_SECRET_AVAILABLE_REGION was set,
>         release hardcoded 0x4000:0xffc000 region.

Hmm, does this actually work? Since GRUB itself falls within that
regions, the grub_ieee1275_release() call will mark all the memory
that the GRUB kernel and modules occupy as free, which means they will
be clobbered by heap usage.

-Hollis


