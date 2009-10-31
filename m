Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4CeY-0001dw-EO
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 08:01:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4CeW-0001cO-BO
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:01:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4CeR-0001Yj-N3
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:01:51 -0400
Received: from [199.232.76.173] (port=58511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4CeR-0001YV-CM
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:01:47 -0400
Received: from mail-px0-f189.google.com ([209.85.216.189]:40923)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N4CeP-00055N-Bm
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:01:46 -0400
Received: by pxi27 with SMTP id 27so2451568pxi.25
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 05:01:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=di2a3FX1gVv2N9H8lI+0yz54yOQVL13C15m4LmKw5x0=;
	b=NqUAt/deMqbtwqX7MkzUKW3IiOnByNtOgjMjEyS7ALW0uRcTcyJ/Ap/qaWLpABpp69
	SUWkE46Z9KdPFw6tE7Vo8SjogLrHuHHIZfZaEaoyayKLLEfbognr6g64ZLMP3Z5D7mqH
	F/Tb3pgCcXvnY922cCb/G63P2NiYnyuL/1ddM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=N7YrUSB2Ts+bCU5iZA+rTfMnLP2E80lXv3BmofSxnI/RTRgzxkmEWRzIX2n2yVuLSo
	nZ6R5OPaEW1lVaMydgxux4uzgqn3hrfLRvdMBvo3ksHZ/SKIXo7RPZXQVgnJFUMDpT+V
	5cNNgDBy84T1bsJtImA3bs4qeCcfp+zRAxwCc=
Received: by 10.114.23.20 with SMTP id 20mr3025157waw.34.1256990504162;
	Sat, 31 Oct 2009 05:01:44 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.39.232])
	by mx.google.com with ESMTPS id 21sm1376911pzk.7.2009.10.31.05.01.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 31 Oct 2009 05:01:43 -0700 (PDT)
Date: Sat, 31 Oct 2009 17:24:09 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091031172409.5c4c8b6b@shiva.selfip.org>
In-Reply-To: <4AEC0A31.3060501@gmail.com>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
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
X-List-Received-Date: Sat, 31 Oct 2009 12:01:52 -0000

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
> 

so grub2 users, be ready to enjoy some really cool menu interfaces with better control. Thanks a lot to you all developers to give us such a great boot loader.

  


