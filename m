Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GC43S-0005ER-5x
	for mharc-grub-devel@gnu.org; Sat, 12 Aug 2006 20:42:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GC43Q-0005B8-Am
	for grub-devel@gnu.org; Sat, 12 Aug 2006 20:42:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GC43O-000587-Q9
	for grub-devel@gnu.org; Sat, 12 Aug 2006 20:42:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GC43O-00057t-Kc
	for grub-devel@gnu.org; Sat, 12 Aug 2006 20:42:10 -0400
Received: from [207.69.195.72] (helo=pop-sarus.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GC48r-0005XO-SI
	for grub-devel@gnu.org; Sat, 12 Aug 2006 20:47:49 -0400
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.103])
	by pop-sarus.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GC43K-00069I-00
	for grub-devel@gnu.org; Sat, 12 Aug 2006 20:42:07 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87mzaahr96.fsf@night.trouble.net>
References: <87mzaahr96.fsf@night.trouble.net>
Content-Type: text/plain
Date: Sat, 12 Aug 2006 19:42:01 -0500
Message-Id: <1155429721.13277.0.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.2 (2.6.2-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] Let GCC generate deps with -MD.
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
X-List-Received-Date: Sun, 13 Aug 2006 00:42:12 -0000

On Sat, 2006-08-12 at 18:07 +0200, Johan Rydberg wrote:
> 
> Instead of generating the dependencies separately it can be done the
> first time a file is compiled, with the -MD option to GCC.  

Just curious... does this solve the problem that occurs when you delete
a .c file?

-Hollis



