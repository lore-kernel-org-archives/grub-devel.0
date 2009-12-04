Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGfvA-0001f6-T3
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 16:42:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGfv9-0001dj-Ei
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:42:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGfv4-0001Yg-Nl
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:42:35 -0500
Received: from [199.232.76.173] (port=33754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGfv4-0001YQ-Gv
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:42:30 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39952 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGfv4-0007Iv-1n
	for grub-devel@gnu.org; Fri, 04 Dec 2009 16:42:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfv2-0003qa-Eb
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:42:28 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGfv1-0000gk-R1
	for grub-devel@gnu.org; Fri, 04 Dec 2009 22:42:27 +0100
Date: Fri, 4 Dec 2009 22:42:27 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091204214227.GQ1528@thorin>
References: <d019d53c0912032312s47a371e8ie2672102333ca9a4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c0912032312s47a371e8ie2672102333ca9a4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Syntax checker for GRUB script config file
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2009 21:42:36 -0000

On Fri, Dec 04, 2009 at 07:12:12AM +0000, BVK wrote:
> Hi,
> 
> 
> 
> Attached patch (experimental) adds a new tool, grub-script-check, that
> can be used to check grub.cfg file syntax.  Idea is to use this tool
> during update-grub to catch any syntax errors and reject the update.
> 
> This tool uses the same parsing code as the normal mode script engine,
> except that it doesn't (cannot) execute any commands.  Let me know
> your comments.

Excellent idea.

> As part of this tool, I found few bugs in parser.y script and is
> updated as necessary.  Basically, current parser.y can parse only one
> menuentry or function command (and expects an $end after '}'), which
> is wrong because grub.cfg contains multiple function/menuentry
> definitions.  This was raising a syntax error, which is fixed by
> modifying the gammar to support multiple menuentry/function commands.

Could you send this as a separate patch?

Also, if you can, please use text/plain attachments, this makes it easier
to review with context replies.

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


