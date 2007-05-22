Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HqZRb-0004oO-NJ
	for mharc-grub-devel@gnu.org; Tue, 22 May 2007 14:50:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HqZRa-0004ml-0f
	for grub-devel@gnu.org; Tue, 22 May 2007 14:50:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HqZRZ-0004mN-9B
	for grub-devel@gnu.org; Tue, 22 May 2007 14:50:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HqZRZ-0004mK-2U
	for grub-devel@gnu.org; Tue, 22 May 2007 14:50:49 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HqZRY-0006ow-Jq
	for grub-devel@gnu.org; Tue, 22 May 2007 14:50:48 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HqZRV-00008z-RN
	for grub-devel@gnu.org; Tue, 22 May 2007 20:50:46 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HqZTe-0003G9-PG
	for grub-devel@gnu.org; Tue, 22 May 2007 20:52:58 +0200
Date: Tue, 22 May 2007 20:52:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070522185258.GA12275@aragorn>
References: <87ejlat420.fsf@lab.ossystems.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ejlat420.fsf@lab.ossystems.com.br>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Moving to another SCM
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
X-List-Received-Date: Tue, 22 May 2007 18:50:50 -0000

On Mon, May 21, 2007 at 03:38:47PM -0300, Otavio Salvador wrote:
> Hello,
> 
> I'd like to ask if GRUB is planning to move to another SCM?
> 
> I've been using GIT for a while and it looks great for the kinda of
> work done at GRUB since there're a lot of people working together and
> sometimes a feature need some time to get mature enough to be merged
> in and this fits very well how GIT is used.
> 
> There's any plans for it? What's the options that current developers
> have in mind?

I'm not very familiar with GIT, although my understanding is that it has
advantages related to branching and also a nice regression test feature.

Also, for distributors for Debian, it seems to be useful since the Debian
package can be considered a branch from official GRUB in the SCM itself.

Anyway, I find CVS very awkward to work with.  I tend to agree with Otavio
that a change would be a good thing (be it to git, svn...).

Just my 0.02.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


