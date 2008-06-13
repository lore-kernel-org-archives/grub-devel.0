Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7H9e-0008Gp-WE
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 17:49:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7H9d-0008FQ-EW
	for grub-devel@gnu.org; Fri, 13 Jun 2008 17:49:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7H9b-0008DR-65
	for grub-devel@gnu.org; Fri, 13 Jun 2008 17:49:52 -0400
Received: from [199.232.76.173] (port=60341 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7H9a-0008D4-Oy
	for grub-devel@gnu.org; Fri, 13 Jun 2008 17:49:50 -0400
Received: from mta31.charter.net ([216.33.127.82]:38141)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K7H9a-0001Rr-5q
	for grub-devel@gnu.org; Fri, 13 Jun 2008 17:49:50 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080613214947.VZY2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 17:49:47 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080613214945.KZOM4495.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 17:49:45 -0400
Message-ID: <4852EB6E.50005@isaac.cedarswampstudios.org>
Date: Fri, 13 Jun 2008 17:49:34 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>	<1213372559.29669.14.camel@dv>	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>	<4852CE60.1060605@isaac.cedarswampstudios.org>
	<1213389635.22425.11.camel@dv>
In-Reply-To: <1213389635.22425.11.camel@dv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Fri, 13 Jun 2008 21:49:54 -0000

Pavel Roskin wrote:
> On Fri, 2008-06-13 at 15:45 -0400, Isaac Dupree wrote:
>> can you send a message when GRUB2 CVS is considered no longer broken for 
>> use with ext3? (so I'll know when is a good time for me to install a 
>> newer version -- since I'm not in a hurry -- or is it a better bet 
>> stability-wise within the next month, to go with a revision from May 
>> instead?)
> 
> I'm afraid it's not going to work this way.  I can imagine that some
> fixes will be applied, but it's also possible that they will be
> incomplete.

true enough: grub's ext3 support is relatively unstable for now, so if I 
use it I should be prepared to report problems and help debug them. 
Partly I just get confused (although patches are frequently discussed on 
the list) which patches have actually been applied to CVS, and whether 
any of the *known* issues are still known to be unfixed in CVS. (That 
is, I'm usually willing to be a tester, but it's generally not useful to 
anyone to test things that are known to be broken)

-Isaac


