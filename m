Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B2ZtO-00006N-LN
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2004 12:59:18 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B2ZtM-00005Y-IE
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:59:16 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B2Zsq-0008I9-Qt
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:59:15 -0500
Received: from [62.21.237.13] (helo=pc-jeroen)
	by monty-python.gnu.org with esmtp (TLSv1:RC4-SHA:128) (Exim 4.30)
	id 1B2Zsq-0008Hw-EU
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:58:44 -0500
Received: from jeroen by pc-jeroen with local (Exim 4.30) id 1B2Zsi-0004lA-7K
	for grub-devel@gnu.org; Sun, 14 Mar 2004 18:58:36 +0100
Date: Sun, 14 Mar 2004 18:58:36 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040314175836.GA17816@dekkers.cx>
References: <20040314115054.GA16146@dekkers.cx>
	<200403141829.32769.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200403141829.32769.okuji@enbug.org>
User-Agent: Mutt/1.5.5.1+cvs20040105i
From: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: Small cleanup patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 14 Mar 2004 17:59:17 -0000

On Sun, Mar 14, 2004 at 06:29:32PM +0100, Yoshinori K. Okuji wrote:
> On Sunday 14 March 2004 12:50, Jeroen Dekkers wrote:
> >       * fs/fat.c (log2): Change name to grub_log2. All callers 
> changed.
> 
> This should be written like this:
> 
>         * fs/fat.c (log2): Renamed to ...
>         (grub_log2): ... this.
>         All callers changed.
> 
> This is the traditional in GRUB.

Ok.
 
> BTW, I think this function should be named fat_log2 rather than
> grub_log2, because it's local. Or, is it better to define this globally
> in somewhere else?

I renamed it to fat_log2.
 
> The other changes are very good.

I committed the changes. I don't have any patches outstanding
anymore, you don't have to wait for me to change the filenames.

-- 
Jeroen Dekkers


