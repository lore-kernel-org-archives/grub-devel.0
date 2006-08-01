Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G7imi-0000mm-JZ
	for mharc-grub-devel@gnu.org; Mon, 31 Jul 2006 21:11:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G7img-0000jI-JW
	for grub-devel@gnu.org; Mon, 31 Jul 2006 21:10:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G7ime-0000et-LL
	for grub-devel@gnu.org; Mon, 31 Jul 2006 21:10:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G7ime-0000eQ-FT
	for grub-devel@gnu.org; Mon, 31 Jul 2006 21:10:56 -0400
Received: from [207.69.195.63] (helo=pop-satin.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G7ipQ-0006oQ-RR
	for grub-devel@gnu.org; Mon, 31 Jul 2006 21:13:48 -0400
Received: from user-0vvde2g.cable.mindspring.com ([63.246.184.80]
	helo=[192.168.0.103])
	by pop-satin.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1G7imc-00056E-00
	for grub-devel@gnu.org; Mon, 31 Jul 2006 21:10:54 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1154386487.7285.21.camel@desktu>
References: <1154386487.7285.21.camel@desktu>
Content-Type: text/plain
Date: Mon, 31 Jul 2006 20:10:55 -0500
Message-Id: <1154394655.827.2.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.2 (2.6.2-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: static configuration flag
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
X-List-Received-Date: Tue, 01 Aug 2006 01:10:58 -0000

On Tue, 2006-08-01 at 00:54 +0200, Sven Jaborek wrote:
[...]
> Then i would expect grub to have one or two features that i could not
> find yet.
> I call the first one "static configuration flag", the config should have
> a flag that makes grubs menu static. I can boot all the systems with the
> options in the menu.lst but not modify them. Just menu, not more.
> 
> The second one is "changes get password protected", as name says. I can
> use the menu with the options in menu.lst, but editing them requires a
> password.
> I could even imagine setting a password as an option of every single
> entry in grub, but not the default one.
> 
> Have i overlooked such features and they are allready there? Or are
> there constraints that cause them to not be there?

Please see
http://www.gnu.org/software/grub/manual/html_node/password.html#password
(and try it for yourself).

-Hollis



