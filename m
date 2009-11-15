Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N9ZTa-0001Q5-Ol
	for mharc-grub-devel@gnu.org; Sun, 15 Nov 2009 02:24:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N9ZTX-0001Nq-OB
	for grub-devel@gnu.org; Sun, 15 Nov 2009 02:24:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N9ZTT-0001KB-Q9
	for grub-devel@gnu.org; Sun, 15 Nov 2009 02:24:43 -0500
Received: from [199.232.76.173] (port=41027 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N9ZTT-0001Ju-Jc
	for grub-devel@gnu.org; Sun, 15 Nov 2009 02:24:39 -0500
Received: from mail-yw0-f194.google.com ([209.85.211.194]:65051)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N9ZTT-0002rE-8i
	for grub-devel@gnu.org; Sun, 15 Nov 2009 02:24:39 -0500
Received: by ywh32 with SMTP id 32so5088189ywh.14
	for <grub-devel@gnu.org>; Sat, 14 Nov 2009 23:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=wR3lyuNvu7TziEmgB+g05kw8l4JClISZF+nDWHxZJ3E=;
	b=LOC4OD0DJDNyytLZdhWOyltSRqgKp7QINcM5jHuVTygLNUqTopxdeZTB9b4E5R19nj
	6edWoDhr9snOhHZNlRRjumrQ+KVIsHpSz0MKPMkAynCxlsmetN/Qebg79ojNLDQrN0DI
	78NybMdoB0Z1xbGXaMuayOmgr85ow61J+Aiz4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=wf/pBxDgTmEDMwqTrD2ae5KTWrwsigjMRX4YSDudjcazGjFQ4Dhijb8SLz8pmNAzUA
	IDJWLfOXMHGS2S//jgPISVELZZm9NuCE/6kDKoSmPWHzqT30e7gnUqD0uhoOLc/9Ai9h
	HsN56Lnj03GqCnpviF1CCEsDqPHUGa29eH3w0=
Received: by 10.150.77.13 with SMTP id z13mr10636849yba.23.1258269878037;
	Sat, 14 Nov 2009 23:24:38 -0800 (PST)
Received: from shiva.selfip.org ([115.187.39.60])
	by mx.google.com with ESMTPS id 20sm567529ywh.47.2009.11.14.23.24.34
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 14 Nov 2009 23:24:36 -0800 (PST)
Date: Sun, 15 Nov 2009 12:46:42 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091115124642.32154ff7@shiva.selfip.org>
In-Reply-To: <4AEC0A31.3060501@gmail.com>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.3; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 15 Nov 2009 07:24:44 -0000

On Sat, 31 Oct 2009 10:58:09 +0100
Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:

> Bean wrote:
> > On Sat, Oct 31, 2009 at 1:02 PM, J. Bakshi <bakshi12@gmail.com>
> > wrote: 
> >> On Wed, 28 Oct 2009 22:52:41 +0100
> >> Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:
> >>
> >>     
> >>> J. Bakshi wrote:
> >>>       
> >>>> On Wed, 28 Oct 2009 04:01:05 +0800
> >>>> Bean <bean123ch@gmail.com> wrote:
> >>>>
> >>>>
> >>>>         
> >>>>> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com>
> >>>>> wrote:
> >>>>>
> >>>>>           
> >>>>>> I wonder if there is any tutorial to crate cool grub menu
> >>>>>> interface. Can we use the grub2 2009 summer project to get
> >>>>>> those fancy interfaces ?
> >>>>>>
> >>>>>>             
> >>>>> Hi,
> >>>>>
> >>>>> There are actually two menu system. Colin has written a fancy
> >>>>> menu patch as part of gsoc project, you can still get the code
> >>>>> from http://grub.gibibit.com/, there are also some docs there.
> >>>>> It looks good, but a little slow, and some feature like edit
> >>>>> boot command hasn't been implemented.
> >>>>>
> >>>>> Recently, I have rewritten the menu system and it's almost done
> >>>>> by now. The project is hosted at https://launchpad.net/burg,
> >>>>> you can also follow this post in ubuntu forum:
> >>>>>
> >>>>> http://ubuntuforums.org/showthread.php?t=1248647
> >>>>>
> >>>>> I plans to add some doc on menu config soon.
> >>>>>
> >>>>>
> >>>>>           
> >>>> Hello Bean,
> >>>>
> >>>> It is nice to know about your project. I hope it can be in main
> >>>> line grub soon. Eagerly waiting for that and also for your doc.
> >>>>
> >>>>
> >>>>         
> >>> Till now Bean ignored all our requests to work on merging these
> >>> changes in the mainline or experimental. Unless he collaborates on
> >>> merging there is nothing we can do.
> >>>       
> >> Bean, may I request you merge your great work in mainline grub2 ?
> >> A Lot of grub2 users like me are really interested to try your
> >> great work in  grub2. 
> >
> > Hi,
> >
> > It's not that I don't merge it to mainline, but parts of my branch
> > is not considered appropriate for grub2. So someone can just pull my
> > branch, review it and merge whatever part they want.
> >
> >   
> Ok, then the next weekend I'll do the cherrypicking. This weekend I
> just have no time for it (I'm on regional ACM)
> 


Hello,

I just interested to know if the menu system is already there in grub2. My box is debian. Hope in a week I'll get the modification during package up-gradation.

Thanks   


