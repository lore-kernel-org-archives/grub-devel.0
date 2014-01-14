Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2vTU-00024O-2T
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 23:19:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37413)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2vTO-00024G-VL
	for grub-devel@gnu.org; Mon, 13 Jan 2014 23:19:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2vTK-0005DM-Ax
	for grub-devel@gnu.org; Mon, 13 Jan 2014 23:19:30 -0500
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:45391)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W2vTK-0005DH-75
	for grub-devel@gnu.org; Mon, 13 Jan 2014 23:19:26 -0500
Received: by mail-ob0-f177.google.com with SMTP id va2so1073631obc.22
	for <grub-devel@gnu.org>; Mon, 13 Jan 2014 20:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=vKcDnA4FuwrKcdU1NP6hCOA1ghWlXUxLX/ONr3cN6IA=;
	b=Rtgv5ed8JJ5mVXwVFphpeyexTNHlMDL3Uhf+u50CHBk4Wow05LRRqj+e4/Crj5Nv9D
	3BOqDkN8yLvdyv05E8Kh/CkTrFx8f/5+AkbEQQKfbSl5zgfCXqmOUVTVqKS00HYBNPD1
	0X8DLfqq4VahAx6f0kCHjr/QQ1rgTZZABhBXtLMLyJAg8M26vth5zV//3XH9jo/yneqY
	RUnb/sg4oBZodCQveVc+ed1TiVBiD+1vuWp/gbNmRivGb+n0Kx3vGAyYto6uavEN5AB/
	CDLXf+QO93rsqHlu72oind82Rx72vn//ifhmKKXHlDF6kUG+WiD2c6LceNwKJEF/Fj74
	NzeQ==
X-Received: by 10.60.54.168 with SMTP id k8mr4990703oep.56.1389673165506;
	Mon, 13 Jan 2014 20:19:25 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id z5sm23802653obg.13.2014.01.13.20.19.22
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 13 Jan 2014 20:19:23 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 14 Jan 2014 12:16:30 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
Message-ID: <20140114041630.GA25652@linux-dsax.tai.apac.novell.com>
References: <CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<20140110222338.02c17964@opensuse.site>
	<CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
	<CAA91j0X=H7bkTBxcMhm20Dr72dZAzAcSF-fGYeN0oOf8omd10w@mail.gmail.com>
	<CAOx4COU3yqu1W6SwvGL_ak5Di5iaUtiDyRXOdPpsrcSp0wiqSA@mail.gmail.com>
	<CAA91j0V_mForfyPTVrBkfJ8SK29bd-qSD8jWX9Vv1wdn2wyUKQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0V_mForfyPTVrBkfJ8SK29bd-qSD8jWX9Vv1wdn2wyUKQ@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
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
X-List-Received-Date: Tue, 14 Jan 2014 04:19:35 -0000

On Mon, Jan 13, 2014 at 05:08:49PM +0400, Andrey Borzenkov wrote:
> On Mon, Jan 13, 2014 at 1:12 PM, Michael Chang <mchang@suse.com> wrote:
> >
> > OK. To be more verbose, the question of mine is that I'm uncertain if
> > we don't explicitly install to a partition using blocklists, the
> > /fs/core.img would still automatically get blocklists of itself
> > updated on it's own diskboot.S header or stay with default?
> >
> 
> On i386-pc you boot core.img by using "multiboot". It bypasses
> blocklists completely so it is irrelevant. On EFI you get standard EFI
> binary that you can "chainload".

Now I understand it, thanks for the explaination.

Regards,
Michael

> 
> >>>>
> >>>> BTW 30_os-prober will happily fetch boot entries from every existing
> >>>> snapshot, presenting them all with identical names and "merging" all
> >>>> boot entries from all snapshots because it generates the same menu id
> >>>> (it includes only fs UUID, but no subvolume information).
> >>>
> >>> Are you suggesting to use os-prober, instead sourced by master config
> >>> directly for inclusion of boot entries of snapshots ? Or I've
> >>> misinterpreted it?
> >>>
> >>
> >> Oh, sorry for confusion. I simply meant that current 30_os-prober is
> >> buggy and needs fixing. I think I have an idea how.
> >
> > You meant fixing 30_os-prober or getting btrfs snapshot booting to
> > work ?
> 
> I mean fixing 30_os-prober
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

