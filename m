Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTb7U-0004tj-08
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 08:40:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTb7R-0004ss-6m
	for grub-devel@gnu.org; Wed, 22 Jul 2009 08:40:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTb7N-0004rO-74
	for grub-devel@gnu.org; Wed, 22 Jul 2009 08:40:24 -0400
Received: from [199.232.76.173] (port=59759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTb7M-0004rL-Mc
	for grub-devel@gnu.org; Wed, 22 Jul 2009 08:40:20 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:52255)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MTb7L-0000ra-V3
	for grub-devel@gnu.org; Wed, 22 Jul 2009 08:40:20 -0400
Received: from [85.180.36.146] (e180036146.adsl.alicedsl.de [85.180.36.146])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MTb7I3pJ8-000Z7S; Wed, 22 Jul 2009 14:40:17 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1241339354.3750.8.camel@fz.local>
References: <1232851143.23773.13.camel@localhost>
	<49DFD57E.9040905@gmail.com>  <200904111909.48927.okuji@enbug.org>
	<1241339354.3750.8.camel@fz.local>
Content-Type: text/plain
Date: Wed, 22 Jul 2009 14:41:02 +0200
Message-Id: <1248266462.3517.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+HJqaqWwr7b0Tv4Bv/iWeymEFkyzWlzzTcQFK
	etRVfcxf41p9ctfu3JmwKvbmx+BXO6lk/AqQEIr+/UEapN4lv0
	VP9MB8/AkGuZmoAzvxZAp1oWAvadP5n
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Build system improvement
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
X-List-Received-Date: Wed, 22 Jul 2009 12:40:26 -0000

Am Sonntag, den 03.05.2009, 10:29 +0200 schrieb Felix Zielcke:
> Am Samstag, den 11.04.2009, 19:09 +0900 schrieb Yoshinori K. Okuji:
> > On Saturday 11 April 2009 08:25:50 phcoder wrote:
> > > I don't see any stoppers to merge this patch
> > 
> > Personally, I don't like this so much. Is it so useful?
> > 
> 
> Okuji can we please have this?
> Robert brought up again to use -Werror in the `Code quality' topic [0]
> and as a start it would be very useful to make the warnings more visible
> by default.
> 
> [0] http://lists.gnu.org/archive/html/grub-devel/2009-05/msg00009.html

So what's now with it?
Marco can you at least say something about it?
It would be very nice if the warnings would be more visible by default.
Probable we can't ever use -Werror because different compilers produce
different warnings etc.
For example gentoo's gcc with his trampoline patch.

-- 
Felix Zielcke



