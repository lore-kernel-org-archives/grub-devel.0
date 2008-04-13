Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jl3uE-0006GS-Fi
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 11:14:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jl3uC-0006Dy-7Z
	for grub-devel@gnu.org; Sun, 13 Apr 2008 11:14:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jl3u7-00068l-Kb
	for grub-devel@gnu.org; Sun, 13 Apr 2008 11:14:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jl3u7-00068X-Bh
	for grub-devel@gnu.org; Sun, 13 Apr 2008 11:14:03 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jl3u7-0006vt-Bm
	for grub-devel@gnu.org; Sun, 13 Apr 2008 11:14:03 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1Jl3u5-0006d2-MJ; Sun, 13 Apr 2008 17:14:02 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Jl3tn-00076H-3Q; Sun, 13 Apr 2008 17:13:43 +0200
Date: Sun, 13 Apr 2008 17:13:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080413151343.GA27042@thorin>
References: <1202598270.2418.6.camel@dv> <47AEFF8C.6090505@t-online.de>
	<20080210151412.GA7404@thorin> <47B61311.90005@t-online.de>
	<20080217133107.GA15576@thorin> <47C9C512.4090009@t-online.de>
	<20080303204619.GA22431@thorin> <47CC7757.9070103@t-online.de>
	<20080303222414.GF22431@thorin> <47D1B199.5000703@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47D1B199.5000703@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Christian Franke <franke@computer.org>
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
X-List-Received-Date: Sun, 13 Apr 2008 15:14:08 -0000

On Fri, Mar 07, 2008 at 10:20:25PM +0100, Christian Franke wrote:
> 
> 2008-03-07  Christian Franke  <franke@computer.org>
> 
> 	* util/i386/pc/grub-mkrescue.in: Add --emulation=floppy
> 	to create a floppy emulation boot CD when non emulation mode
> 	does not work.
> 	Enable Joliet CD filesystem extension.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


