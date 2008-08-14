Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTh2x-0004x8-CY
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 13:55:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTh2v-0004wv-Dv
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:55:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTh2t-0004wh-Su
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:55:37 -0400
Received: from [199.232.76.173] (port=35371 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTh2t-0004we-MO
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:55:35 -0400
Received: from aybabtu.com ([69.60.117.155]:51577)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KTh2t-0003RL-Bu
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:55:35 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KTgud-0001HI-CW
	for grub-devel@gnu.org; Thu, 14 Aug 2008 19:47:04 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KTh1b-0004fT-Gh
	for grub-devel@gnu.org; Thu, 14 Aug 2008 19:54:15 +0200
Date: Thu, 14 Aug 2008 19:54:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080814175415.GA5614@thorin>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r68syqeo.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 14 Aug 2008 17:55:38 -0000

On Thu, Aug 14, 2008 at 10:03:27AM +0200, Marco Gerards wrote:
> >> Well, ok.  So thus we are indeed fixing a problem in Lenny inside
> >> GRUB?  On IRC someone said this was *not* the case.  I am very
> >> confused...
> >
> > Yeah sorry it is very confusing.
> > I want (wanted ?) to have that problem _for_ lenny fixed.
> 
> And I do not want to compromise the code quality because of a release
> schedule ;-)

Would all of you please stop talking about debian and lenny?  This is about
a bug in GRUB. :-/

The only thing I said, is that it is easier for us (debian) if the bug is
fixed before Bean's RAID refactoring.  But the problem will still be there
after that is merged.

Anyway, please let's not waste time in this discussion.  It's only a matter
on which patch goes first.  If Bean wants to checkin his code first, then
it just means we'll need to adjust the raid.c part a bit, and that's all.

--
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


