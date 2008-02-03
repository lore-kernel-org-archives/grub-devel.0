Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLjcz-00076x-8x
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 13:31:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLjcx-00074t-2i
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:31:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLjcu-00070t-Ii
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:31:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLjcu-00070n-Cy
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:31:36 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLjcu-0005qK-3F
	for grub-devel@gnu.org; Sun, 03 Feb 2008 13:31:36 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLjcs-0002QZ-TP
	for grub-devel@gnu.org; Sun, 03 Feb 2008 19:31:35 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLjbO-0004TQ-NA
	for grub-devel@gnu.org; Sun, 03 Feb 2008 19:30:02 +0100
Date: Sun, 3 Feb 2008 19:30:02 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080203183002.GB16677@thorin>
References: <20080203133340.GA6151@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080203133340.GA6151@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use cdboot.img in grub-mkrescue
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
X-List-Received-Date: Sun, 03 Feb 2008 18:31:39 -0000

On Sun, Feb 03, 2008 at 02:33:40PM +0100, Robert Millan wrote:
> 
> Thanks to Bean's latest effort (and to Alex Roman, I assume), grub-mkrescue can
> be made a bit cleaner by using cdboot.img instead of the floppy emulation hack.
> 
> See attached patch.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


