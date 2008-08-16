Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUQsQ-0000Jt-Om
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUQsP-0000Jk-Kw
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUQsO-0000JX-4M
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:48 -0400
Received: from [199.232.76.173] (port=39417 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUQsN-0000JU-U7
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:47 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:50569
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KUQsN-0007MW-Pq
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:51:48 -0400
Received: from pinux (unknown [77.210.172.154])
	by mail.pina.cat (Postfix) with ESMTP id 3D6A22890653C
	for <grub-devel@gnu.org>; Sat, 16 Aug 2008 20:51:44 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 775C8A5149; Sat, 16 Aug 2008 20:51:38 +0200 (CEST)
Date: Sat, 16 Aug 2008 20:51:38 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816185138.GA5200@pina.cat>
References: <20080721180723.GC7501@pina.cat> <20080805120200.GA15143@pina.cat>
	<8763qfeh54.fsf@xs4all.nl> <20080806183131.GA5815@pina.cat>
	<87abfh9q5y.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87abfh9q5y.fsf@xs4all.nl>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Home-End keys in menu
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
X-List-Received-Date: Sat, 16 Aug 2008 18:51:49 -0000



Hi,

On Aug/13/2008, Marco Gerards wrote:
> Hi,
> 
> Carles Pina i Estany <carles@pina.cat> writes:
> 
> [...]
> 
> > 2008-08-06  Carles Pina i Estany  <carles@pina.cat>
> >
> > 	* menu/normal.c (run_menu): Add Home and End keys in grub-menu.
> 
> 
> This looks fine to me at first sight.  Do others have problems with
> this?  Otherwise it can be committed.

after this comment, Robert and Javier comments, feel free (somebody) to
commit it (I cannot commit, so I will not commmit :-) -just in case
somebody is expecting that I commit myself)

The message with the patch:

http://lists.gnu.org/archive/html/grub-devel/2008-08/msg00171.html

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


