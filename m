Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNCNL-0003So-FH
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNCNI-0003Pr-4U
	for grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNCNE-0003MZ-TT
	for grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:46 -0400
Received: from [199.232.76.173] (port=40067 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNCNE-0003MC-Fa
	for grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:44 -0400
Received: from mx20.gnu.org ([199.232.41.8]:63436)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KNCNE-0008JP-9k
	for grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:44 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1KNCND-0003Gj-7k
	for grub-devel@gnu.org; Sun, 27 Jul 2008 15:57:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KNB2D-0002YS-Nh
	for grub-devel@gnu.org; Sun, 27 Jul 2008 20:31:58 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KNB7h-0004LZ-68
	for grub-devel@gnu.org; Sun, 27 Jul 2008 20:37:37 +0200
Date: Sun, 27 Jul 2008 20:37:37 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080727183737.GB16393@thorin>
References: <20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
	<3FA357AE49694559941A663191155DE2@fz>
	<5A50C2D990914B3F8A73A02D520E8DED@fz>
	<1216918145.22586.14.camel@dv> <20080725210840.GA19505@thorin>
	<1217022420.3957.3.camel@dv> <20080725221050.GA31179@thorin>
	<1217034532.6376.13.camel@dv> <20080727121914.GA11242@thorin>
	<1217176183.4029.20.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1217176183.4029.20.camel@ct>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] use UUIDs for cross-disk installs (Re: Issue with boot
	!= root and chainloading)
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
X-List-Received-Date: Sun, 27 Jul 2008 19:57:48 -0000

On Sun, Jul 27, 2008 at 12:29:43PM -0400, Pavel Roskin wrote:
> On Sun, 2008-07-27 at 14:19 +0200, Robert Millan wrote:
> 
> > > We could also use UUID for single-drive installs and fallback to the
> > > partition prefix only if UUID is unsupported or the user requests not to
> > > use UUID.  Then it won't be a big deal if we hardcode the drive.
> > 
> > Based on the rest of your mail I assume the goal you're pursuing here is
> > deleting make_install_device().  The problem I see is that if you fallback
> > when UUIDs are unsupported, you still need to have the code to handle the
> > fallback case, even if it's rarely used.
> 
> You are right, I'm thinking how to get rid of make_install_device().  It
> looks wrong to me that we are converting binary data to text, which will
> be parsed back to the binary data.  If we want to keep the GRUB core
> aware of the textual device names, we should try to avoid the
> binary-to-text conversion.
> 
> But it turns out that the binary format can represent something that the
> text format cannot, namely "partition N on the current drive".  I think
> it's an omission, since we have representation for files on the current
> partition (the drive and partition part is omitted).

Perhaps we are over-engineering a bit here.  In the long run, maybe it makes
more sense to always use UUIDs and drop the make_install_device() complexity.

This is AFAICS the only way we can use our own disk drivers.  If we were to
use e.g. ata.mod in the core image, we'd have no way to tell what BIOS (or
EFI, or Coreboot [1]) means by "disk 1".

[1] but of course, Coreboot doesn't even bother about disks.  The Coreboot
    use case is interesting though, because using your own driver is the only
    option.

> I'm thinking of implementing grub-install for PowerPC.

Did you notice util/ieee1275/grub-install.in?  :-)

> It should work
> like yaboot because that's what it will likely replace.

I'm not satisfied with the current user interface of that script, but I
couldn't think of any better way to do it back then.  If you can improve
it that'd be much welcome.

Btw, I'm currently working on adding --prefix / uuid support to our
ieee1275 ports.  I'll send a patch RSN.

> > OTOH, since UUIDs are supported in all major FSs we have, I don't think
> > it'd be such a big deal if we abort the install when they can't be probed.
> > 
> > But then, this would need to be carefuly discussed IMHO, as it's a more
> > radical change.
> 
> I'm also concerned that UUID may not be unique.  For instance, a disk
> was cloned, and a filesystem of the clone was modified without changing
> the UUID.

I think in the long term the solution to that is that cloning software
becomes UUID-aware and picks the right option between generating or copying
the UUIDs (of course, the right option could just be what the user says!
but this is outside of our scope ;-)).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


