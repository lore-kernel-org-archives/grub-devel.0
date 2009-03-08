Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgVQL-0004GR-R9
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 22:41:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgVQJ-0004CL-Is
	for grub-devel@gnu.org; Sun, 08 Mar 2009 22:40:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgVQH-000472-3M
	for grub-devel@gnu.org; Sun, 08 Mar 2009 22:40:58 -0400
Received: from [199.232.76.173] (port=39059 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgVQG-00046Y-VC
	for grub-devel@gnu.org; Sun, 08 Mar 2009 22:40:56 -0400
Received: from mx20.gnu.org ([199.232.41.8]:36589)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <ezzo@poczta.pl>) id 1LgVQG-00026F-EA
	for grub-devel@gnu.org; Sun, 08 Mar 2009 22:40:56 -0400
Received: from op1atm.webtech.pl ([217.149.249.51])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ezzo@poczta.pl>) id 1LgRJw-0000BH-2B
	for grub-devel@gnu.org; Sun, 08 Mar 2009 18:18:08 -0400
Received: from [193.218.153.203] (helo=localhost)
	by op1atm.webtech.pl with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ezzo@poczta.pl>) id 1LgRGm-0001jO-3u
	for grub-devel@gnu.org; Sun, 08 Mar 2009 23:14:52 +0100
Date: Sun, 8 Mar 2009 23:14:49 +0100
From: =?iso-8859-2?Q?Micha=B3?= Radomski <ezzo@poczta.pl>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090308221449.GA15511@vm93.example.net>
References: <20090227205327.GA32242@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-2
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20090227205327.GA32242@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Mon, 09 Mar 2009 02:40:59 -0000

On Fri, Feb 27, 2009 at 09:53:27PM +0100, Robert Millan wrote:
> 
> It's funny, we're all discussing about performing security measurements in
> GRUB and nobody mentioned that our user interface lacks even the most basic
> lock mechanism :-)
> 
Actualy... I'm working on password command... 

At this moment I have plain password checking and 
almost finished MD5 support.

-- 
- -  (_ _) Regards                                       -----,  (_ _)  - -
-     ','  |  Micha³ Radomski <ezzo (at) poczta (dot) pl>     |   ','     -
- -  vv-   `---                                                    -vv  - -


