Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B56mV-0008EZ-Bd
	for mharc-grub-devel@gnu.org; Sun, 21 Mar 2004 12:30:39 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B56mR-0008Bo-8z
	for grub-devel@gnu.org; Sun, 21 Mar 2004 12:30:35 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B56lq-0007yk-Qv
	for grub-devel@gnu.org; Sun, 21 Mar 2004 12:30:30 -0500
Received: from [62.21.238.74] (helo=pc-jeroen)
	by monty-python.gnu.org with esmtp (TLSv1:RC4-SHA:128) (Exim 4.30)
	id 1B56lq-0007xq-EQ
	for grub-devel@gnu.org; Sun, 21 Mar 2004 12:29:58 -0500
Received: from jeroen by pc-jeroen with local (Exim 4.30) id 1B56lg-0000jC-JY
	for grub-devel@gnu.org; Sun, 21 Mar 2004 18:29:48 +0100
Date: Sun, 21 Mar 2004 18:29:48 +0100
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040321172948.GA2718@dekkers.cx>
References: <871xnocv87.fsf@marco.marco-g.com>
	<200403211744.57977.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200403211744.57977.okuji@enbug.org>
User-Agent: Mutt/1.5.5.1+cvs20040105i
From: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: Bug tracker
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
X-List-Received-Date: Sun, 21 Mar 2004 17:30:37 -0000

On Sun, Mar 21, 2004 at 05:44:57PM +0100, Yoshinori K. Okuji wrote:
> So I think the oldest method is the best: just having a file named BUGS. 
> If you want to refer to mails related to a bug, you can write a URL of 
> the list archive. If you use YAML <http://yaml.org/> as the format, it 
> would be easy to write a helper application for it.
> 
> What do you think?

It's fine by me. I just quickly looked at YAML, but I'm not sure
whether we need that. For me, a file formatted according to Emacs
Outline Mode is actually enough.

-- 
Jeroen Dekkers


