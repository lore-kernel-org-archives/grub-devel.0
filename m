Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jll6y-0007oh-Er
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 09:22:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jll6x-0007mQ-7l
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:22:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jll6w-0007jv-6o
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:22:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jll6v-0007jS-VZ
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:22:10 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jll6v-0002e0-Ic
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:22:09 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jll6t-0004og-9R
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:22:07 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jll6U-0005ku-Gl
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:21:42 +0200
Date: Tue, 15 Apr 2008 15:21:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080415132142.GD21548@thorin>
References: <1208212240.3971.48.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1208212240.3971.48.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Make gdb debugging a bit less painful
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
X-List-Received-Date: Tue, 15 Apr 2008 13:22:11 -0000

On Tue, Apr 15, 2008 at 12:30:40AM +0200, Lubomir Kundrak wrote:
> These are pretty self-explainable. I think I tried to sumbit these
> changes with the serial debugging patch year and some months ago and I
> was told to sign the copyright assignment. I have already done that
> now. :)
> 
> 2008-04-15  Lubomir Kundrak  <lkundrak@redhat.com>
> 
> 	* kern/main.c (grub_main) [!GRUB_UTIL]: Alias grub_main to main,
> 	so that gdb is able to find stack top.
> 	* genmk.rb: replace strip with objcopy, so unstripped files are
> 	left untouched for debugging purposes.

How do you use gdb with GRUB?  QEMU?  If you just fixed backtrace dumping
with grub/qemu/gdb, that'd make me quite happy :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


