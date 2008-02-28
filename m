Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUgBT-00078N-6f
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 05:40:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUgBP-00074o-VR
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:40:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUgBL-00070V-1b
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:40:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUgBK-00070I-SE
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:40:06 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JUgBK-0002AO-Fs
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:40:06 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JUgBJ-0007FO-Ag
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:40:05 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JUg9b-0000S9-Tt
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:38:19 +0100
Date: Thu, 28 Feb 2008 11:38:19 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080228103819.GH350@thorin>
References: <1204146379.4950.11.camel@solid.paris.klabs.be>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1204146379.4950.11.camel@solid.paris.klabs.be>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: allow GRUB_TERMINAL=gfxterm to be specified in /etc/default/grub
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
X-List-Received-Date: Thu, 28 Feb 2008 10:40:12 -0000

On Wed, Feb 27, 2008 at 10:06:19PM +0100, Franklin PIAT wrote:
> Hello,
> 
> Currently, if one sets "GRUB_TERMINAL=gfxterm" in /etc/default/grub,
> then update-grub dies with error :
> 
>    Invalid terminal "gfxterm"

Fixed (although somewhat differently).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


