Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQTVQ-0005C1-Ih
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 16:51:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQTVN-00057J-PZ
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:51:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQTVL-00052y-R4
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:51:40 -0400
Received: from [199.232.76.173] (port=34078 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQTVL-00052b-Kn
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:51:39 -0400
Received: from gateway05.websitewelcome.com ([67.18.16.77]:41031)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KQTVL-0004RX-6D
	for grub-devel@gnu.org; Tue, 05 Aug 2008 16:51:39 -0400
Received: (qmail 1083 invoked from network); 5 Aug 2008 21:02:19 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway05.websitewelcome.com with SMTP; 5 Aug 2008 21:02:19 -0000
Received: from spk.venturedesignservices.com ([65.61.115.34]:20160
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KQTVG-0006M1-I9
	for grub-devel@gnu.org; Tue, 05 Aug 2008 15:51:34 -0500
Date: Tue, 5 Aug 2008 13:50:21 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080805135021.55c9a2e8@gibibit.com>
In-Reply-To: <20080805201403.GD1113@thorin>
References: <20080805074229.3e5862c5@gibibit.com>
	<20080805201403.GD1113@thorin>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH][RFC] gdb support in GRUB build system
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
X-List-Received-Date: Tue, 05 Aug 2008 20:51:42 -0000

On Tue, 5 Aug 2008 22:14:03 +0200
Robert Millan <rmh@aybabtu.com> wrote:

> On Tue, Aug 05, 2008 at 07:42:29AM -0700, Colin D Bennett wrote:
> > 
> > We could make it a 'configure' option like '--enable-debug' or
> > something, but it seems like minimal overhead to generate the .elf
> > files for gdb in addition to "real" GRUB files.
> 
> I'd favour the --enable-debug.  Even if it's a small overhead, it
> becomes a big problem when you are out of space and need to start
> looking around to see what can be shaved off.

In that case, should --enable-debug be the default, or --disable-debug?

Colin


