Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPJso-0003Bt-NI
	for mharc-grub-devel@gnu.org; Fri, 10 Jul 2009 13:27:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPJsm-00039M-1g
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:27:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPJsg-00031p-Uf
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:27:35 -0400
Received: from [199.232.76.173] (port=33223 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPJsg-00031E-MI
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:27:30 -0400
Received: from aybabtu.com ([69.60.117.155]:34578)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MPJsf-0006JP-Qb
	for grub-devel@gnu.org; Fri, 10 Jul 2009 13:27:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPIo0-0001xj-8h
	for grub-devel@gnu.org; Fri, 10 Jul 2009 18:18:36 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MPJsd-0004VJ-6E
	for grub-devel@gnu.org; Fri, 10 Jul 2009 19:27:27 +0200
Date: Fri, 10 Jul 2009 19:27:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090710172727.GE17114@thorin>
References: <ca0f59980907080431v15d9e136t3c8d82f9592f1b5b@mail.gmail.com>
	<87ws6jntc3.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ws6jntc3.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [RFC] New object format for grub2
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
X-List-Received-Date: Fri, 10 Jul 2009 17:27:36 -0000

On Wed, Jul 08, 2009 at 04:27:08PM +0200, Marco Gerards wrote:
> Hi,
> 
> Bean <bean123ch@gmail.com> writes:
> 
> > Why another format ? Here are some reason:
> >
> > The current object format is ELF. Most unix based os use ELF as native
> > object format, but there are minor difference, and gcc may add extra
> > segment which is of no use for grub. Mingw/cygwin uses PE, and we need
> > to convert it to ELF. Platform like OSX also requires special
> > treatment. All these make the build system complicated, so we might
> > just use an unified format specific to grub.
> >
> > The ELF format is designed to be compatible with many system, it's
> > neither compact nor easy to parse. If we invent a new format, we
> > should make it simple.
> 
> There is another problem with this: the maintainance burden.  People
> know ELF, we have ELF and people will know ELF in the future.
> Furthermore, as far as I am concerned, GNU/Linux is our main
> platform.  I do not mind supporting windows or so and we can support
> it in a sane way, but changing our binary formats for it is one step
> too far for me...

Hi,

Even if changing our binary format were deemed a good idea, I think this
is very bad timing for changing GRUB's core in such significant ways.

Remember that the majority of GRUB users are still running GRUB Legacy,
and we've just got started in migrating them.  Ubuntu has committed to
GRUB 2, and IMO we should try to give them a stable codebase for their
release.

This sort of changes tends to cause regressions.  Notice the hiddenmenu
one, introduced with the script engine split, which is still unsolved.
Hiddenmenu is what Ubuntu is currently using with GRUB Legacy.  It's
important that we can provide them with something equivalent.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


