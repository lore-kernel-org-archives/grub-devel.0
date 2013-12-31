Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vxqhm-0002c2-20
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 23:13:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51327)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxqhg-0002ai-87
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:13:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxqhb-0002eD-HG
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:13:16 -0500
Received: from mail-oa0-x230.google.com ([2607:f8b0:4003:c02::230]:41419)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Vxqhb-0002e6-Cj
	for grub-devel@gnu.org; Mon, 30 Dec 2013 23:13:11 -0500
Received: by mail-oa0-f48.google.com with SMTP id l6so12604522oag.7
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 20:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=uzYYFuSewQ7U3kZoYNd23za7ynuJPEsBc5pTOc1sYJc=;
	b=nAiVqAA1N1BTnB0ddPx0KZqECik1AUV+T7sjt3CdHCNyr3S9puEq2hK76K9e7sAkRh
	G8AVxR2OswHI4BkMbJQimMiLq7Vxk5uhmPUQfjfCcGb4lbIJyHYUbYBGr53fbW0XPMFf
	YMmQ0Nj4vNitzNiYQFhJWoR+to2BfwE3JGUq5fmE2zitDYzJH24HmOWM8OLtuyD99kIw
	bVW/u05RmOOKKF6yd8moGqiHhdx+2CC+BoZ+bA6QFFvSr8A2+R5ptHnc6OWExLcKR3in
	xOBuXwPznTL2MiSxojeKhQwIV2rR6EOvyC2xJIjv/ItoHmegGRR/7kp+pVd0fZMndty5
	cZYg==
X-Received: by 10.182.255.137 with SMTP id aq9mr591896obd.80.1388463190698;
	Mon, 30 Dec 2013 20:13:10 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id
	xs17sm66742546oeb.1.2013.12.30.20.13.06 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 30 Dec 2013 20:13:08 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 31 Dec 2013 12:10:22 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
Message-ID: <20131231041022.GC12355@linux-dsax.tai.apac.novell.com>
References: <52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<089F5D53-DF80-44BD-A163-2FB5D489C969@colorremedies.com>
	<52B928D0.5060405@gmail.com>
	<CAOx4COXRmpQvgJm-M9AN8NwSkS_GVR5pEMG2WS57k=9-ijg3+Q@mail.gmail.com>
	<CAA91j0VRKPnXC403CGqS-A=k93g1WPS7KTPVwecy0c8+w0sZaA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0VRKPnXC403CGqS-A=k93g1WPS7KTPVwecy0c8+w0sZaA@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::230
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
X-List-Received-Date: Tue, 31 Dec 2013 04:13:21 -0000

On Tue, Dec 24, 2013 at 11:46:00AM +0400, Andrey Borzenkov wrote:
> On Tue, Dec 24, 2013 at 11:28 AM, Michael Chang <mchang@suse.com> wrote:
> >
> > And very thankful for the "$1" magic, it heals my headache of variable
> > assignment per each (sub)menu entries.
> >
> 
> "$1" is always menu entry title, you probably mean "$2" :)

You're right. $2 is correct. 

I think people would intutively map $0 to argv0 and $1 to argv1 and
is wrong here. :)

Thanks,
Michael

> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

