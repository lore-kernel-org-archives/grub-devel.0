Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YsC98-0007I4-Jn
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 11:31:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsC95-0007EM-Sf
	for grub-devel@gnu.org; Tue, 12 May 2015 11:31:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsC92-0003tO-IH
	for grub-devel@gnu.org; Tue, 12 May 2015 11:30:59 -0400
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:35910)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YsC92-0003tI-Di
	for grub-devel@gnu.org; Tue, 12 May 2015 11:30:56 -0400
Received: by obbkp3 with SMTP id kp3so8342160obb.3
	for <grub-devel@gnu.org>; Tue, 12 May 2015 08:30:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=6b3u055updxE2ZFi0SXT7gnSAFcX4ZQAhxSnTqVXX/w=;
	b=mrAWXqCg8QcZOJwJwKE49fvUrTWHSNs9A2ACtQecwkwhNZ4d7dpjBSw7jt/IosGWxl
	q5axGbRcPuAytdckMEfAEl9wCR3ix5g+D+n/c3989mn33poW/jo6s6k67jY0a9QGyyl6
	KbNw32r8/HvTGaSaxPoT8Q9ZnQzjr4KVKkIBBVCpF/9tGH5FdhuOM3Efl7IWewG2/iN2
	NDvsWYqlAE/zijhfpxFGZl8x8t+sNvLRESt3SFBPCox9Lgt1IZtDBXU6nwhRPuPvU3vh
	N59pT/dMccP9r4GRm+hIfOB4Y+MV5VPstLsrL2XcutStec2DgYFyxNvLNYAULwvLomWW
	9jqg==
X-Received: by 10.202.77.11 with SMTP id a11mr11670638oib.101.1431444655932;
	Tue, 12 May 2015 08:30:55 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com (nat.nue.novell.com.
	[195.135.221.2]) by mx.google.com with ESMTPSA id
	g142sm4328070oic.29.2015.05.12.08.30.54 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 12 May 2015 08:30:55 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 12 May 2015 23:22:06 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] grub-install: allow none or multiple install devices on PC
	BIOS
Message-ID: <20150512152206.GA10504@linux-dsax.tai.apac.novell.com>
References: <1431111221-32399-1-git-send-email-arvidjaar@gmail.com>
	<20150512105222.GA7529@linux-dsax.tai.apac.novell.com>
	<20150512145700.195e76a7@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20150512145700.195e76a7@opensuse.site>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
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
X-List-Received-Date: Tue, 12 May 2015 15:31:01 -0000

On Tue, May 12, 2015 at 02:57:00PM +0300, Andrei Borzenkov wrote:
> В Tue, 12 May 2015 18:52:22 +0800
> Michael Chang <mchang@suse.com> пишет:
> 
> > On Fri, May 08, 2015 at 09:53:41PM +0300, Andrei Borzenkov wrote:
> > > There are two main applications.
> > > 
> > > 1. Omit install device to create generic image intended for chainloading
> > > from other master loader. Such image can be put on any device (or file
> > > system) and will still be able to find its $root. Currently even with
> > > --no-bootsector grub-install optimizes image by skipping UUID search if
> > > possible.
> > > 
> 
> Actually I think it is useful for all platforms.

As it works across all platform, os-prober should consider chanloading
core images if possible rather than digging into grub configs. Is there
any plan for that ?

Thanks,
Michael

