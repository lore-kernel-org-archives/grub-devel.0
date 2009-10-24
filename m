Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1gXx-0001CH-NH
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 09:20:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1gXv-00019f-MW
	for grub-devel@gnu.org; Sat, 24 Oct 2009 09:20:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1gXq-00012m-3M
	for grub-devel@gnu.org; Sat, 24 Oct 2009 09:20:38 -0400
Received: from [199.232.76.173] (port=37438 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1gXp-00011S-8M
	for grub-devel@gnu.org; Sat, 24 Oct 2009 09:20:33 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:56149 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N1gXo-0003jM-UY
	for grub-devel@gnu.org; Sat, 24 Oct 2009 09:20:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1gXl-0000lH-FD
	for grub-devel@gnu.org; Sat, 24 Oct 2009 15:20:30 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1gXh-0007q5-MC
	for grub-devel@gnu.org; Sat, 24 Oct 2009 15:20:25 +0200
Date: Sat, 24 Oct 2009 15:20:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091024132025.GA29975@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Personal branches in Bazaar repository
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
X-List-Received-Date: Sat, 24 Oct 2009 13:20:40 -0000


Now that I have a bit more time, I explain about my own GRUB branches.  They
live in:

  http://bzr.savannah.gnu.org/r/grub/people/robertmh

and consist of a few pieces of unfinished work I used to have scattered around
my filesystem.

If others find it convenient to host their own branches at Savannah, they
may do that with e.g.

  username=foo

  bzr branch sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/trunk/
  # hack
  bzr commit
  bzr push --remember sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/people/${username}

If they prefer a Subversion-like workflow (i.e. commit implies push), they can
checkout the branch afterwards:

  bzr checkout sftp://${username}@bzr.savannah.gnu.org/srv/bzr/grub/people/${username}

and work basically the same as they would in Subversion.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


