Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ymcxi-0006oB-6I
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2015 02:56:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ymcxg-0006nu-GO
	for grub-devel@gnu.org; Mon, 27 Apr 2015 02:56:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ymcxb-0007Hr-H5
	for grub-devel@gnu.org; Mon, 27 Apr 2015 02:56:12 -0400
Received: from mail-oi0-x236.google.com ([2607:f8b0:4003:c06::236]:34132)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Ymcxb-0007Hg-Ay
	for grub-devel@gnu.org; Mon, 27 Apr 2015 02:56:07 -0400
Received: by oiko83 with SMTP id o83so81867602oik.1
	for <grub-devel@gnu.org>; Sun, 26 Apr 2015 23:56:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=y2mk9sL/ZyADqC29T5v/SWQ+FXneQUyv25fAuVw26zk=;
	b=DXCeZab1VexcX3z6zOSj628vTwtBTHEJIsI0TAC3nuiLkKQF57EZI+j0oqgetJoBE4
	uaskWfTI49yt2BUPCi38wb931vhSdi6LGba7JWTJL+VmkflGcdwwZqhrCT82W/L4obQE
	Y2SOuUjU3FpKzXMjiXtHE1H4sNzBx4ZClejwHlO8dQ4a7kHbXwLBV/IZFDvrHgUlm5Xv
	3oMQCV2RNliJwCgNWa7wPCRxMRf7sYvR4ZrQlPTvtHQO0mHzp3JSNutDoWRBa61zkDSY
	rLXfuwcBH0mEJ6oJw9eEWXVLJwBkQgtJbSty0bGev6/SgMV9klBSMti/bIXDjdp6S/tJ
	brtA==
X-Received: by 10.202.223.131 with SMTP id w125mr8139159oig.108.1430117766709; 
	Sun, 26 Apr 2015 23:56:06 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([203.192.156.9])
	by mx.google.com with ESMTPSA id w8sm7401014oec.7.2015.04.26.23.56.04
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 26 Apr 2015 23:56:06 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Mon, 27 Apr 2015 14:47:16 +0800
From: Michael Chang <mchang@suse.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: [edk2] [PATCH 2/2] efinet: fix lost packets due to active MNP
	instances
Message-ID: <20150427064716.GC7481@linux-dsax.tai.apac.novell.com>
References: <1429430471-7229-1-git-send-email-arvidjaar@gmail.com>
	<1429430471-7229-2-git-send-email-arvidjaar@gmail.com>
	<20150420063000.GA19089@linux-dsax.tai.apac.novell.com>
	<20150421061254.GA19491@linux-dsax.tai.apac.novell.com>
	<20150426094252.627285a6@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150426094252.627285a6@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::236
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
X-List-Received-Date: Mon, 27 Apr 2015 06:56:13 -0000

On Sun, Apr 26, 2015 at 09:42:52AM +0300, Andrei Borzenkov wrote:
> В Tue, 21 Apr 2015 14:12:54 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > 
> > 3. Even I can add the card open earler before hadling the dhcpv6
> > packets, it will freeze at grub_efi_open_protocol if the option in use
> > is GRUB_EFI_OPEN_PROTOCOL_BY_EXCLUSIVE. I was actually using
> > GRUB_EFI_OPEN_PROTOCOL_GET_PROTOCOL in the entire test and am running
> > out of idea how to deal with that diversity.
> > 
> 
> Is it in QEMU? If yes, is it hardware emulation or KVM? I'm currently
> facing the situation when I cannot netboot standalone efi image using
> openSUSE grub on KVM but exactly the same image from upstream works.
> openSUSE grub works on pure hardware emulation. There were several
> similar reports in the past.

It's KVM. But with you updated patch it no longer fail in exclusive open
for me ..

Thanks,
Michael


