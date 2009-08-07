Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNem-0005Tl-SX
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:30:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNel-0005Sb-HL
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:30:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNeg-0005Qj-Ej
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:30:42 -0400
Received: from [199.232.76.173] (port=39762 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNeg-0005Qc-AO
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:30:38 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45682 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNef-00047A-TX
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:30:38 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNee-0004Xg-3Z
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:30:36 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNed-0001rg-Dy
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:30:35 +0200
Date: Fri, 7 Aug 2009 13:30:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807113035.GI6695@thorin>
References: <alpine.GSO.2.00.0908050132160.887115@oretfbsg.Jrfg.Fha.PBZ>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <alpine.GSO.2.00.0908050132160.887115@oretfbsg.Jrfg.Fha.PBZ>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: i386/pc/grub-setup.c question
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
X-List-Received-Date: Fri, 07 Aug 2009 11:30:44 -0000

On Wed, Aug 05, 2009 at 01:41:10AM -0700, Seth Goldberg wrote:
>   Has the blocklist (--force) code path been tested?

We don't test it much.  If you test it and find problems, feedback is welcome
of course (I think Felix already addressed your concern), but we recommend
that you avoid reliing on it.

There are other sort of problems you may find with blocklists that we can't
really provide a solution for.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


