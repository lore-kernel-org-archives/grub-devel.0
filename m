Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAEio-0004ki-F5
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2004 17:32:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAEim-0004js-R2
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:32:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAEik-0004j3-Ih
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:32:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAEik-0004j0-Di
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:32:14 -0400
Received: from [193.45.208.6] (helo=griffin.skarpodata.com)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1CAEcW-0007gR-4t
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:25:48 -0400
Received: from bushwacker (183.201.216.81.s-s.siw.siwnet.net [81.216.201.183])
	by griffin.skarpodata.com (8.12.10/8.12.10) with SMTP id
	i8MMqL8c004089; Thu, 23 Sep 2004 00:52:21 +0200
Date: Wed, 22 Sep 2004 23:25:41 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20040922232541.1548e7ee.jrydberg@night.trouble.net>
In-Reply-To: <20040922204335.GA13571@artax.karlin.mff.cuni.cz>
References: <20040922204335.GA13571@artax.karlin.mff.cuni.cz>
X-Mailer: Sylpheed version 0.9.1 (GTK+ 1.2.10; i386-redhat-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Cc: 
Subject: Re: hostfs patch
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
X-List-Received-Date: Wed, 22 Sep 2004 21:32:17 -0000

Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> wrote:

: So here is the promised hosfs patch.

One idea: What about adding support from hostfs to, say Bochs, or 
a PCC simulator? Then you can run GRUB in its "correct" environment,
and still access the host file system.

~j


