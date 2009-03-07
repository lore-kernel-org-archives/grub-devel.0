Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LftwJ-0000pz-E2
	for mharc-grub-devel@gnu.org; Sat, 07 Mar 2009 05:39:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LftwH-0000pI-6q
	for grub-devel@gnu.org; Sat, 07 Mar 2009 05:39:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LftwF-0000oo-EY
	for grub-devel@gnu.org; Sat, 07 Mar 2009 05:39:28 -0500
Received: from [199.232.76.173] (port=46020 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LftwF-0000oh-6w
	for grub-devel@gnu.org; Sat, 07 Mar 2009 05:39:27 -0500
Received: from aybabtu.com ([69.60.117.155]:52055)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LftwE-0003Po-IU
	for grub-devel@gnu.org; Sat, 07 Mar 2009 05:39:27 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LftoN-0004uZ-NJ
	for grub-devel@gnu.org; Sat, 07 Mar 2009 11:31:20 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LftwB-0005Mf-Sa
	for grub-devel@gnu.org; Sat, 07 Mar 2009 11:39:23 +0100
Date: Sat, 7 Mar 2009 11:39:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090307103923.GB20604@thorin>
References: <20090304.130223.202852927.davem@davemloft.net>
	<200903050804.07474.ml@isaac.cedarswampstudios.org>
	<20090306185553.GA28703@thorin>
	<20090306.163447.210911687.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090306.163447.210911687.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 1/7]: Fix sparc64 setjmp implementation.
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
X-List-Received-Date: Sat, 07 Mar 2009 10:39:29 -0000

On Fri, Mar 06, 2009 at 04:34:47PM -0800, David Miller wrote:
> > 
> > I think we're already using longs this way in quite a few places.  It's not
> > such a big deal IMHO.
> 
> And ironically enough, using "unsigned long" would allow us to
> share this header with any future 32-bit sparc GRUB support.

Are there any GNU/Linux distributions still supporting 32-bit sparc?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


