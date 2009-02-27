Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld8kX-0006kN-RY
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 14:51:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld8kW-0006jz-NI
	for grub-devel@gnu.org; Fri, 27 Feb 2009 14:51:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld8kV-0006jK-DS
	for grub-devel@gnu.org; Fri, 27 Feb 2009 14:51:56 -0500
Received: from [199.232.76.173] (port=33185 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld8kV-0006j8-6h
	for grub-devel@gnu.org; Fri, 27 Feb 2009 14:51:55 -0500
Received: from aybabtu.com ([69.60.117.155]:44827)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ld8kU-0005Os-4Y
	for grub-devel@gnu.org; Fri, 27 Feb 2009 14:51:55 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ld8dG-0006VG-AN
	for grub-devel@gnu.org; Fri, 27 Feb 2009 20:44:29 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ld8k0-0008Fi-4a
	for grub-devel@gnu.org; Fri, 27 Feb 2009 20:51:24 +0100
Date: Fri, 27 Feb 2009 20:51:24 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090227195124.GA31629@thorin>
References: <5cc84b460902211730g4497733bi89b4c75b9ccef842@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5cc84b460902211730g4497733bi89b4c75b9ccef842@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Corrections to affs and sfs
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
X-List-Received-Date: Fri, 27 Feb 2009 19:51:57 -0000

On Sun, Feb 22, 2009 at 01:30:55AM +0000, Kalamatee wrote:
> <bump>
> 
> FWIW - This patch has been used in the AROS build of grub for the best
> part of the last year - without it SFS doesnt work.

I just committed it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


