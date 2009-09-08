Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ml25G-0005HA-2P
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2009 10:54:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ml25D-0005Fa-NS
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:54:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ml258-0005DL-LL
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:54:11 -0400
Received: from [199.232.76.173] (port=34857 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ml258-0005DH-Ge
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:54:06 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50881 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ml257-0001DB-VR
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:54:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Ml256-0008FK-Ak; Tue, 08 Sep 2009 16:54:04 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Ml255-0003cE-PL; Tue, 08 Sep 2009 16:54:03 +0200
Date: Tue, 8 Sep 2009 16:54:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090908145403.GF13674@thorin>
References: <20090907093030.GL13423@riva.ucam.org>
	<d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: debian-boot@lists.debian.org
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Tue, 08 Sep 2009 14:54:12 -0000

On Mon, Sep 07, 2009 at 07:49:03PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Actually I had this idea before but haven't had any time to implement
> or think more about it. This would be useful for massive multi-OS
> environment since fuse is available on many platforms but many of FS
> drivers aren't. Implementing fuse wrapper for grub fs drivers is
> useful. However I'm not sure if it should go to main repository - this
> project isn't really about booting. I think that it's useful but
> should be a separate "spin-off" project

Or a --enable-xxx flag.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


