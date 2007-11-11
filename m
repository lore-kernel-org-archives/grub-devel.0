Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IrDuH-0001qf-4R
	for mharc-grub-devel@gnu.org; Sun, 11 Nov 2007 09:35:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IrDuE-0001qJ-N0
	for grub-devel@gnu.org; Sun, 11 Nov 2007 09:35:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IrDuD-0001pt-UC
	for grub-devel@gnu.org; Sun, 11 Nov 2007 09:35:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IrDuD-0001pp-Nj
	for grub-devel@gnu.org; Sun, 11 Nov 2007 09:35:21 -0500
Received: from wr-out-0506.google.com ([64.233.184.229])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1IrDuD-0007hR-8L
	for grub-devel@gnu.org; Sun, 11 Nov 2007 09:35:21 -0500
Received: by wr-out-0506.google.com with SMTP id 50so472448wra
	for <grub-devel@gnu.org>; Sun, 11 Nov 2007 06:35:20 -0800 (PST)
Received: by 10.70.19.20 with SMTP id 20mr4856964wxs.1194785241277;
	Sun, 11 Nov 2007 04:47:21 -0800 (PST)
Received: by 10.90.120.7 with HTTP; Sun, 11 Nov 2007 04:47:21 -0800 (PST)
Message-ID: <460f92b70711110447i6f43d50n5176bbc92d08c601@mail.gmail.com>
Date: Sun, 11 Nov 2007 14:47:21 +0200
From: UrJiZ <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <871waygjee.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <460f92b70711060924qa5c9ea2tdb9c5a8240f64ba1@mail.gmail.com>
	<20071107202443.GD10337@thorin>
	<460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
	<20071108211930.GA4405@thorin> <871waygjee.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: grub-setup: error: Non-sector-aligned data is found in the core
	file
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
X-List-Received-Date: Sun, 11 Nov 2007 14:35:23 -0000

On Nov 10, 2007 6:22 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Robert Millan <rmh@aybabtu.com> writes:
>
> > On Thu, Nov 08, 2007 at 02:36:28PM +0200, UrJiZ wrote:
> >> On 11/7/07, Robert Millan <rmh@aybabtu.com> wrote:
> >> <snip>
> >> > For building a floppy use grub-mkrescue instead.
> >> >
> >>
> >> Used ./grub-mkrescue, but it:
> >> a) seems not to create a filesystem on the disk image (how can i put
> >> grub.cfg on the disk?)
> >
> > I was thinking we could have some way to embed filesystems in a GRUB image
> > (we might need this for LinuxBIOS port).
>
> We could just add files using grub-mkimage.  If a file isn't a module,
> it won't be loaded but accessible.  We can use (host) or so for
> this...
>

I just had the first success of loading grub from an Option ROM in
qemu. I modified ROMOS code mostly just removing the disk emulation
system and making it a simple core.img loader (the loading is a memory
copy + setting dl to what the user has defined +  jmp 0:8200h). I can
post this code if someone is interested. It is written in assembler,
x86 intel syntax, compiled using nasm and at the moment the rom
checksum fixing is done by the same dos tool(romchk.exe) as for romos,
i ran this with dosbox.

Now i have both biosdisk and ata modules in the core, and the
dl-register-based rootdisk detection just uses fd if dl < 80h or hd if
dl > 80h. Having the possibility of selecting an ata drive via some
special value of dl would be great, i was thinking of F0h = ata0 ...
FFh = ata15 (although ata15 is not yet possible, but maybe possible in
future).

Also, I'm not sure of this, but it seems that the ata driver blocks
out the hd*-devices and i understand this, but it also blocks
fd*-devices and this is something i don't really understand, I'd
really like to access both cdrom's and floppy disks.

And for the including of files in core.img, all i really need is a way
to include grub.cfg in there so that my ROM grub can display a menu
even without a root disk. I would be willing to attempt to work on
this, but i'd like to hear some suggestions/specification of how it
should be done (eq in what layer of grub, whether to have only
grub.cfg possible or to be able to have an entire filesystem (will
propably take more time for me), etc..).

-- 
urjaman


