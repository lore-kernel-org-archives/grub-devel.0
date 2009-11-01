Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4iXd-0004QM-UA
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 17:04:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4iXb-0004P8-SI
	for grub-devel@gnu.org; Sun, 01 Nov 2009 17:04:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4iXX-0004KJ-0S
	for grub-devel@gnu.org; Sun, 01 Nov 2009 17:04:51 -0500
Received: from [199.232.76.173] (port=40696 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4iXW-0004K5-RG
	for grub-devel@gnu.org; Sun, 01 Nov 2009 17:04:46 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38077 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4iXV-0006f9-Ur
	for grub-devel@gnu.org; Sun, 01 Nov 2009 17:04:46 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N4iXR-0004Ss-72; Sun, 01 Nov 2009 23:04:41 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N4iXT-0002oW-OQ; Sun, 01 Nov 2009 23:04:43 +0100
Date: Sun, 1 Nov 2009 23:04:43 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091101220443.GA10713@thorin>
References: <1251463992.2547.24.camel@fz.local> <20090828162828.GB14976@thorin>
	<1251482319.2547.48.camel@fz.local> <20090828235514.GA17856@thorin>
	<1251532275.2624.2.camel@fz.local>
	<1257089982.3407.1.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1257089982.3407.1.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATH] grub-mkrelpath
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
X-List-Received-Date: Sun, 01 Nov 2009 22:04:52 -0000

On Sun, Nov 01, 2009 at 04:39:42PM +0100, Felix Zielcke wrote:
> 
> I added now a comment that this shouldn't ever happen.
> 
> New version avaible at
> bzr+ssh://bzr.savannah.gnu.org/grub/people/fzielcke/mkrelpath

Vladimir, could you review and consider for inclusion in experimental?  Or
if you're busy, let me know and I'll do it.

Btw, with this the "#if 0" in util/grub-probe.c can be removed.  Felix, if
you like you can adjust that in the same patchset, or otherwise we can just
do it later.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


