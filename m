Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IhmZg-0007KL-DO
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2007 09:35:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IhmZf-0007JJ-B3
	for grub-devel@gnu.org; Tue, 16 Oct 2007 09:35:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IhmZd-0007IW-SP
	for grub-devel@gnu.org; Tue, 16 Oct 2007 09:35:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IhmZd-0007IT-Ps
	for grub-devel@gnu.org; Tue, 16 Oct 2007 09:35:05 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IhmZd-0001Nl-E0
	for grub-devel@gnu.org; Tue, 16 Oct 2007 09:35:05 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IhmZc-0004OG-1B
	for grub-devel@gnu.org; Tue, 16 Oct 2007 15:35:04 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IhmZC-0007Pg-6B
	for grub-devel@gnu.org; Tue, 16 Oct 2007 15:34:38 +0200
Date: Tue, 16 Oct 2007 15:34:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071016133438.GA28461@thorin>
References: <1Ihl95-0ez6x60@fwd32.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1Ihl95-0ez6x60@fwd32.aul.t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Tue, 16 Oct 2007 13:35:07 -0000

On Tue, Oct 16, 2007 at 02:03:35PM +0200, Christian Franke wrote:
> 
> - A memtest86+ zImage (from grml 1.0) does not boot when loaded with
> "linux" command. Same image works with "kernel" command from grub 0.97.

That's a known bug (not cygwin-related)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


