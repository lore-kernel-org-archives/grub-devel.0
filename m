Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRmV5-0004lP-2I
	for mharc-grub-devel@gnu.org; Sat, 09 Aug 2008 07:20:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRmV2-0004hZ-KU
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:20:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRmV1-0004fD-8E
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:20:44 -0400
Received: from [199.232.76.173] (port=34718 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRmV1-0004f5-0L
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:20:43 -0400
Received: from mta21.charter.net ([216.33.127.81]:47870)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KRmV1-0006ko-1V
	for grub-devel@gnu.org; Sat, 09 Aug 2008 07:20:43 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080809112034.BICO9229.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sat, 9 Aug 2008 07:20:34 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080809112034.UTPK570.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sat, 9 Aug 2008 07:20:34 -0400
Message-ID: <489D7D7D.7080801@isaac.cedarswampstudios.org>
Date: Sat, 09 Aug 2008 07:20:29 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>	<20080806113530.GA2718@thorin>	<ca0f59980808060809q795e484arb8b1181fcc717ac4@mail.gmail.com>	<20080806195736.GA30755@thorin>	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>	<20080807102150.GB23424@thorin>	<ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>	<ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>	<20080807111714.2b1f36e9@gibibit.com>
	<20080807191230.GB4413@thorin>
	<ca0f59980808082134r786fe72fqef7a508fa7f5860a@mail.gmail.com>
In-Reply-To: <ca0f59980808082134r786fe72fqef7a508fa7f5860a@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Sat, 09 Aug 2008 11:20:45 -0000

Bean wrote:
> I agree with Colin the datetime representation should be more
> intuitive, but we should stick to one layout. I use the following
> format now:
> 
> date [[year-]month-day] [hour:minute[:second]]
> 
> date is separated by `-' , and time `:', year and second part can be omitted.

I'm also a fan of ISO 8601, which has similarities to that 
above format
http://en.wikipedia.org/wiki/ISO_8601
(well, we may only want to use a subset of ISO 8601's formats.)

It did remind me since it has optional time zone info, that 
time zones exist :-) ... does GRUB have any idea what the 
local timezone is, or will it have to require the time-zone 
part?  What about whether the hardware clock is UTC or 
local-time?

-Isaac


