Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVtnf-00061y-26
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVtnb-0005zh-3v
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVtnT-0005uc-SJ
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:24 -0400
Received: from [199.232.76.173] (port=40410 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVtnT-0005uO-Hy
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:19 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47915 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MVtnS-0007k5-TS
	for grub-devel@gnu.org; Tue, 28 Jul 2009 17:01:19 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVtn5-0001DX-Pb
	for grub-devel@gnu.org; Tue, 28 Jul 2009 21:00:56 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MVqy4-000086-9n
	for grub-devel@gnu.org; Tue, 28 Jul 2009 20:00:04 +0200
Date: Tue, 28 Jul 2009 20:00:04 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090728180004.GG32726@thorin>
References: <1248544051.3667.14.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248544051.3667.14.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: search --help says --file is default but it fails when not
	specified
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
X-List-Received-Date: Tue, 28 Jul 2009 21:01:27 -0000

On Sat, Jul 25, 2009 at 07:47:31PM +0200, Felix Zielcke wrote:
> Currently help output of search says that --file option is the default
> but a `search /file' fails with `unspecified search type'.
> So which behaviour do we want?

I'd stick with what we used to have, unless it's trouble supporting that
from a technical POV.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


