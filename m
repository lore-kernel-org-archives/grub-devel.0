Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jl0b5-0003u9-Hl
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 07:42:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jl0b4-0003tT-8K
	for grub-devel@gnu.org; Sun, 13 Apr 2008 07:42:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jl0b0-0003sR-Kj
	for grub-devel@gnu.org; Sun, 13 Apr 2008 07:42:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jl0b0-0003sO-HE
	for grub-devel@gnu.org; Sun, 13 Apr 2008 07:42:06 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jl0b0-0004rm-90
	for grub-devel@gnu.org; Sun, 13 Apr 2008 07:42:06 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jl0ay-0006MX-PX
	for grub-devel@gnu.org; Sun, 13 Apr 2008 13:42:05 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jl0ae-0005ia-Li
	for grub-devel@gnu.org; Sun, 13 Apr 2008 13:41:44 +0200
Date: Sun, 13 Apr 2008 13:41:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080413114144.GD20737@thorin>
References: <ca0f59980803271623tb985e85te296e26072ffd975@mail.gmail.com>
	<ca0f59980803311247o4e83e097yce3017f9cc9bd7d6@mail.gmail.com>
	<ca0f59980804030819p431d78dfo9411af0646563310@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980804030819p431d78dfo9411af0646563310@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Linux loader for OLPC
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
X-List-Received-Date: Sun, 13 Apr 2008 11:42:10 -0000

On Thu, Apr 03, 2008 at 11:19:32PM +0800, Bean wrote:
> Hi,
> 
> The new patch add support for the nand flash device in OLPC. However,
> the flash use jffs2 file system, so you can't list file in it yet, but
> you can dump the disk with hexdump.
> 
> This patch also include an improvement for hexdump that would allow it
> to dump device as well as file, for example:
> 
> hexdump (nand)

I'm surprised that the nand works via ieee1275 calls.  See my comment in
cmain.c:

  if (is_olpc)
    {
      /* OLPC / XO laptops have three kinds of storage devices:

         - NAND flash.  These are accessible via OFW callbacks, but:
           - Follow strange semantics, imposed by hardware constraints.
           - Its ABI is undocumented, and not stable.
           They lack "device_type" property, which conveniently makes GRUB
           skip them.

         - USB drives.  Not accessible, because OFW shuts down the controller
           in order to prevent collisions with applications accessing it
           directly.  Even worse, attempts to access it will NOT return
           control to the caller, so we have to avoid probing them.

         - SD cards.  These work fine.

         To avoid brekage, we only need to skip USB probing.  However,
         since detecting SD cards is more reliable, we do that instead.
      */

      grub_ieee1275_set_flag (GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY);
    }

but your patch doesn't seem to disable the GRUB_IEEE1275_FLAG_OFDISK_SDCARD_ONLY
hack.

Also, I'm not sure how stable this will be.  Perhaps it breaks in the future
with firmware updates :-(

> I also add a new function grub_getcrc32 in kern/misc.c, this function
> is useful in many places, for example, jffs2 use it to verify data. A
> new command crc is also included that would allow user to calculate
> the crc checksum of file.

That sounds very useful.  But I'm not sure if it's a good idea to put it in
kernel.  Perhaps a "crypt" module would be better?  (so that we can add more
crypto-related functions when we support LUKS, etc).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


