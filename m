Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1njx-0004XB-1J
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 17:01:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1nju-0004Vj-Vv
	for grub-devel@gnu.org; Sat, 24 Oct 2009 17:01:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1njq-0004Ny-Gy
	for grub-devel@gnu.org; Sat, 24 Oct 2009 17:01:30 -0400
Received: from [199.232.76.173] (port=53374 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1njq-0004Nm-75
	for grub-devel@gnu.org; Sat, 24 Oct 2009 17:01:26 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52235 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N1njp-0004bj-NA
	for grub-devel@gnu.org; Sat, 24 Oct 2009 17:01:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1njj-0001ve-Gj
	for grub-devel@gnu.org; Sat, 24 Oct 2009 23:01:20 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1nje-0000VA-AN
	for grub-devel@gnu.org; Sat, 24 Oct 2009 23:01:14 +0200
Date: Sat, 24 Oct 2009 23:01:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091024210114.GA1919@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Bazaar and CIA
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
X-List-Received-Date: Sat, 24 Oct 2009 21:01:31 -0000


If you commit to a Bazaar branch, please enable CIA so that we receive
notifications via IRC.  It's very simple; in your local branch / checkout:

  echo "cia_project = GNU GRUB" >> .bzr/branch/branch.conf

then install the bzr/cia plugin.  In Debian it is provided by `cia-clients'
package and installed to /usr/share/pyshared/bzrlib/plugins/cia/.

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


