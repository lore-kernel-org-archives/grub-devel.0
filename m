Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMnyf-00047A-St
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 12:22:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMnyd-00045z-Q5
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:22:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMnyc-00045X-AT
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:22:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMnyc-00045T-85
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:22:26 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMnyb-0002Au-WA
	for grub-devel@gnu.org; Wed, 06 Feb 2008 12:22:26 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMnyZ-0002Wa-6Q
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:22:25 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMnRq-0000x2-FX
	for grub-devel@gnu.org; Wed, 06 Feb 2008 17:48:34 +0100
Date: Wed, 6 Feb 2008 17:48:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080206164834.GA3607@thorin>
References: <20080203163933.GJ1756@kirkkit.kollasch.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080203163933.GJ1756@kirkkit.kollasch.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: multiboot2 vs. grub2 implementation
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
X-List-Received-Date: Wed, 06 Feb 2008 17:22:28 -0000

On Sun, Feb 03, 2008 at 10:39:33AM -0600, jakllsch@kollasch.net wrote:
> Hi,
> 
> In the course of actually trying to use the MultibootDraft, I've discovered
> some places where the draft and the grub2 implementation differ.
> 
>  * Multiboot Information Tags
>   * Start Tag
>     The Draft says key is 0x0000, grub2 says 0x0001.
>   * Boot Loader Name tag is different
>     The Draft says 0x0001, grub2 says 0x0002.
>   * Module/Kernel Tags
>     These tags seem to have different keys and different data formats
>     than the draft indicates.
>   * Memory Map Tag
>     Does not seem to be implemented.

Bean just committed his fix.  Please, can you check if this addressed all
the discordances?

> The entry physical address field [...]

I think that was fixed as well.  Could you check?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


