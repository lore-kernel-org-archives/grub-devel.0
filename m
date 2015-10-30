Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsBdD-0001HJ-15
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 11:30:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kostix+git@007spb.ru>) id 1ZsAka-0001zI-A5
	for grub-devel@gnu.org; Fri, 30 Oct 2015 10:33:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kostix+git@007spb.ru>) id 1ZsAkW-0001xH-AO
	for grub-devel@gnu.org; Fri, 30 Oct 2015 10:33:52 -0400
Received: from mailhub.007spb.ru ([84.204.203.130]:33979)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kostix+git@007spb.ru>)
	id 1ZsAkM-0001rL-I6; Fri, 30 Oct 2015 10:33:38 -0400
Received: from tigra.domain007.com ([192.168.2.102])
	by mailhub.007spb.ru (8.14.3/8.14.3/Debian-5+lenny1) with SMTP id
	t9UEX4md016739; Fri, 30 Oct 2015 17:33:05 +0300
Date: Fri, 30 Oct 2015 17:33:04 +0300
From: Konstantin Khomoutov <kostix+git@007spb.ru>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Re: Anonymous commit (empty Author and Committer)
Message-Id: <20151030173304.b199c558199149fea057dc86@domain007.com>
In-Reply-To: <56337DF8.5050802@gmail.com>
References: <56337DF8.5050802@gmail.com>
X-Mailer: Sylpheed 3.5.0beta1 (GTK+ 2.24.25; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 84.204.203.130
X-Mailman-Approved-At: Fri, 30 Oct 2015 11:30:17 -0400
Cc: The development of GRUB 2 <grub-devel@gnu.org>, git@vger.kernel.org,
	savannah-users@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Oct 2015 14:33:57 -0000

On Fri, 30 Oct 2015 17:26:00 +0300
Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> See 
> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=206676601eb853fc319df14cd3398fbdfde665ac
> 
> I was not even aware that this is possible. Is there anything on
> server side that can prevent it?

A hook running on "update" event could check the commits being pushed
and reject the update if some commit among those does not pass the
necessary checks.

Please see the githooks(5) manual page.

