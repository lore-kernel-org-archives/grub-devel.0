Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7WTA-0001H1-GJ
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 05:52:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7WT8-0001Gw-S9
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:52:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7WT7-0001Gk-DG
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:52:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7WT7-0001Gh-Ae
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:52:53 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7WNN-00059l-CO
	for grub-devel@gnu.org; Wed, 15 Sep 2004 05:46:57 -0400
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C835DF54F85A
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 11:46:56 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 15 Sep 2004 11:47:13 +0200
User-Agent: KMail/1.6.1
References: <874qm29gyk.fsf@marco.marco-g.com>
	<87llfcpdyf.fsf@marco.marco-g.com>
In-Reply-To: <87llfcpdyf.fsf@marco.marco-g.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200409151147.13857.okuji@enbug.org>
Subject: Re: Normal mode linux and multiboot loaders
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
X-List-Received-Date: Wed, 15 Sep 2004 09:52:55 -0000

On Wednesday 15 September 2004 02:34, Marco Gerards wrote:
> Now I have tested this a bit more.  I found a small problem with
> fshelp and the command line parser when using GNU/Hurd.  Because
> everything can be used as multiboot argument I disabled the argument
> parser for this command.  I've also disabled the code that replace
> environment variables because GNU/Hurd uses variables with the same
> syntax in its bootscripts and it conflicts. :/

Honestly speaking, I think Hurd should change. Since arguments to a 
Multiboot kernel do not have to be shell-like, Hurd can use a very 
different way, while GRUB has a good reason to behave like a shell.

For example, Ruby uses #{...} for substitutions in strings. Hurd can use 
the same, and this does not conflict with GRUB. Or, Python's %(...)s is 
also nice.

If Hurd does not want to change, you should quote arguments rather than 
changing the semantics. I don't like inconsistency.

> I can upload a GRUB 2 floppy somewhere including a grub.cfg and GRUB
> 2 patched with this patch so people can test GRUB 2.  Please tell me
> if you want that and I will do so.

I don't think binary distributions are useful at the moment, since GRUB 
2 is not stable. But it is nice to provide a script to make an image 
easily.

Okuji


