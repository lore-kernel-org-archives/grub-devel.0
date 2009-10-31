Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4JIj-0000Wm-8m
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 15:07:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4JIh-0000WQ-Sr
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:07:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4JId-0000U3-70
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:07:47 -0400
Received: from [199.232.76.173] (port=35060 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4JIc-0000Tw-RD
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:07:42 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50258 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4JIc-0006gd-AV
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:07:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4JIW-0006J8-4L
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:07:38 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4JIS-00076E-Ed
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:07:32 +0100
Date: Sat, 31 Oct 2009 20:07:32 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091031190732.GA27249@thorin>
References: <20091024130600.GA29752@thorin> <4AEC83E2.20406@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AEC83E2.20406@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Experimental branch of GRUB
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
X-List-Received-Date: Sat, 31 Oct 2009 19:07:48 -0000

On Sat, Oct 31, 2009 at 07:37:22PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> 1) Use separate ChangeLog file for experimental features. E.g. I'll use
> ChangeLog.mips for my mips branch. No need to mention all the history,
> only what needs to be put when feature is merged back in mainline.

Since you suggested this earlier on IRC, I tentatively used
"ChangeLog.experimental" for the existing changelog entries when restoring
the repository.  But feel free to change that.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


