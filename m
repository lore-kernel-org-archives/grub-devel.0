Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3wXV-0003g2-Bv
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 11:40:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3wXR-0003eq-FQ
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:40:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3wXP-0003e0-Ew
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:40:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3wXP-0003dg-Bh
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:40:23 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J3wXM-0002Ul-Nh
	for grub-devel@gnu.org; Sun, 16 Dec 2007 11:40:20 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J3wXF-0003tq-Pu
	for grub-devel@gnu.org; Sun, 16 Dec 2007 17:40:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J3wWZ-0005QS-Lq
	for grub-devel@gnu.org; Sun, 16 Dec 2007 17:39:31 +0100
Date: Sun, 16 Dec 2007 17:39:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071216163931.GA20727@thorin>
References: <ca0f59980712140411u1258c990k357776e57b97ae6f@mail.gmail.com>
	<20071216111750.GB7945@thorin>
	<20071216112931.jbeer76zkgsgkc8w@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071216112931.jbeer76zkgsgkc8w@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Use linker script to remove unnecessary sections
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
X-List-Received-Date: Sun, 16 Dec 2007 16:40:26 -0000

On Sun, Dec 16, 2007 at 11:29:31AM -0500, Pavel Roskin wrote:
> 
> I agree that we should avoid naming highly target-specific linker  
> scripts in a generic way.  "i386-pc.ld" might be a better name.

or i386/pc/ld (more consistent with the rest of grub)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


