Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2U1P-0004SD-6F
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2007 11:01:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2U1N-0004Qg-0w
	for grub-devel@gnu.org; Wed, 12 Dec 2007 11:01:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2U1J-0004Na-61
	for grub-devel@gnu.org; Wed, 12 Dec 2007 11:01:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2U1I-0004NT-Ke
	for grub-devel@gnu.org; Wed, 12 Dec 2007 11:01:12 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1J2U1F-000645-Nb; Wed, 12 Dec 2007 11:01:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1J2U1E-0003ZR-FD; Wed, 12 Dec 2007 17:01:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1J2U17-0002Ri-PS; Wed, 12 Dec 2007 17:01:01 +0100
Date: Wed, 12 Dec 2007 17:01:01 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Pavel Roskin <proski@gnu.org>
Message-ID: <20071212160101.GB9088@thorin>
References: <1196963148.15804.44.camel@dv> <20071212143056.GA6180@thorin>
	<20071212103617.6b6antbf484sc0o4@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071212103617.6b6antbf484sc0o4@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Switching to git?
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
X-List-Received-Date: Wed, 12 Dec 2007 16:01:17 -0000

On Wed, Dec 12, 2007 at 10:36:17AM -0500, Pavel Roskin wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
> 
> >I myself have no objection.  I'd prefer svn, but that's not supported by
> >Savannah yet, and anything is better than CVS IMO.  In the event that we
> >decide to migrate to svn in the future, though, is there an easy path
> >from git to svn?
> 
> I believe git-svn (included with git) should be able to do it.  I'm  
> quite sure it would work fine for linear history, but things may be  
> trickier if branches are used.
> 
> However, I think nobody would want to go from git to svn.  Alone the  
> ability to work on more than one patch at once is like getting an  
> extra dimension, something that very few would want to give up.

Just to make myself clear, I didn't mean to argue that we'll want to migrate
from git to svn (I have yet to build an opinion of git myself).  However,
I think it's very important that we have the option to do it in case we
want to.  Being trapped somewhere you're not fond of is, like, bad thing
you know :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


