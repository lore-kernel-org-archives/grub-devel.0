Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6n4L-0003Si-Cn
	for mharc-grub-devel@gnu.org; Mon, 24 Dec 2007 08:10:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6n4J-0003Q2-0s
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:10:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6n4H-0003Ny-F4
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:10:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6n4H-0003No-5e
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:10:05 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J6n4G-0002LS-QK
	for grub-devel@gnu.org; Mon, 24 Dec 2007 08:10:04 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J6n4E-0003zr-FH
	for grub-devel@gnu.org; Mon, 24 Dec 2007 14:10:04 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J6n3t-0006AS-HJ
	for grub-devel@gnu.org; Mon, 24 Dec 2007 14:09:41 +0100
Date: Mon, 24 Dec 2007 14:09:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071224130941.GB23228@thorin>
References: <20071216153046.GA11912@thorin> <87prx5nwd5.fsf@xs4all.nl>
	<1197915991.2541.3.camel@dv> <20071220173607.GA20508@thorin>
	<8763ysyoyf.fsf@xs4all.nl> <20071221180405.GA14997@thorin>
	<20071221205431.GA31264@thorin>
	<ca0f59980712212028q7718e771y2ca2057c03bfdec8@mail.gmail.com>
	<20071222121827.GA27503@thorin>
	<ca0f59980712240029x20c6430dq9af0617064ecc912@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980712240029x20c6430dq9af0617064ecc912@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: embedding filesystems in core image (Re: moving ata
	initialisation to a command)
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
X-List-Received-Date: Mon, 24 Dec 2007 13:10:07 -0000

On Mon, Dec 24, 2007 at 04:29:19PM +0800, Bean wrote:
> On Dec 22, 2007 8:18 PM, Robert Millan <rmh@aybabtu.com> wrote:
> >
> > Here's a new patch, with some cleanup.  The main difference is that memdisk.c
> > doesn't include any arch-specific code.
> >
> > I've spotted a memory management problem.  The memdisk image, at the location
> > that it's usually uncompressed, tends to collide with the payload loading
> > region (grub_os_area_{addr,size}).
> >
> > I'm not sure what would be a good solution to this.  Perhaps we could copy it
> > to dynamic memory in grub_memdisk_init() ?  However, if user plays with payload
> > images without booting them, and then loads memdisk.mod manually, things could
> > break.
> >
> > Although, embedding a memdisk image without embedding memdisk.mod is kind of
> > silly;  perhaps grub-mkimage shouldn't allow it.
> >
> > What do you think?
> 
>  I think you can copy the memdisk to the end of memory, and in
> grub_machine_init, make sure to exclude this area:
> 
> 	grub_mm_init_region ((void *) (grub_os_area_addr + grub_os_area_size),
> 			     quarter);
> 
> ->
> 
> 	grub_mm_init_region ((void *) (grub_os_area_addr + grub_os_area_size),
> 			     quarter - memdisk_size);

I was thinking in moving it to malloc'ed memory, which has the advantage that
you no longer need to remember a particular region is hardcoded for memdisk
(also, it hinders portability on platforms where top of memory is reserved).

but this doesn't solve the problem about its original region being corrupted
(by payload loaders) before we have a chance to copy it.

> I also recommend to add a variable grub_memdisk_image_base in
> startup.S, normally, this value will be zero,

That's in my patch already.  Or did you mean something else?

> but loader like
> lnxboot.S can set it to the address of the external initrd image.

Sounds consistent with what lnxboot does, although I'm not sure how useful
it'd be.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


