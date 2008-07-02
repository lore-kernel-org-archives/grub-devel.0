Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KE3FQ-0000td-JR
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 10:23:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KE3FP-0000su-Ag
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:23:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KE3FO-0000sV-CI
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:23:50 -0400
Received: from [199.232.76.173] (port=57710 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KE3FO-0000sR-75
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:23:50 -0400
Received: from aybabtu.com ([69.60.117.155]:43182)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KE3FN-00084k-FS
	for grub-devel@gnu.org; Wed, 02 Jul 2008 10:23:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KE3BO-0008HZ-CE
	for grub-devel@gnu.org; Wed, 02 Jul 2008 16:19:45 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KE3EL-0005ew-GP
	for grub-devel@gnu.org; Wed, 02 Jul 2008 16:22:45 +0200
Date: Wed, 2 Jul 2008 16:22:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080702142245.GA21064@thorin>
References: <20080629211957.GD24784@thorin>
	<1214794971.9353.32.camel@localhost>
	<4868C017.8040004@isaac.cedarswampstudios.org>
	<1214827937.9353.43.camel@localhost>
	<ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<20080701160827.GF6985@thorin> <1214929545.13432.19.camel@dv>
	<1214937759.9353.64.camel@localhost>
	<20080701204816.GA31206@thorin>
	<1214954927.9353.91.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1214954927.9353.91.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Wed, 02 Jul 2008 14:23:51 -0000

On Wed, Jul 02, 2008 at 01:28:47AM +0200, Javier Martín wrote:
> > A --ignore-incompatible flag doesn't sound like a nice thing to do;  it means
> > we're passing our own problem to the user instead of solving it.
> We don't have any "problem" to pass to users: ext4 is not supported

We don't have an urge to support ext4, but that doesn't mean we shouldn't
consider it a problem.

I think adding an interface for the user to choose in which way to deal with
our limitations is a nasty thing.  I strongly object to that.

> and
> thus we do the Right Thing (tm) in patching our ext2 driver so that it
> won't try to read a filesystem it cannot.

That makes sense, with some caveats (see below).

> However, given Pavel's and
> others' objections, I suggested the addition of an user override to it.
> Thus, the user will have to knowingly force the system to interpret the
> filesystem with its current code, and accept any failures he might get,
> instead of the current behaviour of having the FS mounted automatically
> without checking incompatibilities (and then getting the errors anyway).

I don't think this is necessary.  First, let's take for granted that our code
is in every situation smart enough not to crash when a filesystem isn't
readable (this should always be the case, since we might occasionaly be asked
to read corrupt filesystems).  Then, what do flags mean?

If a flag means "GRUB won't be able to access this filesystem at all", we could
explicitly refuse to probe it, but then again our code must be graceful enough
to cope with it without crashing anyway (see above), so maybe it's not worth to
(depends on the time/size trade-off).

If a flag means "access to the filesystem isn't deterministic, and grub-probe
might be able to do things that real GRUB won't", then we're in a situation in
which we'd like grub-probe to be conservative _but_ real GRUB to be
best-effort.  I think this means an internal switch to tell fs probes whether
to be conservative or not.  We could even use #ifdef GRUB_UTIL so the flag
checking stuff doesn't make real GRUB fatter.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


