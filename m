Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI3rO-0000Hc-4Y
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 10:19:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI3rK-0000Ea-R3
	for grub-devel@gnu.org; Thu, 24 Jan 2008 10:19:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI3rJ-0000DU-1B
	for grub-devel@gnu.org; Thu, 24 Jan 2008 10:19:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI3rI-0000DN-Ud
	for grub-devel@gnu.org; Thu, 24 Jan 2008 10:19:16 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JI3rI-0002DR-VG
	for grub-devel@gnu.org; Thu, 24 Jan 2008 10:19:17 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JI3qz-0007ee-68
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:19:01 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JI3of-0002eB-V9
	for grub-devel@gnu.org; Thu, 24 Jan 2008 16:16:33 +0100
Date: Thu, 24 Jan 2008 16:16:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080124151633.GA9904@thorin>
References: <20080123191449.GB15742@thorin>
	<ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
	<20080123201534.GA25534@thorin>
	<ca0f59980801231304q41a25f54q4db1bafa20a2ceab@mail.gmail.com>
	<20080123211506.GA27338@thorin>
	<ca0f59980801231940t114abdd9kbee2beb603c04e2b@mail.gmail.com>
	<20080124113244.GA2249@thorin>
	<ca0f59980801240349k355e08f7w214c6d7cc2bcf303@mail.gmail.com>
	<20080124142551.GA8248@thorin>
	<ca0f59980801240657p7500c4a2m6db97a31d4b1177f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801240657p7500c4a2m6db97a31d4b1177f@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Thu, 24 Jan 2008 15:19:19 -0000

On Thu, Jan 24, 2008 at 10:57:46PM +0800, Bean wrote:
> >
> > However, my point is more about the loadee than the loader.  We provide a
> > multiboot image, which can also be a linux image with lnxboot.img, however,
> > this image needs to be very small, because it's intended usage is with
> > grub-setup, and that is why we only put the minimal stuff in it, and compress
> > it.
> >
> > You want to add a feature that only works when you have the ability to load
> > images of an arbitrary size.  However, if we had this ability we wouldn't have
> > to compress core.img, or make it small in the first place.  We would then
> > just create core.img of an arbitrary size, and include a memdisk of an
> > arbitrary size in it.  But then we wouldn't need a feature to work around the
> > size restriction in memdisk!
> >
> > I think we need to discuss more about the situation you want to solve.  Who
> > is going to load GRUB in lnxboot form + memdisk image?  Where is it going to
> > load that from?  If GRUB can access the same media, why not use loopback
> > to add a virtual disk based on the filesystem image, instead of loading it
> > in memory?
> 
> i'm thinking about the situation where the boot media is not
> accessible, like pxe/cdrom. in this case, we can create core.img that
> contain minimum modules, and initrd that contain other modules plus
> font files and other data file. then, we can use loader like
> pxelinux/isolinux to load them at the same time.

We almost have support for cdrom already: ata.mod can access it, although it
lacks PCI support, but Marco is working on that.

As for PXE, it's a planned feature.  I'm not sure if it makes sense to add
this hack as a workaround for our lack of proper PXE support.

How useful is having this feature in the described situation?  If I'm guessing
right, what you want is to do the same pxelinux can do for you, but with the
added beauty of graphical menu or utf-8 charset support?  (I recall grub4dos
had Chinese charset support; do we have those characters in grub2's unifont?)

Marco, Okuji, what do you have to say?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


