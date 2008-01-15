Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkjN-0005T2-EV
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:17:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkjM-0005SB-MI
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:17:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkjL-0005Ph-0i
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:17:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkjK-0005PP-Ld
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:17:22 -0500
Received: from smtp-vbr7.xs4all.nl ([194.109.24.27])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEkjK-0008ML-9U
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:17:22 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FCHKbU033834
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 13:17:21 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<20080108131433.GB12216@thorin>
	<ca0f59980801080518r4836d7fahee1d610726a323a4@mail.gmail.com>
	<20080108142744.GB31373@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 13:18:16 +0100
In-Reply-To: <20080108142744.GB31373@thorin> (Robert Millan's message of "Tue, 
	8 Jan 2008 15:27:44 +0100")
Message-ID: <873asz2sfr.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 15 Jan 2008 12:17:25 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Tue, Jan 08, 2008 at 09:18:47PM +0800, Bean wrote:
>> On Jan 8, 2008 9:14 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> >
>> > On Tue, Jan 08, 2008 at 09:06:41PM +0800, Bean wrote:
>> > > On Jan 8, 2008 9:00 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
>> > > >
>> > > > On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
>> > > > > Ok, so you have fonts.  What are the color settings?  (run "set" and check
>> > > > > for menu_color_* variables)
>> > > > set gives the following output :
>> > > > ?=1
>> > >
>> > > Here is the problem ! Some command return error code, then the script
>> > > is not parsed correctly. this problem can be fixed by my parser patch.
>> >
>> > Ugh.. I forgot about that one.  Will you check it in soon?
>> 
>> should i wait for macro to check it first ?
>
> I don't know.  You can try mailing him directly.
>
> Anyway, if you did something wrong we can always revert it.

This patch was reviewed.

--
Marco



