Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FfJDr-00052r-D3
	for mharc-grub-devel@gnu.org; Sun, 14 May 2006 12:13:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FfJDq-000515-Bz
	for grub-devel@gnu.org; Sun, 14 May 2006 12:13:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FfJDo-0004yj-Bk
	for grub-devel@gnu.org; Sun, 14 May 2006 12:13:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FfJDo-0004yZ-57
	for grub-devel@gnu.org; Sun, 14 May 2006 12:13:32 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FfJG1-00079b-T9
	for grub-devel@gnu.org; Sun, 14 May 2006 12:15:50 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 979403C000F44
	for <grub-devel@gnu.org>; Sun, 14 May 2006 19:40:44 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 6E5813C000F42
	for <grub-devel@gnu.org>; Sun, 14 May 2006 19:40:44 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 14 May 2006 18:13:26 +0200
User-Agent: KMail/1.8.2
References: <1147008423.5354.1.camel@localhost>
	<40121130-B532-4E5C-9DC2-71E3178DF2D0@laposte.net>
	<87iro8ptet.wl%jeroen@vrijschrift.org>
In-Reply-To: <87iro8ptet.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200605141813.26370.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500185, version=0.17.2
Subject: Re: [PATCH] Give an error if curses isn't found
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
X-List-Received-Date: Sun, 14 May 2006 16:13:34 -0000

On Sunday 14 May 2006 16:34, Jeroen Dekkers wrote:
> We already check for it, but we just continue when we don't find
> it. Configure should abort when it doesn't find curses however. This
> patch gives you an error message when the curses library isn't
> found.

I'm not sure if this is a good idea. Isn't it better to just skip the 
compilation of grub-emu, since grub-emu is not really necessary? Marco, what 
is your opinion?

Okuji


