Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYx3U-0004UC-MP
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYx3S-0004U6-Ot
	for grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYx3N-0004Ts-Cy
	for grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:25 -0400
Received: from [199.232.76.173] (port=58161 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYx3N-0004Tp-8c
	for grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:21 -0400
Received: from mx20.gnu.org ([199.232.41.8]:40226)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1MYx3M-0001Ug-QF
	for grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:20 -0400
Received: from moutng.kundenserver.de ([212.227.17.10])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MYx3M-0007TG-0y
	for grub-devel@gnu.org; Thu, 06 Aug 2009 03:06:20 -0400
Received: from [85.180.12.79] (e180012079.adsl.alicedsl.de [85.180.12.79])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MYx3H3nY0-000og6; Thu, 06 Aug 2009 09:06:16 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1249065038.3635.15.camel@fz.local>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
	<ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
	<ca0f59980907280657n7d7dc65ay50b98595be9ace8@mail.gmail.com>
	<ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
	<1249015273.6669.23.camel@ct>
	<ca0f59980907310728r554876e1u4a72236f3b060b58@mail.gmail.com>
	<1249065038.3635.15.camel@fz.local>
Content-Type: text/plain
Date: Thu, 06 Aug 2009 09:07:14 +0200
Message-Id: <1249542434.3663.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18lcXcaUOckJkyt2MWd0vQ17LvFOvOKcawOsij
	8t7Px3fjCvY8DTW2zDLMxTbMiOcz2s9rMWWIL24Pb9jdrH/nkG
	PHvOM4wvN3w/9CocLkFe2lkfeyps095
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Thu, 06 Aug 2009 07:06:26 -0000

Am Freitag, den 31.07.2009, 20:30 +0200 schrieb Felix Zielcke:
> Am Freitag, den 31.07.2009, 22:28 +0800 schrieb Bean:
> > Hi,
> > 
> > Committed, grub-probe now now uses space as separator instead of newline.
> > 
> 
> grub-mkconfig is still broken with it even though you use now spaces
> instead of newlines.
> insmod doestn't support multiple modules at once.
> 

I just fixed it now. Now grub-mkconfig prints multiple insmod lines for
them.

-- 
Felix Zielcke
Proud Debian Maintainer



