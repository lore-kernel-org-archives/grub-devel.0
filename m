Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jkzpf-0004A1-90
	for mharc-grub-devel@gnu.org; Sun, 13 Apr 2008 06:53:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jkzpd-000475-UN
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:53:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JkzpY-0003sP-W6
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:53:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JkzpY-0003s9-Tc
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:53:04 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JkzpY-0004M9-GU
	for grub-devel@gnu.org; Sun, 13 Apr 2008 06:53:04 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JkzpW-00065i-Uc; Sun, 13 Apr 2008 12:53:03 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JkzpD-0005JA-HW; Sun, 13 Apr 2008 12:52:43 +0200
Date: Sun, 13 Apr 2008 12:52:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080413105243.GC19533@thorin>
References: <47C7C349.6040303@leat.rub.de> <20080303210656.GD22431@thorin>
	<47CE91CC.5010603@leat.rub.de> <20080319143815.GA885@thorin>
	<47E12ED2.2000302@leat.rub.de> <20080319161025.GA4572@thorin>
	<47E2363B.3020509@leat.rub.de> <20080320103626.GA10347@thorin>
	<47E8A979.8080009@leat.rub.de> <47F9DDD2.8060101@leat.rub.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47F9DDD2.8060101@leat.rub.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Fabian Greffrath <greffrath@leat.rub.de>
Subject: Re: [NEW PATCH] os-prober output parser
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
X-List-Received-Date: Sun, 13 Apr 2008 10:53:10 -0000

On Mon, Apr 07, 2008 at 10:39:46AM +0200, Fabian Greffrath wrote:
> 
> Allright, since I haven't heard any further complaints regarding the 
> usage of the 'which' command, here's my proposed script. Please remove 
> the UTF-8 crap from the shebang line if it is still there.
> 
> 
> 2008-04-07  Fabian Greffrath  <fabian.greffrath@web.de>
> 
> 	* util\grub.d\30_os-prober: New script. Use `os-prober' and
> 	`linux-boot-prober' (if installed) to detect other operating
> 	systems which are installed on the computer and add them to
> 	the boot menu.

You forgot adding it to the build system.  Fixed that for you (hey, it's the
least I could do after making you wait aeons for this).

Thanks

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


