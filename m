Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNoL-00018y-GG
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:40:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNoG-00017P-GR
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:40:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNoB-000151-8w
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:40:31 -0400
Received: from [199.232.76.173] (port=41745 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNo8-00014R-Mw
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:40:25 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39815 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNo8-0005o8-7I
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:40:24 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNo6-0004cg-FN
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:40:22 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNo5-0001tc-Pq
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:40:21 +0200
Date: Fri, 7 Aug 2009 13:40:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807114021.GN6695@thorin>
References: <59C8A3DA-F090-403D-B9A4-882B75190439@zetam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <59C8A3DA-F090-403D-B9A4-882B75190439@zetam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: bootmgr support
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
X-List-Received-Date: Fri, 07 Aug 2009 11:40:34 -0000

On Thu, Aug 06, 2009 at 06:57:43PM +0200, Yves Blusseau wrote:
> Hi all,
>
> it will be great to have bootmgr support because we can boot directly  
> windows recovery environement image files (wim).
>
> We don't need a bootblock, only a valid boot/BCD file so it's possible  
> to put several WIM files in the same partition like we do with iso  
> files.

Hi,

bootmgr uses the same boot protocol as ntldr, check my recent patch for
NTLDR load, from a few days ago.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


