Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3tHl-0007lS-Af
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2009 11:21:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3tHi-0007ju-1K
	for grub-devel@gnu.org; Fri, 30 Oct 2009 11:21:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3tHa-0007eE-LB
	for grub-devel@gnu.org; Fri, 30 Oct 2009 11:20:58 -0400
Received: from [199.232.76.173] (port=51873 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3tHa-0007e5-A4
	for grub-devel@gnu.org; Fri, 30 Oct 2009 11:20:54 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53031 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3tHZ-0002CN-Vr
	for grub-devel@gnu.org; Fri, 30 Oct 2009 11:20:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N3tHV-00022Y-BJ; Fri, 30 Oct 2009 16:20:49 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1N3tHV-0002a3-Ui; Fri, 30 Oct 2009 16:20:49 +0100
Date: Fri, 30 Oct 2009 16:20:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091030152049.GA9604@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Vladimir Serbinenko <phcoder@gmail.com>, Colin Watson <cjwatson@ubuntu.com>
Subject: Important notice regarding Bazaar repository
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
X-List-Received-Date: Fri, 30 Oct 2009 15:21:02 -0000


Bazaar repository has been reconstructed and will soon be uploaded.  Here
are some important notes to take into account in order to prevent this
from happening again.

  - Don't use a bzr-svn version earlier than 1.0.0.  At 0.4.10 is buggy and
    corrupts your repository.  Actually, if you can, avoid bzr-svn completely.
    I will use it to resync trunk, and this should suffice for now.

  - Remove bzr-svn cache.  Data corruption most likely spread to it (this
    happened to me):

    $ rm -rf ~/.bazaar/svn-cache/

  - Don't use bzr-svn to commit to trunk (either original or mirror).  Use
    svn against the original svn repository.

  - Some of the pre-existing branches were corrupted and must NOT be re-pushed
    as-is.  Before pushing any new work to the repository (be it a new branch
    or an update to an existing one), verify that it is clean:

    - Make sure bzr-svn cache was removed.
    - Enter a directory that is NOT part of any local shared-repo.
    - bzr co ../path/to/local/branch

    In some branches, (for example, /people/robertmh/ntldr), this will result
    in bzr error indicating the data is corrupt.  If that doesn't happen, go
    ahead with the push but please NOTIFY ME either by mail or IRC.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


