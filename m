Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNSPc-0001KD-Ex
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 07:33:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNSPa-0001K3-UK
	for grub-devel@gnu.org; Fri, 08 Feb 2008 07:32:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNSPZ-0001Jj-RG
	for grub-devel@gnu.org; Fri, 08 Feb 2008 07:32:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNSPZ-0001Jg-N5
	for grub-devel@gnu.org; Fri, 08 Feb 2008 07:32:57 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNSPZ-0007hR-9W
	for grub-devel@gnu.org; Fri, 08 Feb 2008 07:32:57 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JNSPW-0006hN-VS; Fri, 08 Feb 2008 13:32:56 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JNSNp-0003v3-85; Fri, 08 Feb 2008 13:31:09 +0100
Date: Fri, 8 Feb 2008 13:31:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080208123109.GB7777@thorin>
References: <20080206164507.GA3287@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080206164507.GA3287@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: [PATCH] simplify grub_raid_array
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
X-List-Received-Date: Fri, 08 Feb 2008 12:32:59 -0000

On Wed, Feb 06, 2008 at 05:45:07PM +0100, Robert Millan wrote:
> 
> Unless I missed something, it seems that grub_raid_array contains redundant
> information (`name' is already present via `disk->name').  I propose to
> simplify it this way.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


