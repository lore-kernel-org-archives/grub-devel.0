Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mb1kL-0002cc-SE
	for mharc-grub-devel@gnu.org; Tue, 11 Aug 2009 20:31:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mb1kK-0002bc-9i
	for grub-devel@gnu.org; Tue, 11 Aug 2009 20:31:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mb1kF-0002bM-IZ
	for grub-devel@gnu.org; Tue, 11 Aug 2009 20:31:15 -0400
Received: from [199.232.76.173] (port=43301 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mb1kF-0002bJ-GI
	for grub-devel@gnu.org; Tue, 11 Aug 2009 20:31:11 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:46769 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mb1kE-0004y3-UT
	for grub-devel@gnu.org; Tue, 11 Aug 2009 20:31:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mb1k7-0000GK-QD
	for grub-devel@gnu.org; Wed, 12 Aug 2009 02:31:04 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mb1k2-0002En-Ik
	for grub-devel@gnu.org; Wed, 12 Aug 2009 02:30:58 +0200
Date: Wed, 12 Aug 2009 02:30:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090812003058.GA8561@thorin>
References: <20090810110102.GP11691@riva.ucam.org>
	<d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
	<20090810152725.GC11134@thorin>
	<20090810161841.GB11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090810161841.GB11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Wed, 12 Aug 2009 00:31:16 -0000

On Mon, Aug 10, 2009 at 05:18:42PM +0100, Colin Watson wrote:
> 
> (It's not actually quite true that vid_mode isn't used *at all* with the
> 32-bit boot protocol; it's still saved for use with ACPI sleep.)

In this case, I suppose we should set it.  Currently we don't, because I was
under the impression that it wasn't used.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


