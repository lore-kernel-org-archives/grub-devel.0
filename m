Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MFs4b-0005dc-5v
	for mharc-grub-devel@gnu.org; Sun, 14 Jun 2009 11:56:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MFs4Z-0005dH-By
	for grub-devel@gnu.org; Sun, 14 Jun 2009 11:56:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MFs4V-0005cr-Vy
	for grub-devel@gnu.org; Sun, 14 Jun 2009 11:56:43 -0400
Received: from [199.232.76.173] (port=56797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MFs4V-0005co-QU
	for grub-devel@gnu.org; Sun, 14 Jun 2009 11:56:39 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:63737)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MFs4V-0001XZ-6N
	for grub-devel@gnu.org; Sun, 14 Jun 2009 11:56:39 -0400
Received: from [85.180.46.131] (e180046131.adsl.alicedsl.de [85.180.46.131])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MFs4T0cOn-000d7v; Sun, 14 Jun 2009 17:56:37 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090614210910.548f1e13@debian>
References: <20090614210910.548f1e13@debian>
Content-Type: text/plain
Date: Sun, 14 Jun 2009 17:56:36 +0200
Message-Id: <1244994996.3492.16.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19+q2m8G7fyLkwvUEwafGDPC6TO3Ncm+6JN4T7
	Cp3T5NQYFp+6EknzTYAtFCjJPyx9cj96zMBHcDZVd84opv+/WG
	fAW/d9u0hUohFWoXdWwDvF2VR64Juos
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: what is the present stage of grub2 ?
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
X-List-Received-Date: Sun, 14 Jun 2009 15:56:43 -0000

Am Sonntag, den 14.06.2009, 21:09 +0530 schrieb J. Bakshi:
> Hello List,
> 
> What is the present stage of grub2 ? Is it still in the development stage as stated in the official site ?

I recently brought the homepage up here, but nobody really cared, though
I forgot to mention this sentence in my mail, i.e. that it's still in
development.
Anyway if you use SVN trunk then it should be working fine for you.
Password and savedefault are AFAIK the only missing features from
grub-legacy.
grub2 is still actively developed but not more in development like the
homepage says.
IMO it can be used by more people.

> I am also interested to know about the graphics. I have seen google summer code project regarding the graphical part. Is it now included in the grub2 or is it simply possible to have the graphical part workable ?

No it isn't yet included.
I don't know in which state Colin's bazaar branch is.
For now you have to get his stuff yourself from his page
http://grub.gibibit.com/
-- 
Felix Zielcke



