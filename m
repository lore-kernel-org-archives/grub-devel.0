Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GqYWa-0003Vq-5n
	for mharc-grub-devel@gnu.org; Sat, 02 Dec 2006 12:19:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GqYWX-0003SA-A9
	for grub-devel@gnu.org; Sat, 02 Dec 2006 12:19:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GqYWW-0003Qm-0Y
	for grub-devel@gnu.org; Sat, 02 Dec 2006 12:19:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GqYWV-0003Qb-So
	for grub-devel@gnu.org; Sat, 02 Dec 2006 12:19:35 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GqYWV-00084V-6E
	for grub-devel@gnu.org; Sat, 02 Dec 2006 12:19:35 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DCE063CD0B83A
	for <grub-devel@gnu.org>; Sat,  2 Dec 2006 21:12:20 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id B5E2F3CD0B839
	for <grub-devel@gnu.org>; Sat,  2 Dec 2006 21:12:20 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 2 Dec 2006 18:19:33 +0100
User-Agent: KMail/1.8.2
References: <1163545104.12931.49.camel@basalt>
	<200611152142.16440.okuji@enbug.org> <87bqmm2s1k.fsf@xs4all.nl>
In-Reply-To: <87bqmm2s1k.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612021819.33479.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.137335, version=0.17.2
Subject: Re: multiboot2: make multiboot header optional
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
X-List-Received-Date: Sat, 02 Dec 2006 17:19:37 -0000

On Saturday 02 December 2006 17:15, Marco Gerards wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > On Wednesday 15 November 2006 19:42, Hollis Blanchard wrote:
> >> > If the operating system kernel is stupid enough to require as special
> >> > video mode the user should be aware of that and setup the bootloader
> >> > so that it is in that mode before the kernel is started.
> >>
> >> The only information in the multiboot header is a) the load addresses
> >> for a.out and "other" formats, and b) the VGA info.
> >>
> >> We could certainly drop the VGA info.
> >
> > No. The problem is that a kernel cannot initialize VESA in protected mode
> > in some BIOSes. If you need more info, please dig into the archive of
> > bug-grub.
>
> Right, but now the kernel tells the user while video mode to use.  So
> either it is hardcoded in the kernel, or the user has to change the
> kernel to change video modes.  I think this is weird and this was
> never implemented this way.
>
> What I prefer is making it possible for the user to select the video
> mode.  In that case the kernel will become a bit more complex, because
> it has to deal with more situations, but I do not really see this as a
> problem.

Please read the spec carefully. It only specifies what an OS image prefers. 
Since this is a spec, it does not define what happens when the user specifies 
something else in a config file or interactively, but it recommends 
overriding the preference by the user's input.

Why this is useful has been discussed in bug-grub a long, long time ago, and 
I'm not willing to repeat the same discussion again. So, if you don't agree, 
first dig into the archive. If you think it's too boring, just trust me.

Okuji


