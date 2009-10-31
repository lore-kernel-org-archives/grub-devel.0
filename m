Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N46ET-0000kE-2v
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 01:10:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N46EQ-0000j1-3c
	for grub-devel@gnu.org; Sat, 31 Oct 2009 01:10:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N46EK-0000i3-I8
	for grub-devel@gnu.org; Sat, 31 Oct 2009 01:10:28 -0400
Received: from [199.232.76.173] (port=56050 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N46EK-0000i0-BY
	for grub-devel@gnu.org; Sat, 31 Oct 2009 01:10:24 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:64325)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N46EJ-0004CE-VL
	for grub-devel@gnu.org; Sat, 31 Oct 2009 01:10:24 -0400
Received: by pwj10 with SMTP id 10so1041573pwj.26
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 22:10:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=yB93RiHUTIMjoEN6CDNn4YGIdFaPv3fgB86pW5d6H00=;
	b=XTAN+N/nuT8TFa8VYLPbShL0F3pOGPQwzj5oSpkYOK4rvCONDFcvTjr0HHYaS40J9G
	AQ1muEKVerg7ekwK5xSjwvL3tt8tf7CFw4ctbztxLoA5r0RLDS8ECGQ2/Em6XhCoW9y3
	j7sWn/RAJ7JlqS+DMRaLzyY5azzzn/uLcVmf0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=cojcw1aL36DpZ5Ff+NG8lzofCkeRc72aWnguqSo9Bk7eFRv6zxQ3blu/AAz+lDAU7e
	6YWoqOVpJfwA1vO8xOiHN8OF9NzUclp7zK2aoo2zefy04fzIllUViJgdTAM9IiKl0lsz
	Br2fTZ7EIdIJax05J/9osFAUD7Cp/TqpF+liw=
Received: by 10.114.33.33 with SMTP id g33mr2065764wag.212.1256965821857;
	Fri, 30 Oct 2009 22:10:21 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.39.137])
	by mx.google.com with ESMTPS id 21sm1162178pzk.7.2009.10.30.22.10.19
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 30 Oct 2009 22:10:20 -0700 (PDT)
Date: Sat, 31 Oct 2009 10:32:45 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091031103245.516cfe87@shiva.selfip.org>
In-Reply-To: <4AE8BD29.8010005@gmail.com>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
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
X-List-Received-Date: Sat, 31 Oct 2009 05:10:30 -0000

On Wed, 28 Oct 2009 22:52:41 +0100
Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:

> J. Bakshi wrote:
> > On Wed, 28 Oct 2009 04:01:05 +0800
> > Bean <bean123ch@gmail.com> wrote:
> >
> >   
> >> On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com>
> >> wrote:
> >>     
> >>> I wonder if there is any tutorial to crate cool grub menu
> >>> interface. Can we use the grub2 2009 summer project to get those
> >>> fancy interfaces ?
> >>>       
> >> Hi,
> >>
> >> There are actually two menu system. Colin has written a fancy menu
> >> patch as part of gsoc project, you can still get the code from
> >> http://grub.gibibit.com/, there are also some docs there. It looks
> >> good, but a little slow, and some feature like edit boot command
> >> hasn't been implemented.
> >>
> >> Recently, I have rewritten the menu system and it's almost done by
> >> now. The project is hosted at https://launchpad.net/burg, you can
> >> also follow this post in ubuntu forum:
> >>
> >> http://ubuntuforums.org/showthread.php?t=1248647
> >>
> >> I plans to add some doc on menu config soon.
> >>
> >>     
> >
> > Hello Bean,
> >
> > It is nice to know about your project. I hope it can be in main
> > line grub soon. Eagerly waiting for that and also for your doc.  
> >
> >   
> Till now Bean ignored all our requests to work on merging these
> changes in the mainline or experimental. Unless he collaborates on
> merging there is nothing we can do.

Bean, may I request you merge your great work in mainline grub2 ? A Lot of grub2 users like me are really interested to try your great work in  grub2.

with best wishes..


