Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTXq0-0006Cd-Pi
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 04:05:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTXpz-0006C5-CN
	for grub-devel@gnu.org; Thu, 14 Aug 2008 04:05:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTXpx-0006Ba-Pc
	for grub-devel@gnu.org; Thu, 14 Aug 2008 04:05:39 -0400
Received: from [199.232.76.173] (port=57199 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTXpx-0006BV-Ky
	for grub-devel@gnu.org; Thu, 14 Aug 2008 04:05:37 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:59397)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KTXpx-0008Ip-3O
	for grub-devel@gnu.org; Thu, 14 Aug 2008 04:05:37 -0400
Received: from [85.180.42.216] (e180042216.adsl.alicedsl.de [85.180.42.216])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KTXpv1dvV-0006nt; Thu, 14 Aug 2008 10:05:35 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87r68syqeo.fsf@xs4all.nl>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local>  <87r68syqeo.fsf@xs4all.nl>
Content-Type: text/plain
Date: Thu, 14 Aug 2008 10:05:41 +0200
Message-Id: <1218701141.4065.31.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+c0GJOFyaxVDGXitNo9SJCAH/J47JrylIpa1V
	P1CePxfRGij8dusX0z8F4lgypziFqJ3AzFNIlFjssFW6VhnWWG
	nK5AcN19bzzk2BnT3NFS5cDwo9Y+D5F
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Thu, 14 Aug 2008 08:05:39 -0000

Am Donnerstag, den 14.08.2008, 10:03 +0200 schrieb Marco Gerards:
> Felix Zielcke <fzielcke@z-51.de> writes:
> 
> > Am Donnerstag, den 14.08.2008, 09:07 +0200 schrieb Marco Gerards:
> >
> > Honourly I want that whole topic discussed with everyone who is
> > subscribed here and not just with you Marco, but it's very kind that at
> > least you reply :)
> 
> Hey, at least you get a reply.  I can't say the same about many topics
> I start :P

Yep, that's why I said that this is very kind of you :)
But at least Robert and Bean should say something about that.
Bean is rewritting the whole RAID code anyway and Robert has at least to
decide if this could go into lenny or not

> > Yeah sorry it is very confusing.
> > I want (wanted ?) to have that problem _for_ lenny fixed.
> 
> And I do not want to compromise the code quality because of a release
> schedule ;-)
> 

Yep right Robert just wanted to have it reviewed by you which i can
totally understand.
Maybe I should say that we even have to stay with SVN 2008-07-24 i.e. no
new upstream versions during the freeze.
It doestn't get automatically to lenny if this is now commited
upstream :(



