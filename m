Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M14pU-00053Z-6K
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 16:32:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M14pS-00052m-Kl
	for grub-devel@gnu.org; Mon, 04 May 2009 16:31:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M14pO-00050o-3k
	for grub-devel@gnu.org; Mon, 04 May 2009 16:31:58 -0400
Received: from [199.232.76.173] (port=41281 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M14pN-00050j-Ss
	for grub-devel@gnu.org; Mon, 04 May 2009 16:31:53 -0400
Received: from aybabtu.com ([69.60.117.155]:44107)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M14pN-0003Mi-Hj
	for grub-devel@gnu.org; Mon, 04 May 2009 16:31:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M14bt-0000qt-Ef
	for grub-devel@gnu.org; Mon, 04 May 2009 22:17:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M14pK-0001kI-T2
	for grub-devel@gnu.org; Mon, 04 May 2009 22:31:50 +0200
Date: Mon, 4 May 2009 22:31:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504203150.GB6649@thorin>
References: <20090504161048.GA16967@thorin>
	<ca0f59980905041040y5dc9ca70h1482a1d70124a091@mail.gmail.com>
	<d7ead6de0905041052m5fbd128bn75547f4a15f0fb08@mail.gmail.com>
	<20090504180015.GB18301@thorin>
	<ca0f59980905041200y35757cdeob8fb47a855a74c1a@mail.gmail.com>
	<ca0f59980905041215i5c6fcf9ele2e286dc1bd932a3@mail.gmail.com>
	<ca0f59980905041244u67cbe22avb221e67f55ff1484@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980905041244u67cbe22avb221e67f55ff1484@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Copyright lines not being updated!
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
X-List-Received-Date: Mon, 04 May 2009 20:31:58 -0000

On Tue, May 05, 2009 at 03:44:27AM +0800, Bean wrote:
> Hi,
> 
> git users can add this at the beginning of .git/hooks/pre-commit to
> run the copyright update test before committing:
> 
> L1=`git diff --cached --stat 2>/dev/null | gawk '{ if (($2 == "|") &&
> ($3 > 5)) print $1}'`
> L2=`grep -lie "Copyright (C).*\(199[0-9]\|200[^9]\) *Free" $L1 2>/dev/null`
> 
> if test ! -z $L2 ; then
>  	echo You should update copyright information for the following files:
> 	git diff --cached --stat $L2 2>/dev/null
> 	exit 1
> fi

Note that copyright lines don't _always_ have to be updated.  It's
detrimental to do it when there's no need (bogus copyright assertions
weaken the legitimate ones).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


