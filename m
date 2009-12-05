Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH1Tc-00017K-Pj
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 15:43:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH1Ta-000152-Lu
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:43:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH1TW-0000zq-W3
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:43:34 -0500
Received: from [199.232.76.173] (port=57223 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH1TW-0000zd-LN
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:43:30 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44507 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NH1TW-00079J-7P
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:43:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NH1TU-00078b-1a
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:43:28 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NH1TT-00020n-89
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:43:27 +0100
Date: Sat, 5 Dec 2009 21:43:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091205204327.GE32638@thorin>
References: <4B19BB70.8010509@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B19BB70.8010509@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Documenting the GRUB configure (during build)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 20:43:35 -0000

On Fri, Dec 04, 2009 at 07:46:24PM -0600, Bruce Dubbs wrote:
> I want to submit an update to the INSTALL file.  In looking at  
> ./configure, it does some guessing.  We have:

Note that we don't need to document all configure flags, only the ones that
are set in stone like --prefix.  If we document all of them, then we have an
added burden of keeping INSTALL up to date with all these small changes, which
in this case doesn't pay off IMO.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


