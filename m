Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4Rm1-0004ZB-Uy
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 16:43:25 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4Rlk-00044K-5U
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:43:08 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4Rky-0002t4-Ae
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:42:51 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B4RkB-0002W0-LN
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:41:31 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id B810C866E
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 22:40:38 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 25921-08 for <grub-devel@gnu.org>;
	Fri, 19 Mar 2004 22:40:37 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 86F02866A
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 22:40:37 +0100 (CET)
Received: from marco.marco-g.com (1Cust102.tnt37.rtm1.nld.da.uu.net
	[213.116.168.102]) by mail.han.nl (Postfix) with ESMTP id 7956CC046
	for <grub-devel@gnu.org>; Fri, 19 Mar 2004 22:40:30 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <40595AA3.6000800@ciam.ru> <200403181331.51694.okuji@enbug.org>
	<405B64FB.4020109@ciam.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 19 Mar 2004 22:42:04 +0100
In-Reply-To: <405B64FB.4020109@ciam.ru> (Sergey Matveychuk's message of
	"Sat, 20 Mar 2004 00:24:11 +0300")
Message-ID: <87ish0cy4z.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: GRUB2: *BSD and more patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Mar 2004 21:43:22 -0000

Sergey Matveychuk <sem@ciam.ru> writes:

> I told with Marco and Jeroen on IRC and we descide it not so
> important. But I open for your offers.

It seems it is used as a fix by many people (I found this using
google).  But at the moment pupa_memalign is not used anywhere in
PUPA.  And AFAIK it does not even matter for the currently code if it
is supported.

If you want to fix it this way, it would be better to check for the
existence of memalign using autoconf IMHO.

>> BTW, have you signed a copyright assignment for GRUB? I'm sorry, but
>> I don't remember well. If not, I'd like you to do that.
>
> A new patch with a few fixes for inherited from fsys_ffs.c bugs is
> testing now. I publish it within a few days.

Do you mean for GRUB 2?  Please keep us up-to-date what you are doing
to prevent people from doing double work.

> diff -ruN grub2/ChangeLog grub2.devel/ChangeLog

Can you please make a patch using the -p argument as well?  In that
case it is visible which function was changed.

> --- grub2/ChangeLog	Fri Mar 19 23:55:21 2004
> +++ grub2.devel/ChangeLog	Fri Mar 19 23:27:37 2004
> @@ -1,3 +1,15 @@
> +2004-03-15  Sergey Matveychuk  <sem@ciam.ru>
> +
> +	* util/i386/pc/biosdisk.c: Add *BSD stuff.

Can you please be more clear here?  It would be better to notice
everything you changed and added.

--
Marco



