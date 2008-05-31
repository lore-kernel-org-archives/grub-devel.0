Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2WnF-0005TG-CG
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 15:31:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2WnE-0005So-Bp
	for grub-devel@gnu.org; Sat, 31 May 2008 15:31:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2WnD-0005SW-LI
	for grub-devel@gnu.org; Sat, 31 May 2008 15:31:08 -0400
Received: from [199.232.76.173] (port=40899 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2WnD-0005SN-Er
	for grub-devel@gnu.org; Sat, 31 May 2008 15:31:07 -0400
Received: from aybabtu.com ([69.60.117.155]:34980)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2WnD-0002vL-E0
	for grub-devel@gnu.org; Sat, 31 May 2008 15:31:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2Wme-0005fx-5E
	for grub-devel@gnu.org; Sat, 31 May 2008 21:30:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2Wn1-0006nq-8B
	for grub-devel@gnu.org; Sat, 31 May 2008 21:30:55 +0200
Date: Sat, 31 May 2008 21:30:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080531193055.GC25920@thorin>
References: <1212185676.18496.9.camel@dv>
	<ca0f59980805302238r53909795ve80685d6d57c4acd@mail.gmail.com>
	<ca0f59980805302243v6c3174f5i544510b9ef89d136@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805302243v6c3174f5i544510b9ef89d136@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Searching UUID on floppies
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
X-List-Received-Date: Sat, 31 May 2008 19:31:08 -0000

On Sat, May 31, 2008 at 01:43:13PM +0800, Bean wrote:
> 
> BTW, if you merely need to change the scan order instead of disabling
> it, you can just change the order the device is reported in biosdisk.

Sounds nice.  I see you already included this change with your patch in
the "findroot" thread.  Do you mind if we check this in before resolving
the other stuff?  I uploaded the UUID-capable version to Debian yesterday
and almost can hear the users complaining about annoying floppy probes ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


