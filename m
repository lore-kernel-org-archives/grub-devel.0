Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBs9v-0005sQ-Vr
	for mharc-grub-devel@gnu.org; Thu, 26 Jun 2008 10:09:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBs9t-0005rB-CQ
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:09:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBs9r-0005qh-Ut
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:09:09 -0400
Received: from [199.232.76.173] (port=43816 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBs9r-0005qd-RV
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:09:07 -0400
Received: from aybabtu.com ([69.60.117.155]:35416)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KBs9q-0006To-W3
	for grub-devel@gnu.org; Thu, 26 Jun 2008 10:09:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KBs6e-0002Hh-Ds
	for grub-devel@gnu.org; Thu, 26 Jun 2008 16:05:48 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KBs9M-00020Y-8n
	for grub-devel@gnu.org; Thu, 26 Jun 2008 16:08:36 +0200
Date: Thu, 26 Jun 2008 16:08:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080626140836.GB7511@thorin>
References: <20080619133147.GA5018@thorin>
	<485AA89A.5030404@isaac.cedarswampstudios.org>
	<20080621141907.GC24465@thorin>
	<1214058907.10018.39.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1214058907.10018.39.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a counter in grub_dprintf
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
X-List-Received-Date: Thu, 26 Jun 2008 14:09:09 -0000

On Sat, Jun 21, 2008 at 04:35:07PM +0200, Javier Martín wrote:
> 
> Why not modify the build system to create _two_ instances of kernel.img,
> one with and another without debugging? grub_mkimage would create the
> normal, smaller core.img (without dprintf) for installing and embedding;
> and store a core_dbg.img in the /boot/grub folder,

This breaks the design and forces grub-mkimage to have:

  a) knowledge about GRUB paths

  b) requirement for root perms

instead of just being an utility to generate images.  I don't think it's
a good idea.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


