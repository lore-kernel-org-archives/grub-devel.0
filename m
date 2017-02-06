Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1carUK-0004ZG-HB
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 17:10:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0210f7ec5a=mjg59@cavan.codon.org.uk>)
	id 1carUI-0004Wk-8o
	for grub-devel@gnu.org; Mon, 06 Feb 2017 17:10:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0210f7ec5a=mjg59@cavan.codon.org.uk>)
	id 1carUH-00032t-Cq
	for grub-devel@gnu.org; Mon, 06 Feb 2017 17:10:18 -0500
Received: from cavan.codon.org.uk ([2a00:1098:0:80:1000:c:0:1]:58703)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71)
	(envelope-from <prvs=0210f7ec5a=mjg59@cavan.codon.org.uk>)
	id 1carUH-00032f-6x
	for grub-devel@gnu.org; Mon, 06 Feb 2017 17:10:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=codon.org.uk;
	s=63138784; 
	h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date;
	bh=OaezH/z6ZAP/eKaZgLxUNnwGU+vJ68QXEiTH2vD9Itk=; 
	b=DmdJDOepkF7Qfv46uKy3u2122pseim1x28Cdfxumsj3c+RoB1+vjHCKYb+516Wj8fZmU8Z17nJhFLuJr2RxK7FWCPdcokwWPswOi+zEe8pB1MpgTAQPD9+AKrvo7AXJQjkcpIKklJWU6p37YKze8xWm7qrQxdPfV1uIcNp4y2Jw=;
Received: from mjg59 by cavan.codon.org.uk with local (Exim 4.80)
	(envelope-from <mjg59@cavan.codon.org.uk>) id 1carUF-0004Ad-0W
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:10:15 +0000
Date: Mon, 6 Feb 2017 22:10:14 +0000
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Support for TPM measurements on UEFI systems
Message-ID: <20170206221014.GB15789@srcf.ucam.org>
References: <CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
	<CAPeXnHt2Pa8u-e4FG+RnCAZvpyfsGjMMj9brpt=5qAGzwTff6w@mail.gmail.com>
	<CAEaD8JO7mkz+oJU89iXcrtQiCM3i813C4J828U9o6d8AU7GQHg@mail.gmail.com>
	<CAPeXnHtj-TLsnqPO95pLWo3UrQ1+S6ZGpa+tdzjtD7Rj-e-hhA@mail.gmail.com>
	<CAEaD8JPfk_QUVXbcFg1yN2-_Bdr0niyKW92xzn1BC7xSZ1gP+A@mail.gmail.com>
	<20170204212359.GA11656@srcf.ucam.org>
	<CAEaD8JNkw386SMmADrC_EHj9GvmydW_ahDVgmo24yKQ+c0+x_g@mail.gmail.com>
	<CAEaD8JO+U4-jmZ4p6iK9zcsEpNht5Hi69WzYuM4yEEKdkNwFjQ@mail.gmail.com>
	<20170206164338.GA4484@srcf.ucam.org>
	<CAEaD8JPpP2kqt9Ad7dnvi=23RJGFvOFv-Y3zVE3XqfJukcrpKg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JPpP2kqt9Ad7dnvi=23RJGFvOFv-Y3zVE3XqfJukcrpKg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: mjg59@cavan.codon.org.uk
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2a00:1098:0:80:1000:c:0:1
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
X-List-Received-Date: Mon, 06 Feb 2017 22:10:19 -0000

On Mon, Feb 06, 2017 at 07:58:37PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, 6 Feb 2017, 17:44 Matthew Garrett <mjg59@srcf.ucam.org> wrote:
> 
> > On Sun, Feb 05, 2017 at 01:28:20PM +0000, Vladimir 'phcoder' Serbinenko
> > wrote:
> > > See verify.h for the interface. Obviously if you need changes in the API,
> > > please say.
> >
> > I think that's a starting point, but it doesn't seem sufficient for some
> > of the cases I care about. For instance, measuring boot state isn't just
> > about the files that are read - we also need to measure the commands
> > that grub runs and the command line passed to the kernel, for instance.
> >
> Those can be added as separate non-file verification hooks if they are
> needed.

Ok. In that case I think this can probably work. I'll try porting it 
over.

> > Ideally we'd also have more context available in order to make a better
> > decision about which PCR to measure something into, but I can't think of
> > a good way to do that simply by hooking open. That also seems to make it
> > difficult to implement a handler that should only be verifying some
> > objects - for instance, a UEFI secure boot handler only wants to verify
> > the kernel (or something that's chainloaded) and ignore everything else.
> >
> This branch adds additional parameter to open that indicates what's the
> file will be used for (kernel, initrd, ...). In which cases doesn't it
> provide enough context?

Sorry, yes, I missed the previous commit. I think that's enough.

-- 
Matthew Garrett | mjg59@srcf.ucam.org

