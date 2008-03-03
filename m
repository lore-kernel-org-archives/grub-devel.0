Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWJ74-0006i6-7g
	for mharc-grub-devel@gnu.org; Mon, 03 Mar 2008 17:26:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWJ72-0006gk-2n
	for grub-devel@gnu.org; Mon, 03 Mar 2008 17:26:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWJ70-0006eW-4K
	for grub-devel@gnu.org; Mon, 03 Mar 2008 17:26:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWJ6z-0006eI-UD
	for grub-devel@gnu.org; Mon, 03 Mar 2008 17:26:21 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JWJ6z-0004cN-7O
	for grub-devel@gnu.org; Mon, 03 Mar 2008 17:26:21 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JWJ6u-0001XP-Sb
	for grub-devel@gnu.org; Mon, 03 Mar 2008 23:26:19 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JWJ4w-00024a-Gk
	for grub-devel@gnu.org; Mon, 03 Mar 2008 23:24:14 +0100
Date: Mon, 3 Mar 2008 23:24:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080303222414.GF22431@thorin>
References: <47ADDD07.3080203@t-online.de> <20080209215923.GA25086@thorin>
	<1202598270.2418.6.camel@dv> <47AEFF8C.6090505@t-online.de>
	<20080210151412.GA7404@thorin> <47B61311.90005@t-online.de>
	<20080217133107.GA15576@thorin> <47C9C512.4090009@t-online.de>
	<20080303204619.GA22431@thorin> <47CC7757.9070103@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47CC7757.9070103@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Mon, 03 Mar 2008 22:26:24 -0000

On Mon, Mar 03, 2008 at 11:10:31PM +0100, Christian Franke wrote:
> Robert Millan wrote:
> >On Sat, Mar 01, 2008 at 10:05:22PM +0100, Christian Franke wrote:
> >  
> >...
> >>--- grub2.orig/util/i386/pc/grub-mkrescue.in	2008-02-09 
> >>14:02:56.057039500 +0100
> >>+++ grub2/util/i386/pc/grub-mkrescue.in	2008-03-01 
> >>21:52:23.493466900 +0100
> >>@@ -46,6 +46,7 @@
> >>   --pkglibdir=DIR         use images from directory DIR instead of 
> >>   ${pkglibdir}
> >>   --grub-mkimage=FILE     use FILE as grub-mkimage
> >>   --image-type=TYPE       select floppy or cdrom (default)
> >>+  --emulation=TYPE        select boot emulation type floppy or none 
> >>(default)
> >>    
> >
> >Uhm maybe it'd be better to mention what the emulation is for.  As it is, 
> >user
> >might wonder what is the appropiate --emulation value for 
> >--image-type=floppy,
> >or even why --emulation=floppy doesn't produce floppy images.
> >
> >What do you think?
> >
> >  
> 
> OK, e.g.
> 
> . --emulation=TYPE        select El Torito boot emulation type floppy
> .                         or none (default) (cdrom only)
> 
> 
> Or with the help syntax used by the grub binaries:
> 
> . --emulation=(floppy|none) select El Torito boot emulation type (cdrom 
> only)
> .                           [default=none]

I don't mind either way.  Anyone else does?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


