Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBYWD-0001dD-PA
	for mharc-grub-devel@gnu.org; Thu, 26 Apr 2018 00:28:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43157)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fBYWB-0001ck-Ap
	for grub-devel@gnu.org; Thu, 26 Apr 2018 00:28:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang@suse.com>) id 1fBYW8-00041E-58
	for grub-devel@gnu.org; Thu, 26 Apr 2018 00:28:27 -0400
Received: from smtp.nue.novell.com ([195.135.221.5]:54277)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mchang@suse.com>) id 1fBYW7-00040N-QV
	for grub-devel@gnu.org; Thu, 26 Apr 2018 00:28:24 -0400
Received: from emea4-mta.ukb.novell.com ([10.120.13.87])
	by smtp.nue.novell.com with ESMTP (TLS encrypted);
	Thu, 26 Apr 2018 06:28:22 +0200
Received: from mazu (nwb-a10-snat.microfocus.com [10.120.13.202])
	by emea4-mta.ukb.novell.com with ESMTP (TLS encrypted);
	Thu, 26 Apr 2018 05:27:50 +0100
Date: Thu, 26 Apr 2018 12:27:46 +0800
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Subject: Re: What is this grub_disk_read doing in the i386 linux loader?
Message-ID: <20180426040319.cxk4pxx2qw5oh4in@mazu>
Mail-Followup-To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
References: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
	<20180424125654.GD13459@router-fw-old.local.net-space.pl>
	<CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
	<20180425085950.GA23202@router-fw-old.local.net-space.pl>
	<CAK=Wzwf5+tSKC9O92E4jndNb4PM5csuGEaRdyMy2N17RW-pYBA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAK=Wzwf5+tSKC9O92E4jndNb4PM5csuGEaRdyMy2N17RW-pYBA@mail.gmail.com>
User-Agent: NeoMutt/20170421 (1.8.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 195.135.221.5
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
X-List-Received-Date: Thu, 26 Apr 2018 04:28:28 -0000

On Wed, Apr 25, 2018 at 12:45:15PM -0700, Andrew Jeddeloh wrote:
> > As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.
> 
> I think Michael's message got lost; I think he replied to just you? I
> didn't receive it and I don't see it in the archives.

Yes, it got lost. I don't know why, but it did have the mailing list address in
the "To" recipient. It was done by simply making a "Group Reply" to your
previous mail from mutt, works for me every time, and also no obvious
errors/warning observed during sending the email via MTA. 

Anyway here is the body of lost message.

"
Hi,

The boot spec has proposed the way to do it.

  The end of setup header can be calculated as follow:
  0x0202 + byte value at offset 0x0201"

IMHO the linux_params struct is a superset of setup header that you could
inadvertently overwrite unwanted fields like the e820_map you may already know.
"

Thanks,
Michael

> 
> > AIUI it is. Please look above.
> 
> I don't know what you're refering to here by "above".
> 
> > This is wrong due to grub_e820_mmap.
> 
> My understanding is wrong or grub's behavior is wrong? Can you elaborate please?
> 
> > This read is needed
> 
> I don't understand why. Again, looking at the zero page documentation,
> there's nothing after the 16 bit boot params that the linux image
> could know ahead of time. Is your concern that future fields could be
> added that do need to be read?
> 
> Regardless, we can't calculate then length then blindly use it reading
> into a struct. If the length grows larger than the size of the struct
> we'll start corrupting memory when doing the read. Assuming the read
> is needed, we'll need to malloc the amount that still needs to be read
> then probably copy that into a struct to modify (and ignore the bits
> we don't understand in the case of a new Linux release adding fields
> grub doesn't have yet).
> 
> Sorry for all the questions, I want to ensure that I understand what's
> supposed to be happening first.
> 
> Thanks,
>  - Andrew
> 
> On Wed, Apr 25, 2018 at 1:59 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> > On Tue, Apr 24, 2018 at 04:08:57PM -0700, Andrew Jeddeloh wrote:
> >> Thanks for the reply.
> >>
> >> I'm not sure I follow. Looking over the 32 bit boot spec, it looks
> >> like the process is:
> >>
> >> 1) zero out linux_params
> >>  - grub does this
> >> 2) copy the linux boot params (from 0x1f1) into linux params
> >>  - grub does this by reading from 0x0 until the end of lh, then
> >> copying lh+0x1f1 til the end of lh into linux_headers [4][5]
> >> 3) Do the read/write/modify operations that would happen for a 16 bit boot
> >> 4) calculate the end of the the setup header
> >>  - grub does not do this and I think assumes its just the end of the
> >> linux_params struct
> >
> > As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.
> >
> >> 5) fill out the rest of the setup header things from the zero page doc [6]
> >>  - AFAICT this isn't meant to be read from the kernel image, but
> >> instead filled out by bootloader or left as zero
> >
> > AIUI it is. Please look above.
> >
> >>    - It looks like the current code is trying to do this but is just
> >> assuming the end is at the end of linux_params.
> >
> > This is wrong due to grub_e820_mmap.
> >
> >>  - Looking over the items in the zero page doc, there doesn't seem to
> >> be anything that the kernel could supply a useful "default" value.
> >
> > GRUB have to load the rest of Linux header into linux_params.
> > Current math is wrong and have to be fixed. Please look above
> > and think about newer versions of Linux headers which GRUB is
> > not aware of.
> >
> >> As I understand it, the read is not harmful (as it just gets
> >> overwritten by the bootloader later) but also not needed. Is this your
> >> understanding?
> >
> > This read is needed, however, math has to be fixed. Additionally,
> > I think that you can take a look at SYSLINUX and do something
> > similar in GRUB.
> >
> >> I'll definitely submit a patch upstream once I figure out what should
> >> be going on.
> >
> > Great! Thanks!
> >
> > Daniel

