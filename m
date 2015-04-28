Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YmykR-0007mC-55
	for mharc-grub-devel@gnu.org; Tue, 28 Apr 2015 02:11:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45290)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YmykP-0007m2-G6
	for grub-devel@gnu.org; Tue, 28 Apr 2015 02:11:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YmykL-0003Fd-Bk
	for grub-devel@gnu.org; Tue, 28 Apr 2015 02:11:57 -0400
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:32992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YmykL-0003FY-75
	for grub-devel@gnu.org; Tue, 28 Apr 2015 02:11:53 -0400
Received: by oblw8 with SMTP id w8so101016167obl.0
	for <grub-devel@gnu.org>; Mon, 27 Apr 2015 23:11:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=9+RsHK+KKggQZanDgeXjreYt7SExrxtubTWq755Qbic=;
	b=z7qclkK0khBmKeURT6iAN3H95onl81M+Q801wpVhyd9Q1KDV6dz8oJAsEBHecO14Op
	Ractu21vKhDDUjITa6Itu9iWnatzQaqmyFCbWef7g93GE8eCmCAHWHrCojkyuDAAjGh7
	nHC+hYm4uTSrT2wwrCUi8DElvE8gBaGwjNep6dg9hr+yO2McSG7TmVMYKE2EFawS5mgk
	LGqfr6CfCkzySU4xmvxuVFq02FTFiqAmpAp0FRNgscgH9OlSrEwjOmvsN/W7AjZpLM7f
	3A0n794o4BmjY7fGgQx+gTyhm9VFM7P/esXwyGKT3EPta4KzkQkW8+Bh58Sl0xHLmb5p
	i+Mg==
X-Received: by 10.182.138.68 with SMTP id qo4mr13134178obb.56.1430201512864;
	Mon, 27 Apr 2015 23:11:52 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([203.192.156.9])
	by mx.google.com with ESMTPSA id w8sm9183364oec.7.2015.04.27.23.11.50
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 27 Apr 2015 23:11:52 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 28 Apr 2015 14:03:02 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [edk2] [PATCH 2/2] efinet: fix lost packets due to active MNP
	instances
Message-ID: <20150428060302.GD18130@linux-dsax.tai.apac.novell.com>
References: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
	<1429430471-7229-2-git-send-email-arvidjaar@gmail.com>
	<20150420063000.GA19089@linux-dsax.tai.apac.novell.com>
	<20150421061254.GA19491@linux-dsax.tai.apac.novell.com>
	<20150426094252.627285a6@opensuse.site>
	<20150427064716.GC7481@linux-dsax.tai.apac.novell.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150427064716.GC7481@linux-dsax.tai.apac.novell.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
Cc: grub-devel@gnu.org, edk2-devel@lists.sourceforge.net, mmazur@kernel.pl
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
X-List-Received-Date: Tue, 28 Apr 2015 06:11:58 -0000

On Mon, Apr 27, 2015 at 02:47:16PM +0800, Michael Chang wrote:
> On Sun, Apr 26, 2015 at 09:42:52AM +0300, Andrei Borzenkov wrote:
> > В Tue, 21 Apr 2015 14:12:54 +0800
> > Michael Chang <mchang@suse.com> пишет:
> > 
> > > 
> > > 3. Even I can add the card open earler before hadling the dhcpv6
> > > packets, it will freeze at grub_efi_open_protocol if the option in use
> > > is GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE. I was actually using
> > > GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL in the entire test and am running
> > > out of idea how to deal with that diversity.
> > > 
> > 
> > Is it in QEMU? If yes, is it hardware emulation or KVM? I'm currently
> > facing the situation when I cannot netboot standalone efi image using
> > openSUSE grub on KVM but exactly the same image from upstream works.
> > openSUSE grub works on pure hardware emulation. There were several
> > similar reports in the past.
> 
> It's KVM. But with you updated patch it no longer fail in exclusive open
> for me ..

Apparently I made a mistake here, the exclusive open still fails.

It's in your new patch that can survive the failed exlusive open by
keep using the non-exclusive open for simple network protocol.

Regards,
Michael

