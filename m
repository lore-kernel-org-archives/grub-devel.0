Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GubwH-0006nl-Hg
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 16:46:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GubwG-0006mo-6v
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:46:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GubwD-0006kv-Eq
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:46:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GubwD-0006kc-10
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:46:53 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GubwD-0004lW-0Q
	for grub-devel@gnu.org; Wed, 13 Dec 2006 16:46:53 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 1EFFE3CD0BB20
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 01:44:28 +0100 (CET)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id F11453CD0BB18
	for <grub-devel@gnu.org>; Thu, 14 Dec 2006 01:44:27 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 13 Dec 2006 22:46:50 +0100
User-Agent: KMail/1.8.2
References: <20061022144651.GD6928@fencepost>
	<200610281547.09771.okuji@enbug.org>
	<20061213133130.GI19641@fencepost>
In-Reply-To: <20061213133130.GI19641@fencepost>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200612132246.50854.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.101583, version=0.17.2
Subject: Re: Conditionally building `grub-emu'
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
X-List-Received-Date: Wed, 13 Dec 2006 21:46:56 -0000

On Wednesday 13 December 2006 14:31, Thomas Schwinge wrote:
> > > On request / suggestion / whatever ;-) of Marco I created the following
> > > patch.  Its origin: I was trying to build GRUB2 on a system where no
> > > (n)curses header files were installed (which configure even detected
> > > correctly, but didn't complain about it) and then the build stopped
> > > with an error when building `grub-emu''s object files.  As `grub-emu'
> > > is considered to ``only'' be a debugging tool, the patch disables it
> > > for a default build (and thusly also avoids the (n)curses dependency
> > > for a default build).
> >
> > This patch is good. But we need a copyright assignment to apply it. I
> > will send another mail to you later.
>
> This has been resolved some time ago, so you could now install that patch
> (or enable me to do it).

Thanks. As I am quite lazy, I've added you to the members. Could you check it 
in yourself?

Okuji


