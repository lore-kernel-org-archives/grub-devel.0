Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3wTt-0005OO-6L
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 14:45:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3wTs-0005Nm-AW
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:45:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3wTn-0005Ml-RT
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:45:48 -0400
Received: from [199.232.76.173] (port=46656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3wTn-0005Mi-NZ
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:45:43 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40922 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3wTn-0003A9-9d
	for grub-devel@gnu.org; Fri, 30 Oct 2009 14:45:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N3wTi-0002dI-N9; Fri, 30 Oct 2009 19:45:40 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N3wTf-0002zv-N6; Fri, 30 Oct 2009 19:45:35 +0100
Date: Fri, 30 Oct 2009 19:45:35 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091030184535.GB11320@thorin>
References: <20091030152049.GA9604@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091030152049.GA9604@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Vladimir Serbinenko <phcoder@gmail.com>, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Important notice regarding Bazaar repository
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
X-List-Received-Date: Fri, 30 Oct 2009 18:45:48 -0000

On Fri, Oct 30, 2009 at 04:20:49PM +0100, Robert Millan wrote:
>   - Some of the pre-existing branches were corrupted and must NOT be re-pushed
>     as-is.  Before pushing any new work to the repository (be it a new branch
>     or an update to an existing one), verify that it is clean:
> 
>     - Make sure bzr-svn cache was removed.
>     - Enter a directory that is NOT part of any local shared-repo.
>     - bzr co ../path/to/local/branch
> 
>     In some branches, (for example, /people/robertmh/ntldr), this will result
>     in bzr error indicating the data is corrupt.  If that doesn't happen, go
>     ahead with the push but please NOTIFY ME either by mail or IRC.

Btw, for extra safety I recommend that you create a new local shared-repo, and
for each branch once it's been verified that it is not corrupt, you merge it
into the new repo untill it is feasible to remove the old one.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


