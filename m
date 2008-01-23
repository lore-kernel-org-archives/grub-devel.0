Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHkMW-0001c8-55
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 13:30:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHkMU-0001bK-4O
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:30:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHkMT-0001b8-Ie
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:30:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHkMT-0001b5-CW
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:30:09 -0500
Received: from durga.via.ecp.fr ([138.195.130.75])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <dionoea@via.ecp.fr>) id 1JHkMT-0003qC-3z
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:30:09 -0500
Received: from localhost (durga.via.ecp.fr [127.0.0.1])
	by durga.via.ecp.fr (Postfix) with ESMTP id 8233C4B03B
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 19:30:04 +0100 (CET)
X-Virus-Scanned: by amavisd-new-2.4.2 (20060627) (Debian) at via.ecp.fr
Received: from durga.via.ecp.fr ([127.0.0.1])
	by localhost (durga.via.ecp.fr [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id VtD7p-4Ci0KS for <grub-devel@gnu.org>;
	Wed, 23 Jan 2008 19:30:04 +0100 (CET)
Received: from zen.via.ecp.fr (zen.via.ecp.fr [138.195.130.72])
	by durga.via.ecp.fr (Postfix) with ESMTP id 69EDD4B00A
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 19:30:04 +0100 (CET)
Received: by zen.via.ecp.fr (Postfix, from userid 10118)
	id 6638141A2; Wed, 23 Jan 2008 19:30:04 +0100 (CET)
Date: Wed, 23 Jan 2008 19:30:04 +0100
From: Antoine Cellerier <dionoea+grub@via.ecp.fr>
To: grub-devel@gnu.org
Message-ID: <20080123183004.GA19087@via.ecp.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Incomplete file listing with reiserfs partition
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
X-List-Received-Date: Wed, 23 Jan 2008 18:30:10 -0000

Hello,

I've been trying to use grub2 with a reiserfs partition and noticed that
it couldn't find all my files and folders. nyu and marco_g on IRC
suggested that I send a small test case. So here it comes.

The attached disk-image.bz2 file is a 100 MB reiserfs partition with
folders 1, 2, 3, etc up to 199. When listing the folders in grub-emu
using ls (hd1)/ it only lists folders up to 163.

  grub> ls (hd1)/164
  error: file not found

Thanks for your help,

(Looks like the first version of the email with the attached diskimage
didn't make it, so here it is:
http://people.videolan.org/~dionoea/disk-image.bz2 . It's only 57KB
compressed)

-- 
Antoine Cellerier
dionoea


