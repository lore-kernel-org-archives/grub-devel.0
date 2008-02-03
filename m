Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLex5-0004se-OI
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 08:32:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLex4-0004sK-In
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:32:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLex3-0004rh-83
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:32:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLex2-0004ra-S0
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:32:04 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLex2-0008GG-Ha
	for grub-devel@gnu.org; Sun, 03 Feb 2008 08:32:04 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLewt-0001xH-EB
	for grub-devel@gnu.org; Sun, 03 Feb 2008 14:31:55 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLeux-0001Zc-OQ
	for grub-devel@gnu.org; Sun, 03 Feb 2008 14:29:55 +0100
Date: Sun, 3 Feb 2008 14:29:55 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080203132955.GA5989@thorin>
References: <20080202204400.GA346@thorin> <87r6fvcbw2.fsf@xs4all.nl>
	<20080202210714.GA7593@thorin>
	<ca0f59980802021905ndce3e3j5ef8ac84a13a1a18@mail.gmail.com>
	<20080203105506.GA19947@thorin>
	<ca0f59980802030505m636c4425x9c2e130788cf7d9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980802030505m636c4425x9c2e130788cf7d9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.cfg parser still doesn't abort on error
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
X-List-Received-Date: Sun, 03 Feb 2008 13:32:06 -0000

On Sun, Feb 03, 2008 at 09:05:38PM +0800, Bean wrote:
> 
> if font (xxx)/some-file.pff ; then
>   # graphic mode setting
> else
>   # text mode setting
> fi
> 
> i think this behavior is consistent with sh, an error code returned
> from command should not cause the script to abort.

Urg, part of update-grub was written with the idea that this ought to be
handled in "build" time.  I guess I'll have to overhaul some of it...

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


