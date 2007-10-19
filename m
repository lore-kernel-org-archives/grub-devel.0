Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IiyR5-0008N2-1w
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2007 16:27:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IiyR3-0008Ms-8I
	for grub-devel@gnu.org; Fri, 19 Oct 2007 16:27:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IiyR1-0008MY-2R
	for grub-devel@gnu.org; Fri, 19 Oct 2007 16:27:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IiyR0-0008MV-Sj
	for grub-devel@gnu.org; Fri, 19 Oct 2007 16:27:06 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IiyR0-0003n6-He
	for grub-devel@gnu.org; Fri, 19 Oct 2007 16:27:06 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IiyQx-0006Oc-BB
	for grub-devel@gnu.org; Fri, 19 Oct 2007 22:27:05 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IiyQS-0003K0-EW
	for grub-devel@gnu.org; Fri, 19 Oct 2007 22:26:32 +0200
Date: Fri, 19 Oct 2007 22:26:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071019202632.GA12345@thorin>
References: <20071017084431.GA17289@thorin> <471651D2.3010600@nic.fi>
	<20071017194526.GA23951@thorin> <47177489.3060607@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47177489.3060607@nic.fi>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] split i386-generic part of i386/pc/loader.h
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
X-List-Received-Date: Fri, 19 Oct 2007 20:27:09 -0000

On Thu, Oct 18, 2007 at 05:58:17PM +0300, Vesa Jääskeläinen wrote:
> 
> If this is some new arch that will be supported on i386 then I would
> suggest i386/linuxbios/.

AFAICT, the declarations that I moved are not LinuxBIOS-specific in nature.
Sure, EFI wasn't using them, but AFAICT that's just because EFI is the
firmware equivalent of a control freak :-)  (unless I missed something of
course..)

> Actually I think better name for pc would be pcbios...

Probably a good idea; then we could reuse "pc" for real PC-specific stuff
that is not specific to BIOS neither x86. but why not just `bios' ?  I think
that term already refers to the PC firmware.

> If you want to share code with LinuxBIOS why not just share those files
> located on i386/pc/.

In general it's not a problem for me to do that, but the file wasn't just
moved, the parts that were specific to bios were left in i386/pc/loader.h.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


