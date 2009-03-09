Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgmTa-0002OS-It
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2009 16:53:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgmTY-0002Le-OC
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:53:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgmTW-0002Ic-Od
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:53:28 -0400
Received: from [199.232.76.173] (port=41191 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgmTW-0002IO-Jn
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:53:26 -0400
Received: from op1atm.webtech.pl ([217.149.249.51]:39394)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <ezzo@poczta.pl>) id 1LgmTW-00073W-45
	for grub-devel@gnu.org; Mon, 09 Mar 2009 16:53:26 -0400
Received: from [193.218.153.203] (helo=localhost)
	by op1atm.webtech.pl with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ezzo@poczta.pl>) id 1LgmTR-000468-KH
	for grub-devel@gnu.org; Mon, 09 Mar 2009 21:53:21 +0100
Date: Mon, 9 Mar 2009 21:53:18 +0100
From: =?iso-8859-2?Q?Micha=B3?= Radomski <ezzo@poczta.pl>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090309205318.GC15511@vm93.example.net>
References: <20090227205327.GA32242@thorin>
	<20090308221449.GA15511@vm93.example.net>
	<49B4C240.5050105@gmail.com>
	<20090309104951.GB15511@vm93.example.net>
	<49B4F624.4050503@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-2
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49B4F624.4050503@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Menu locks / password authentication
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
X-List-Received-Date: Mon, 09 Mar 2009 20:53:29 -0000

On Mon, Mar 09, 2009 at 11:57:40AM +0100, phcoder wrote:
> I would recommend using other hashes that md5 (e.g. whirlpool or sha-2)  
> because it's been depreceated
I chose md5 because it is in grub2 wiki (see command list)
It is not a problem to add sha-2 or whirlpool.  

> Do you already have a copyright assignment?
You mean license? GPL3 

md5 code is based on grub-legacy. Some code is mine, some is from old grub. 
I hope that this is not a problem... 

-- 
- -  (_ _) Regards                                       -----,  (_ _)  - -
-     ','  |  Micha³ Radomski <ezzo (at) poczta (dot) pl>     |   ','     -
- -  vv-   `---                                                    -vv  - -


