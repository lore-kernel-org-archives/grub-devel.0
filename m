Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdnBo-0004ST-Ev
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 11:35:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdnBl-0004RL-IR
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdnBg-0004OH-PF
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:35:01 -0400
Received: from [199.232.76.173] (port=34775 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdnBg-0004Ny-HU
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:34:56 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51935 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MdnBf-0007jR-ST
	for grub-devel@gnu.org; Wed, 19 Aug 2009 11:34:56 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MdnBe-0007Ty-HG
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:34:54 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MdnBd-00028o-MI
	for grub-devel@gnu.org; Wed, 19 Aug 2009 17:34:53 +0200
Date: Wed, 19 Aug 2009 17:34:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090819153453.GG7859@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Wed, 19 Aug 2009 15:35:01 -0000

On Wed, Aug 19, 2009 at 01:54:46PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> This is a dirty import of multiboot specification from grub1. It
> doesn't compile it unless explicitly requested since we don't have
> appropriate autoconf tests yet. The main goal is to leave no current
> documentation in grub1 trunk. Everything in this patch is copy-pasted
> from grub1

Actually, my plan was to move this to a separate module.  I even sent a patch,
long ago.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


