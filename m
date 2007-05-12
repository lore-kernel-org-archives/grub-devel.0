Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hn0fu-0006p4-B3
	for mharc-grub-devel@gnu.org; Sat, 12 May 2007 19:06:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hn0ft-0006ob-E1
	for grub-devel@gnu.org; Sat, 12 May 2007 19:06:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hn0fr-0006o4-Bu
	for grub-devel@gnu.org; Sat, 12 May 2007 19:06:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hn0fr-0006o0-8c
	for grub-devel@gnu.org; Sat, 12 May 2007 19:06:51 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hn0YG-0006ar-1v
	for grub-devel@gnu.org; Sat, 12 May 2007 18:59:00 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Hn0Y7-00087m-2I
	for grub-devel@gnu.org; Sun, 13 May 2007 00:58:52 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Hn0Ze-0001H4-Ev
	for grub-devel@gnu.org; Sun, 13 May 2007 01:00:26 +0200
Date: Sun, 13 May 2007 01:00:26 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070512230026.GA25257@aragorn>
References: <20070511155339.85f69598.jonny@csc.jp>
	<87ps578rug.fsf@lab.ossystems.com.br>
	<20070511140734.GD3625@aragorn> <464485FB.2090406@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <464485FB.2090406@nic.fi>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: gfxterm and vesa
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
X-List-Received-Date: Sat, 12 May 2007 23:06:53 -0000

On Fri, May 11, 2007 at 06:04:27PM +0300, Vesa Jääskeläinen wrote:
> 
> Video mode setup function tries to use all available video drivers to
> initialize video mode. It uses first it founds working. So if someone
> writes VGA driver then you can add it to queue and if VBE2+ is not
> available then it would try next driver, in this case it would be VGA
> driver.
> 
> You can specify video mode to be 800x600 without color depth so it will
> use most colorful mode it finds. But if first adapter has 800x600x16 and
> second would have 800x600x32 then it would take first as there was valid
> mode.
> 
> Other option would be to probe for modes and then select one. But this
> should be in script or in custom module code. Or gfxmode would be
> extended to allow multiple selections like 1024x768;800x600;640x480.
> Also there are starting to be lots of wide screen LCD's that should be
> somehow supported too. I think that Video API do not have any limitation
> on this regard.

Which do you think should be the default (at least in the short term)?

Note: the default gfxmode definition set by update-grub is defined in official
GRUB (see grub2/util/grub.d/00_header.in).

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


