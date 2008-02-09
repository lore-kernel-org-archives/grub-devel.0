Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNy61-0002uZ-WA
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 17:22:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNy5z-0002sZ-U0
	for grub-devel@gnu.org; Sat, 09 Feb 2008 17:22:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNy5v-0002ly-71
	for grub-devel@gnu.org; Sat, 09 Feb 2008 17:22:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNy5v-0002ln-12
	for grub-devel@gnu.org; Sat, 09 Feb 2008 17:22:47 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNy5u-00034e-Ly
	for grub-devel@gnu.org; Sat, 09 Feb 2008 17:22:46 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNy5r-0001uo-LP
	for grub-devel@gnu.org; Sat, 09 Feb 2008 23:22:46 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNxqK-0006ad-JY
	for grub-devel@gnu.org; Sat, 09 Feb 2008 23:06:40 +0100
Date: Sat, 9 Feb 2008 23:06:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080209220640.GB25086@thorin>
References: <47AE1ABA.4020703@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47AE1ABA.4020703@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [patch] more descriptive unknown glyph picture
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
X-List-Received-Date: Sat, 09 Feb 2008 22:22:52 -0000

On Sat, Feb 09, 2008 at 11:27:22PM +0200, Vesa Jääskeläinen wrote:
> Hi All,
> 
> Here is a patch that changes this gray pattern for unknown glyphs to 
> rounded question mark. This way user knows that something is missing :) 
> (and it is easily visible).
> 
> Another story is, should we provide default fonts and/or use system 
> fonts where available.

I think using system fonts is fine.  Current update-grub has logic to detect
them, and enable them when present.  It checks (via grub-probe) that GRUB will
be able to read them before doing so.  Additionaly, the grub.cfg it generates
will instruct GRUB to fallback sanely to console when fonts aren't readable.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


