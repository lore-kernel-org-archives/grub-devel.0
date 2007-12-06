Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0FTY-0004xh-3M
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2007 07:05:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0FTW-0004xO-Cd
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:05:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0FTU-0004wm-SE
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:05:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0FTU-0004wY-Ka
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:05:04 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J0FTT-0007L5-Um
	for grub-devel@gnu.org; Thu, 06 Dec 2007 07:05:04 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J0FTS-0007tv-Lj
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:05:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J0FSk-0003j2-JB
	for grub-devel@gnu.org; Thu, 06 Dec 2007 13:04:18 +0100
Date: Thu, 6 Dec 2007 13:04:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071206120418.GD13758@thorin>
References: <4743378E.4070204@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4743378E.4070204@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Add grub-mkrescue --exclude option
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
X-List-Received-Date: Thu, 06 Dec 2007 12:05:06 -0000

On Tue, Nov 20, 2007 at 08:37:50PM +0100, Christian Franke wrote:
> This adds an option to exclude specific modules from the rescue image.

Do you want this because of the ata module ?  Inclussion of ata.mod at this
point is IMO a bug.  If that's your only reason for wanting this feature, I'd
rather exclude ata.mod instead (but in that case, we'd have to figure out how
to allow user to include it in case she _wants_ to).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


