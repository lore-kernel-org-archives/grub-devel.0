Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bbdbr-00055L-5T
	for mharc-grub-devel@gnu.org; Sat, 19 Jun 2004 07:02:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bbdbp-00055G-Jb
	for grub-devel@gnu.org; Sat, 19 Jun 2004 07:02:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bbdbm-00054P-Re
	for grub-devel@gnu.org; Sat, 19 Jun 2004 07:02:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bbdbm-00054M-PI
	for grub-devel@gnu.org; Sat, 19 Jun 2004 07:02:02 -0400
Received: from [129.250.170.69] (helo=newsguy.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1BbdaX-0000NE-74
	for grub-devel@gnu.org; Sat, 19 Jun 2004 07:00:45 -0400
Received: from reader.local.net0 (adsl-68-74-182-61.dsl.emhril.ameritech.net
	[68.74.182.61])
	by newsguy.com (8.12.9/8.12.8) with ESMTP id i5JB0Y8s025573
	for <grub-devel@gnu.org>; Sat, 19 Jun 2004 04:00:35 -0700 (PDT)
	(envelope-from reader@newsguy.com)
Received: from reader.local.net0 (reader.local.net0 [127.0.0.1])
	by reader.local.net0 (8.12.11/8.12.11) with ESMTP id i5JB0XEh023821
	for <grub-devel@gnu.org>; Sat, 19 Jun 2004 06:00:34 -0500
Received: (from reader@localhost)
	by reader.local.net0 (8.12.11/8.12.11/Submit) id i5JB0X44023820;
	Sat, 19 Jun 2004 06:00:33 -0500
X-Authentication-Warning: reader.local.net0: reader set sender to
	reader@newsguy.com using -f
To: grub-devel@gnu.org
From: Harry Putnam <reader@newsguy.com>
Date: Sat, 19 Jun 2004 06:00:33 -0500
Message-ID: <m34qp724oe.fsf@newsguy.com>
User-Agent: Gnus/5.110003 (No Gnus v0.3) Emacs/21.3.50 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: installing grub on drive containgin openbsd fails
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Sat, 19 Jun 2004 11:02:05 -0000

Setup:
       Openbsd 3.5 snapshot
       grub2 (current cvs)

If I'm reading the instruction files correctly, cvs grub is supposed
to support openbsd.

However, I've been unable to install grub using either grub-install
or setup.  I get an error 'unable to mount partition'

I'm able to boot the os from a grub floppy with no problems.
   grub> rootnoverify (hd0,0)
   grub> chainloader +1
   grub> boot
does that job without problems

However if I try to install grub directly onto (hd0) it fails:
The sequence I see goes like this:

Insert floppy disk with grub installed on it.

At grub command line:

  find /grub/grub.conf  (to verify root partition)

  (hd0,1,a)

  root (hd0,1)

  setup (hd0)
   Cannot mount selected partition

  setup (hd0,1)
    Cannot mount selected partition

Am I correct in thinking grub can be installed onto a disk containing
openbsd?  If so, how is it done?



