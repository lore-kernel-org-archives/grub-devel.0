Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GYlS7-0001Df-Qj
	for mharc-grub-devel@gnu.org; Sat, 14 Oct 2006 11:29:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GYlS5-0001Cz-Od
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:29:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GYlS4-0001BQ-Bo
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:29:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GYlS4-0001BN-4V
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:29:28 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GYlal-0006FX-CQ
	for grub-devel@gnu.org; Sat, 14 Oct 2006 11:38:27 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id CCF193CC5156E
	for <grub-devel@gnu.org>; Sat, 14 Oct 2006 20:00:59 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id AB5823CC5156D
	for <grub-devel@gnu.org>; Sat, 14 Oct 2006 20:00:59 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 14 Oct 2006 17:29:26 +0200
User-Agent: KMail/1.8.2
References: <87fye2swwa.fsf@xs4all.nl> <200610132213.34486.okuji@enbug.org>
	<878xjkrkqx.fsf@xs4all.nl>
In-Reply-To: <878xjkrkqx.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200610141729.26325.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.261583, version=0.17.2
Subject: Re: Scripting (IMPORTANT!)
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
X-List-Received-Date: Sat, 14 Oct 2006 15:29:29 -0000

On Friday 13 October 2006 23:03, Marco Gerards wrote:
> It's good you mention this, because it's exactly the discussion I want
> to start.  The question here is: How do we want to deal with the
> `for'?
>
> In bash it iterates over all arguments.  The wildcards are expanded by
> the shell and thus it just has a look at its arguments.  The question
> here is, do we want to deal with wildcards?  It makes the code more
> complex and I think there is little gain.
>
> For GRUB I think some kind of iterators are more useful.  In that case
> you can write a module to iterate over certain data.  For example over
> files, disks, partitions, terminals or whatever.  It leaves the bash
> syntax, but it is more useful in our case and modular.

If you make this feature only for "for", the behavior would be not intuitive 
for the user. For instance, if "echo" does not interpret wildcards, we would 
hear the same question, "Why doesn't this work?", again and again. Also, It 
sounds really ugly to interpret wildcards in each command.

Okuji


