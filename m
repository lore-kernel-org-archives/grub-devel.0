Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hy4Ls-00065u-Hn
	for mharc-grub-devel@gnu.org; Tue, 12 Jun 2007 07:15:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hy4Lq-00065J-N3
	for grub-devel@gnu.org; Tue, 12 Jun 2007 07:15:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hy4Lp-00064x-ED
	for grub-devel@gnu.org; Tue, 12 Jun 2007 07:15:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hy4Lp-00064u-8I
	for grub-devel@gnu.org; Tue, 12 Jun 2007 07:15:53 -0400
Received: from smtp01.maxnet.net.nz ([202.89.32.6])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1Hy4Lo-0007GO-MB
	for grub-devel@gnu.org; Tue, 12 Jun 2007 07:15:53 -0400
Received: from [192.168.2.113] (port166-126.ubs.maxnet.net.nz [203.89.166.126])
	by smtp01.maxnet.net.nz (Postfix) with ESMTP id 812B87334B9
	for <grub-devel@gnu.org>; Tue, 12 Jun 2007 23:15:47 +1200 (NZST)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20070611181307.GA31726@aragorn>
References: <20070611181307.GA31726@aragorn>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Tue, 12 Jun 2007 23:14:33 +1200
Message-Id: <1181646873.7885.10.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.2 
Content-Transfer-Encoding: 7bit
X-detected-kernel: Linux 2.4-2.6
Subject: Re: Some comments on grub2 on gutsy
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
X-List-Received-Date: Tue, 12 Jun 2007 11:15:54 -0000

On Mon, 2007-06-11 at 20:13 +0200, Robert Millan wrote:
> > On the GRUB menu apart from the regular entries there is also a
> > chainload to GRUB 2. When I enter that I get a menu similar to GRUB
> > menu but without any entries. Dunno why it is there, can anybody
> > explain ?
> > 
> > This is just a comment on how it looks on gutsy, nothing else, sorry
> > if its out of line of context of the mailing list.
> 
> If you mean to use the Debian package, please get the official one from
> debian sid (rebuilding if necessary).  This looks like an update-grub issue,
> but I can't really tell since I don't know if the package has been modified
> (or how).
> 
Apparently if grub2 is installed on a debian system which has
grub-legacy installed as the default bootloader, if you do and update
grub, it automagically adds the chainload to grub2. 
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



