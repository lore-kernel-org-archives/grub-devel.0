Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BaCvA-0004XC-Tc
	for mharc-grub-devel@gnu.org; Tue, 15 Jun 2004 08:20:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BaCvA-0004WN-6l
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:20:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BaCv8-0004UK-II
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:20:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BaCv8-0004U3-Fm
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:20:06 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BaCu9-0004Sj-Rc
	for grub-devel@gnu.org; Tue, 15 Jun 2004 08:19:06 -0400
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8DD46F0D47A2
	for <grub-devel@gnu.org>; Tue, 15 Jun 2004 07:52:26 -0400 (EDT)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Tue, 15 Jun 2004 13:56:21 +0200
User-Agent: KMail/1.6.1
References: <20040612012857.GA8860@artax.karlin.mff.cuni.cz>
In-Reply-To: <20040612012857.GA8860@artax.karlin.mff.cuni.cz>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200406151356.21353.okuji@enbug.org>
Subject: Re: grub-setup on unmounted fs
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
X-List-Received-Date: Tue, 15 Jun 2004 12:20:08 -0000

On Saturday 12 June 2004 03:28, Tomas Ebenlendr wrote:
> Here is grub-setup.c patch (diff -u). It implements option '-X'
> (direct access to disk) which reads boot.img and core.img by grub
> filesystem and writes first two sectors of core.img by direct writing
> these sectors to disk. (because grub_disk_write() exists and works)

Is it difficult to determine if direct access should be used 
automatically?

Okuji


