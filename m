Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAov-0003F4-OF
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAot-0003Dq-UA
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAop-0003AF-BY
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:07 -0400
Received: from [199.232.76.173] (port=34410 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAop-0003AC-2z
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:03 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57849 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfAoo-00066P-KF
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:01:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAon-0007gz-7c
	for grub-devel@gnu.org; Sun, 23 Aug 2009 13:01:01 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAom-0001wQ-9g
	for grub-devel@gnu.org; Sun, 23 Aug 2009 13:01:00 +0200
Date: Sun, 23 Aug 2009 13:01:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823110100.GL4130@thorin>
References: <d7ead6de0908221243k61235abbw46ee870aae6b019@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908221243k61235abbw46ee870aae6b019@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix hfsplus.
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
X-List-Received-Date: Sun, 23 Aug 2009 11:01:08 -0000

On Sat, Aug 22, 2009 at 09:43:24PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Hello. In multiple places hfsplus aborts if read_file returns 0. But
> in this case grub_error isn't set so the errors aren't propagated.
> Here is fix.

Please go ahead.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


