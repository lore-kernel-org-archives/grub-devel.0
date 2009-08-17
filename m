Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Md2RU-0006VQ-IQ
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 09:40:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Md2RP-0006V8-CP
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:40:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Md2RJ-0006UT-5V
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:40:01 -0400
Received: from [199.232.76.173] (port=43146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Md2RI-0006UP-VO
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:39:57 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:60090 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Md2RI-0001aD-Dn
	for grub-devel@gnu.org; Mon, 17 Aug 2009 09:39:56 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2RG-0005Vs-Mu
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:39:54 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Md2RF-0000Jk-UH
	for grub-devel@gnu.org; Mon, 17 Aug 2009 15:39:53 +0200
Date: Mon, 17 Aug 2009 15:39:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090817133953.GH32551@thorin>
References: <d7ead6de0908150712k6c90dd16m2ea5c68a35b9ab93@mail.gmail.com>
	<1250346103.25294.7.camel@accesodirecto.casa>
	<d7ead6de0908150737p517d2515mfc647696784756c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908150737p517d2515mfc647696784756c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Disable debug messages in reiserfs.mod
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
X-List-Received-Date: Mon, 17 Aug 2009 13:40:05 -0000

On Sat, Aug 15, 2009 at 04:37:26PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> As you can see reiserfs.c is the only filesystem module with debugging
> information. (Now I noticed that affs.c and fat.c have a leftover
> grub_printf which I'll change to dprintf. In fat.c additionally printf
> is disabled). So I conclude that the consensus is not to have dprintfs
> in well-tested filesystem code.

I think you have a point, but perhaps it would be better to wait untill GRUB 2
reaches mainstream before removing debug information.  The average end user
doesn't know how to recompile GRUB, and getting distros to ship a new set of
binaries just for debug information isn't going to be possible.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


