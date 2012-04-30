Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SOvis-00026j-Qz
	for mharc-grub-devel@gnu.org; Mon, 30 Apr 2012 14:53:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:32915)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SOviq-00026a-0G
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:53:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SOvio-00064U-8K
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:53:19 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:16408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1SOvio-00064M-1W
	for grub-devel@gnu.org; Mon, 30 Apr 2012 14:53:18 -0400
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by rcsinet15.oracle.com (Sentrion-MTA-4.2.2/Sentrion-MTA-4.2.2) with
	ESMTP id q3UIrDWD013206
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 30 Apr 2012 18:53:14 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q3UIrCNs021463
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 30 Apr 2012 18:53:13 GMT
Received: from abhmt104.oracle.com (abhmt104.oracle.com [141.146.116.56])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q3UIrCRV011289
	for <grub-devel@gnu.org>; Mon, 30 Apr 2012 13:53:12 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 30 Apr 2012 11:53:12 -0700
Date: Mon, 30 Apr 2012 11:52:11 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: enhanced memory protection support
In-Reply-To: <CAF-6-Q1UrG4Vn_CfvAG7U2wH1Tby1VCM992AbxsntUCz78ME2w@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1204301152010.1476@oretfbsg>
References: <CAF-6-Q1UrG4Vn_CfvAG7U2wH1Tby1VCM992AbxsntUCz78ME2w@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 Apr 2012 18:53:21 -0000


   I like this idea very much.

  --S

Quoting Bean, who wrote the following on Mon, 30 Apr 2012:

> Hi,
>
> While testing network function in efi mode, I've found several memory
> leak related to fragmentation, but there is still some memory problem
> that's very tricky to locate. For example, you can run testspeed on a
> large file several times in a row and it could show the memory error.
> Since network condition are very difficult to reproduce, I have to
> look at the source of this issue, memory allocation. Currently it has
> mm_debug option that could print out file and line number of each
> memory call, but it's quite useless since we can't find the relevant
> informaton with full screen of prints.
>
> Here are some of my ideas for enhanced memory protection support:
>
> 1, when we allocate memory, we append some information at the end of
> the buffer, which include filename, lineno of caller, and tag to
> indicate what is used for and some padding to detect memory overwrite
> problem.
>
> 2. add a command to print the current memory list with extended
> information, this can be used to find memory leaks.
>
> 3. it's also a good idea to run the memory check in automated test to
> locate potential issue.
>
> -- 
> Best wishes
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

