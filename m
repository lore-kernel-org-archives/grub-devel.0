Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EuGo6-0006T6-1C
	for mharc-grub-devel@gnu.org; Wed, 04 Jan 2006 17:08:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EuGo2-0006Sx-Vg
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:08:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EuGo1-0006Sl-Eu
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:08:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EuGo1-0006Si-Ar
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:08:29 -0500
Received: from [70.85.101.37] (helo=lax.l-calh-stingco.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EuGpU-00024E-9N
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:10:00 -0500
Received: from h54.c17.b96.tor.eicat.ca ([66.96.17.54] helo=[192.168.0.105])
	by lax.l-calh-stingco.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.52) id 1EuGmF-000238-V0
	for grub-devel@gnu.org; Wed, 04 Jan 2006 16:06:40 -0600
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <87zmmdfazl.fsf@xs4all.nl>
References: <87zmmdfazl.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <1715F562-035D-4197-88DE-930B6CA5EC8C@brucemaudesign.com>
Content-Transfer-Encoding: 7bit
From: Mark Guertin <guertin@brucemaudesign.com>
Date: Wed, 4 Jan 2006 17:06:38 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - lax.l-calh-stingco.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - brucemaudesign.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Subject: Re: Bison detection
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
X-List-Received-Date: Wed, 04 Jan 2006 22:08:31 -0000

Working here now as well, thanks.  Now to test on PowerPC :)

Mark

On 3-Jan-06, at 12:59 PM, Marco Gerards wrote:

> Hi,
>
> Because there were some bug reports regarding the detection of bison
> (it accepted and used other yacc implementations, while we really
> need bison) I changed the autoconf test.  It works for me.  I hope
> the problems are fixed now.
>
> Thanks,
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



