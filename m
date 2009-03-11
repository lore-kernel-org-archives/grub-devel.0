Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhVgv-0004HP-Bu
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 17:10:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhVgt-0004Fg-9G
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:10:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhVgq-0004Et-Rr
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:10:13 -0400
Received: from [199.232.76.173] (port=56390 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhVgq-0004Eq-LU
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:10:12 -0400
Received: from aybabtu.com ([69.60.117.155]:43265)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LhVgq-0000lg-7x
	for grub-devel@gnu.org; Wed, 11 Mar 2009 17:10:12 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LhVYY-0008AO-74
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:01:39 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LhVgj-0007of-BZ
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:10:05 +0100
Date: Wed, 11 Mar 2009 22:10:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090311211005.GB29956@thorin>
References: <498E15D0.4090101@gmail.com> <498E9C26.40407@nic.fi>
	<49B7CC78.405@earthlink.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49B7CC78.405@earthlink.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Bugfix] Characters disappearing in gfxterm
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
X-List-Received-Date: Wed, 11 Mar 2009 21:10:15 -0000

On Wed, Mar 11, 2009 at 10:36:40AM -0400, BandiPat wrote:
>
> Has there been any further work done on the disappearing characters in  
> gfxterm?  I know you guys had looked at it, but the last word was it was  
> not fixed yet.  I understand it's not a priority, but a fix would help  
> in me getting the devs for Zenwalk to approve it's use in the next  
> release version.
>
> Also, do you intend to release another stable version soon?  As I watch  
> the progress of Grub2, I continue to see a good program get even better,  
> so using svn is fine for me!  You've added so much since the 1.96  
> release though, it just seems another stable release is past due.  
> Continue the great work you're doing though, as good software never  
> truly gets finished!

Perhaps you could help by doing a regression check and telling us which
commit introduced this problem?

(there's a "svn-bisect" program in subversion-tools you can use)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


