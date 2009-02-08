Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVxbs-0004ke-00
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 19:33:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVxbq-0004kM-CS
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:33:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVxbp-0004k3-N8
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:33:17 -0500
Received: from [199.232.76.173] (port=50230 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVxbp-0004k0-Gw
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:33:17 -0500
Received: from aybabtu.com ([69.60.117.155]:44509)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVxbp-0004xt-6p
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:33:17 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVxWc-0001oH-IQ
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:27:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVxbL-0004VH-Js
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:32:47 +0100
Date: Sun, 8 Feb 2009 01:32:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208003247.GA17277@thorin>
References: <497B9D35.5010703@t-online.de> <20090207213813.GF6343@thorin>
	<498E0F4F.6000503@t-online.de> <20090207225921.GX6343@thorin>
	<498E1560.7060106@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <498E1560.7060106@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] hdparm.mod - get/set ATA disk parameters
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
X-List-Received-Date: Sun, 08 Feb 2009 00:33:18 -0000

On Sun, Feb 08, 2009 at 12:12:32AM +0100, Christian Franke wrote:
> Robert Millan wrote:
> >
> >>I would suggest to move grub_ata_pass_through() to a new module (e.g. 
> >>ata2.mod, atax.mod, ataex.mod, ...)
> >>    
> >
> >How about ata_something.mod?  (consistent with ntfs.mod & ntfs_comp.mod)
> >
> >  
> ata_pthru.mod ?

Deal!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


