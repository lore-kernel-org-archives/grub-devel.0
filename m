Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqEmz-00032U-Hv
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2007 16:19:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqEmx-00032H-Pm
	for grub-devel@gnu.org; Thu, 08 Nov 2007 16:19:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqEmv-00031O-QR
	for grub-devel@gnu.org; Thu, 08 Nov 2007 16:19:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqEmv-00031H-Bv
	for grub-devel@gnu.org; Thu, 08 Nov 2007 16:19:45 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IqEmv-0001aM-5o
	for grub-devel@gnu.org; Thu, 08 Nov 2007 16:19:45 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IqEmt-0000EK-3i
	for grub-devel@gnu.org; Thu, 08 Nov 2007 22:19:43 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IqEmg-0001Db-Dz
	for grub-devel@gnu.org; Thu, 08 Nov 2007 22:19:30 +0100
Date: Thu, 8 Nov 2007 22:19:30 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071108211930.GA4405@thorin>
References: <460f92b70711060924qa5c9ea2tdb9c5a8240f64ba1@mail.gmail.com>
	<20071107202443.GD10337@thorin>
	<460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Thu, 08 Nov 2007 21:19:48 -0000

On Thu, Nov 08, 2007 at 02:36:28PM +0200, UrJiZ wrote:
> On 11/7/07, Robert Millan <rmh@aybabtu.com> wrote:
> <snip>
> > For building a floppy use grub-mkrescue instead.
> >
> 
> Used ./grub-mkrescue, but it:
> a) seems not to create a filesystem on the disk image (how can i put
> grub.cfg on the disk?)

I was thinking we could have some way to embed filesystems in a GRUB image
(we might need this for LinuxBIOS port).

> c) In the wiki method, there was the possibility of defining the root
> device(fd0 in the guide), in the final installation i might need to
> use (fd1) (bios drive 01h or "B:"), is this supported?

Never tried, but I suppose it should work.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


