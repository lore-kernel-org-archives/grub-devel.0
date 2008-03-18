Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JbhYM-0005Ys-LE
	for mharc-grub-devel@gnu.org; Tue, 18 Mar 2008 15:32:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JbhYK-0005WI-EZ
	for grub-devel@gnu.org; Tue, 18 Mar 2008 15:32:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JbhYJ-0005Ug-6x
	for grub-devel@gnu.org; Tue, 18 Mar 2008 15:32:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JbhYI-0005UJ-Uc
	for grub-devel@gnu.org; Tue, 18 Mar 2008 15:32:51 -0400
Received: from mtaout4.012.net.il ([84.95.2.10])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bhyoram@zahav.net.il>) id 1JbhYI-0003Pe-Hg
	for grub-devel@gnu.org; Tue, 18 Mar 2008 15:32:50 -0400
Received: from [10.0.0.1] ([192.117.162.160]) by i_mtaout4.012.net.il
	(HyperSendmail v2004.12) with ESMTPA id
	<0JXX00JJ6YW9H611@i_mtaout4.012.net.il> for grub-devel@gnu.org;
	Tue, 18 Mar 2008 21:45:45 +0200 (IST)
Date: Tue, 18 Mar 2008 21:31:28 +0200
From: yoram bar haim <bhyoram@zahav.net.il>
In-reply-to: <20080318120213.GA13822@thorin>
X-012-Sender: bhyoram@inter.net.il
To: grub-devel@gnu.org
Message-id: <200803182131.29217.bhyoram@zahav.net.il>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <200803162241.25560.bhyoram@zahav.net.il>
	<1205700552.10969.15.camel@dv> <20080318120213.GA13822@thorin>
User-Agent: KMail/1.9.7
X-detected-kernel: by monty-python.gnu.org: Solaris 9.1
Subject: Re: whereis grub shell ?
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
X-List-Received-Date: Tue, 18 Mar 2008 19:32:52 -0000

On Tuesday 18 March 2008 14:02:13 Robert Millan wrote:
> But it isn't the "grub shell" any

So a real grub-hsell functionality does not exist anymore ?
I work on grub2 support in the restart menu of kde4 everything (parsing 
grub.cfg and letting the user choose boot option) works except of really 
settings the defualt option for next boot... I can modify grub.cfg but is 
ugly. is there a good way to do this ?

on leggacy grub it is done simply by running "grub --batch" with pipe and 
writing "savedefault --defualt=n" to the pipe, what can be done in grub2 ?
-- 
This message was sent from Debian GNU/Linux lenny/sid


