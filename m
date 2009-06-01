Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB858-0004We-Mq
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB856-0004TB-2I
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB851-0004OC-H6
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:39 -0400
Received: from [199.232.76.173] (port=50547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB850-0004NR-FQ
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:34 -0400
Received: from mx20.gnu.org ([199.232.41.8]:4692)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <James.Jarvis@ed.ac.uk>)
	id 1MB84z-0004T5-VG
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:34 -0400
Received: from nougat.ucs.ed.ac.uk ([129.215.13.205])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1MB84n-0006LZ-JX
	for grub-devel@gnu.org; Mon, 01 Jun 2009 10:01:21 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by nougat.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n51E0ntF012814
	for <grub-devel@gnu.org>; Mon, 1 Jun 2009 15:00:49 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n51E0n54028947
	for <grub-devel@gnu.org>; Mon, 1 Jun 2009 15:00:49 +0100 (BST)
Message-ID: <4A23DF11.9020505@ed.ac.uk>
Date: Mon, 01 Jun 2009 15:00:49 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1243863443.11160.10.camel@mj>
In-Reply-To: <1243863443.11160.10.camel@mj>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at nougat.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.13.205
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-Detected-Operating-System: by mx20.gnu.org: Solaris 10 (beta)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 14:01:40 -0000

Hi Pavel,

If needed (unlikely) I have a checkout of Rev 2238 (2009-05-27).

Cheers,

James

Pavel Roskin wrote:
> Hello!
>
> It looks like savannah.gnu.org has suffered a data loss.  The last valid
> backup is for April.  Please see http://savannah.gnu.org/ for details.
>
> My git mirror git://repo.or.cz/grub2.git should be up-to-date, as it was
> mirrored by a cron job twice an hour.
>
> Since now having a repository affects out effectiveness, we may opt to
> switch to a git repository.  The git service is down now, but the status
> report says it will be restarted soon:
> http://lists.gnu.org/archive/html/savannah-users/2009-05/msg00023.html
>
> Alternatively, we could convert the git repository at repo.or.cz to
> Subversion.
>
>   


-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



