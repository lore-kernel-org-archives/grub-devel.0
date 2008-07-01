Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDk5z-0000Ne-Sg
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 13:56:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDk5y-0000M7-2L
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:56:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDk5x-0000Lk-F2
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:56:49 -0400
Received: from [199.232.76.173] (port=52151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDk5x-0000Lh-Af
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:56:49 -0400
Received: from aybabtu.com ([69.60.117.155]:50427)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KDk5x-0003jm-6Y
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:56:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KDk2D-0004Qe-HI; Tue, 01 Jul 2008 19:52:58 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KDk5I-000257-5P; Tue, 01 Jul 2008 19:56:08 +0200
Date: Tue, 1 Jul 2008 19:56:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub developers mailing list <grub-devel@gnu.org>,
	488840-forwarded@bugs.debian.org
Message-ID: <20080701175607.GB26400@thorin>
References: <20080701165537.GA7695@piper.oerlikon.madduck.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080701165537.GA7695@piper.oerlikon.madduck.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: grub kernel flavours (feature proposal)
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
X-List-Received-Date: Tue, 01 Jul 2008 17:56:50 -0000

On Tue, Jul 01, 2008 at 06:55:37PM +0200, martin f krafft wrote:
> Dear grub developers,
> 
> Debian's grub1 had a nice feature where its update-grub script would
> create additional stanzas with different arguments for each kernel
> it found. You configured it like this:
> 
>   ## altoption boot targets option
>   ## multiple altoptions lines are allowed
>   ## e.g. altoptions=(extra menu suffix) extra boot options
>   ##      altoptions=(single-user) single
>   # altoptions=(single-user) single
>   # altoptions=(rootdelay) rootdelay=10
> 
> and this would cause three stanzas for each kernel version to be
> created, each with a different kernel line.
> 
> With grub2, I note how /etc/grub.d/10_linux hardcodes that there
> should be a plain and a single-user stanza for each kernel. Someone
> has recently requested for this to be optional[0].
> 
> 0. http://bugs.debian.org/476536
> 
> Instead, I propose to handle single-user mode via functionality
> similar to what Debian had for grub1[1].
> 
> 1. http://bugs.debian.org/488840
> 
> I'd be willing to have a go at this, but I can't quite decide/figure
> out where to configure these altoptions/flavours. Any ideas?

The usual way to alter behaviour of our update-grub add-ons is to define
variables in /etc/default/grub.  However, what you want to do can result
in a quite complicated layout (I suppose we'll have to live with that).

Also, note that we intend to support gettextization of "single-user"
someday..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


