Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fi68r-00061S-Hq
	for mharc-grub-devel@gnu.org; Mon, 22 May 2006 04:51:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fi68p-00060J-9N
	for grub-devel@gnu.org; Mon, 22 May 2006 04:51:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fi68n-0005zv-Jg
	for grub-devel@gnu.org; Mon, 22 May 2006 04:51:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fi68n-0005zs-Cs
	for grub-devel@gnu.org; Mon, 22 May 2006 04:51:53 -0400
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fi6Ck-0007it-DT
	for grub-devel@gnu.org; Mon, 22 May 2006 04:55:58 -0400
Received: by meta.morph.sk (Postfix, from userid 1018)
	id 7A841734; Mon, 22 May 2006 10:51:47 +0200 (CEST)
Date: Mon, 22 May 2006 10:51:46 +0200
From: Lubomir Kundrak <lkundrak@skosi.org>
To: grub-devel@gnu.org
Message-ID: <20060522085146.GC70384@meta.morph.sk>
Mail-Followup-To: Lubomir Kundrak <lkundrak@skosi.org>, grub-devel@gnu.org
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.4.2.1i
Subject: Remote debugging GRUB over a serial line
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
X-List-Received-Date: Mon, 22 May 2006 08:51:55 -0000

Hi!

For those who are interested, here's gdb remote stub
for debugging over serial line.

http://netbsd.sk/~lkundrak/misc/grub2-gdb/grub2-gdb-stub.diff

This week I'll try to clean up the code, so don't
expect it to be particularly good yet.

I also added a paragraph on remote debugging to the howto
http://netbsd.sk/~lkundrak/misc/grub2-gdb/howto.html
 
-- 
  o	Lubomir Kundrak
 *O*	<lkundrak@skosi.org>, http://skosi.org/~lkundrak/
 (_)	SKOSI -- Slovak OpenSource Initiative


