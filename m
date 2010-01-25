Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZJpF-00051N-5G
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZJpC-0004xS-SO
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZJp8-0004pH-1P
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:30 -0500
Received: from [199.232.76.173] (port=35485 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZJp7-0004op-Re
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:25 -0500
Received: from mx20.gnu.org ([199.232.41.8]:44719)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NZJp7-0004qQ-2c
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:25 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZJp6-0008Ch-Cv
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:57:24 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZJp5-0006xP-5T
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:57:23 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZJp4-0003eL-L3
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:57:22 +0100
Date: Mon, 25 Jan 2010 08:57:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100125075722.GH13584@thorin>
References: <d019d53c1001180745g7deb2d02n51b371b0f2b6d5d@mail.gmail.com>
	<d019d53c1001222109p3237329an85dfceeb2824d115@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c1001222109p3237329an85dfceeb2824d115@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] [RESEND] GRUB script lexer rewrite using flex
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
X-List-Received-Date: Mon, 25 Jan 2010 07:57:31 -0000

On Sat, Jan 23, 2010 at 10:39:47AM +0530, BVK Chaitanya wrote:
> Attached is the updated patch with changes as per review comments (by
> phcoder).  With these changes sh.mod file size is reduced from 38K to
> 28K :-)

Very nice!  But I thought the flex-based rewrite would involve some size
increase.  Has this changed, or I'm missing something?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


