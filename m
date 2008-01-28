Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJPrs-0003LJ-4g
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 04:01:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJPrq-0003Kv-7l
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:01:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJPrn-0003Jx-OA
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:01:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJPrn-0003Ju-IP
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:01:23 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJPrn-0001rK-25
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:01:23 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJPrl-0007L8-B8; Mon, 28 Jan 2008 10:01:22 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJPq8-0003YM-Mw; Mon, 28 Jan 2008 09:59:40 +0100
Date: Mon, 28 Jan 2008 09:59:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128085940.GB13368@thorin>
References: <20080127091257.GB13434@thorin> <87myqqxrgl.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="HlL+5n6rz5pIUxbD"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87myqqxrgl.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: devel@lists.laptop.org
Subject: Re: status of GRUB on XO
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
X-List-Received-Date: Mon, 28 Jan 2008 09:01:26 -0000


--HlL+5n6rz5pIUxbD
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Jan 28, 2008 at 09:52:10AM +0100, Marco Gerards wrote:
> >
> >   - Missing some parts of AT keyboard driver (arrows don't work).
> 
> Is this a general issue with your driver?  For arrow keys you need to
> process multiple scancodes, IIRC.

Yes.  Other keys that are composed in the same way aren't captured either.
Should be trivial to fix but I haven't had time so far :-/

> >   - Can only access SD cards (via OFW callbacks), in any of the filesystems
> >     supported by GRUB.  Accessing the NAND or USB drives will require adding
> >     new drivers (I expect the latter will come soon, since it is also needed
> >     on i386-pc).
> 
> What kind of interface does the NAND drive have?  ATA? ;-)

No way, there's no room for legacy cruft in such a small laptop ;-)

> >   - Supports serial terminal (I couldn't try this on real hardware, but I
> >     assume it works).
> 
> So this is not an issue now?

Real hardware has a serial port, but only if you have an adaptor (which I
don't).

> >   - Loader only supports Multiboot2 images for now.
> 
> There are multiboot kernels already? :-)

I wrote two of them, hang.S and crash.S.  They aren't very useful but serve as
testcase most of the time.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)

--HlL+5n6rz5pIUxbD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="hang.S"

/* Trivial multiboot2 program.

   gcc -fno-builtin -nostdinc -m32 -nostdlib -Wl,-N -Wl,-Ttext -Wl,0x100000 -o hang hang.S
*/

	.file	"startup.S"
	.text
	.globl	_start

_start:
	jmp _start

	.long	0xe85250d6
	.long	0
	.long	-0xe85250d6

--HlL+5n6rz5pIUxbD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="crash.S"

/* Trivial multiboot2 program.

   gcc -fno-builtin -nostdinc -m32 -nostdlib -Wl,-N -Wl,-Ttext -Wl,0x100000 -o crash crash.S
*/

	.file	"startup.S"
	.text
	.globl	_start

_start:
	.long	0xe85250d6
	.long	0
	.long	-0xe85250d6

--HlL+5n6rz5pIUxbD--


