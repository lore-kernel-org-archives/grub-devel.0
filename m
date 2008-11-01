Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwFsX-0001iP-2Y
	for mharc-grub-devel@gnu.org; Sat, 01 Nov 2008 08:46:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwFsV-0001gA-MK
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:46:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwFsT-0001dl-PV
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:46:54 -0400
Received: from [199.232.76.173] (port=36281 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwFsT-0001df-N0
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:46:53 -0400
Received: from aybabtu.com ([69.60.117.155]:35411)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KwFsT-0007kx-8n
	for grub-devel@gnu.org; Sat, 01 Nov 2008 08:46:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KwFsB-0006yX-Jv
	for grub-devel@gnu.org; Sat, 01 Nov 2008 13:46:36 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KwFrm-0006EO-4j
	for grub-devel@gnu.org; Sat, 01 Nov 2008 13:46:10 +0100
Date: Sat, 1 Nov 2008 13:46:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081101124610.GB14721@thorin>
References: <87y711o7z5.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87y711o7z5.fsf@jidanni.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: too many commands, "help" output rolls of screen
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
X-List-Received-Date: Sat, 01 Nov 2008 12:46:56 -0000

On Tue, Oct 07, 2008 at 03:10:22AM +0800, jidanni@jidanni.org wrote:
> The top two lines of
> grub> help
> output will roll off the standard sized console. Please remove some
> commands so there aren't so many that they roll off the screen.

'set pager=1' solves this.  Btw, should we make it the default?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


