Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mbh0b-000519-7t
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:34:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mbh0Z-0004yu-BB
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:34:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mbh0U-0004rN-DC
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:34:46 -0400
Received: from [199.232.76.173] (port=50025 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mbh0U-0004r5-6p
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:34:42 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43933 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mbh0T-0005yh-ME
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:34:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mbh0R-0000Op-Im
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:34:40 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mbh0K-0005wv-OM
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:34:32 +0200
Date: Thu, 13 Aug 2009 22:34:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090813203432.GG22130@thorin>
References: <d7ead6de0908110633s234ba1a1s3be4cb9adc5b5af2@mail.gmail.com>
	<20090812003800.GC8561@thorin>
	<a5d587fb0908120239q6ad9d051o6f6649055988a54b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb0908120239q6ad9d051o6f6649055988a54b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFT,PATCH] Move embedding to appropriate partmap files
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
X-List-Received-Date: Thu, 13 Aug 2009 20:34:47 -0000

On Wed, Aug 12, 2009 at 11:39:01AM +0200, Michal Suchanek wrote:
> 
> I wonder, it here any firmware that supports multiple partition formats?

GRUB does (GRUB+coreboot is a firmware).  Anyhow, we were talking about
BIOS, which is partmap-agnostic.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


