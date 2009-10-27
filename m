Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2sEC-0000Cy-QO
	for mharc-grub-devel@gnu.org; Tue, 27 Oct 2009 16:01:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2sEB-0000Ce-J0
	for grub-devel@gnu.org; Tue, 27 Oct 2009 16:01:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2sE7-0000Bd-3L
	for grub-devel@gnu.org; Tue, 27 Oct 2009 16:01:11 -0400
Received: from [199.232.76.173] (port=48569 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2sE7-0000Ba-0v
	for grub-devel@gnu.org; Tue, 27 Oct 2009 16:01:07 -0400
Received: from mail-pw0-f47.google.com ([209.85.160.47]:40360)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N2sE6-0000qg-Ha
	for grub-devel@gnu.org; Tue, 27 Oct 2009 16:01:06 -0400
Received: by pwj10 with SMTP id 10so340092pwj.26
	for <grub-devel@gnu.org>; Tue, 27 Oct 2009 13:01:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=j8vjprDpwHnwJ6KNryapfbq8WTKPtli9No96d5MsV1A=;
	b=cn6DdGp5b9WDhLFKAS+2ipaWInHzk1YJyPqyyuJAGiOWPsOfl6fH7KqiDepcCDICCI
	R5EdhcDp2SxiHNUItI3Ti7Jm9Al1ZQvHwDt58d3mufhpCojHFYSCt/UtNSECZD6kmn0I
	rBh3+2VBEV1MFttZ/1bI0S7J2kMujptWk+vpQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=qGK2/As/LVGFGlTy3keiqJnsRo2LDeZOJRVzgIlySl29ufVbaICZQ7i3I8/tpyGjdi
	9U6Zz1fadCD4CvpcHyqEdiNGTS45yLO6g+dcZvqkdR1wUtLleM3SDBAfgARdvxOM1RZJ
	C/r5kqnObgsyCrk65W+Vg6uBL7ybn+m4R3uOg=
MIME-Version: 1.0
Received: by 10.140.165.21 with SMTP id n21mr2089658rve.20.1256673665071; Tue, 
	27 Oct 2009 13:01:05 -0700 (PDT)
In-Reply-To: <20091027201111.0d4af6c8@shiva.selfip.org>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
Date: Wed, 28 Oct 2009 04:01:05 +0800
Message-ID: <ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Tue, 27 Oct 2009 20:01:11 -0000

On Tue, Oct 27, 2009 at 10:41 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> I wonder if there is any tutorial to crate cool grub menu interface. Can we use the grub2 2009 summer project to get those fancy interfaces ?

Hi,

There are actually two menu system. Colin has written a fancy menu
patch as part of gsoc project, you can still get the code from
http://grub.gibibit.com/, there are also some docs there. It looks
good, but a little slow, and some feature like edit boot command
hasn't been implemented.

Recently, I have rewritten the menu system and it's almost done by
now. The project is hosted at https://launchpad.net/burg, you can also
follow this post in ubuntu forum:

http://ubuntuforums.org/showthread.php?t=1248647

I plans to add some doc on menu config soon.

-- 
Bean

My repository: https://launchpad.net/burg


