Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K83Vj-00061D-HT
	for mharc-grub-devel@gnu.org; Sun, 15 Jun 2008 21:27:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K83Vh-0005yv-Bs
	for grub-devel@gnu.org; Sun, 15 Jun 2008 21:27:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K83Vf-0005x7-PB
	for grub-devel@gnu.org; Sun, 15 Jun 2008 21:27:52 -0400
Received: from [199.232.76.173] (port=43479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K83Vf-0005x1-Kc
	for grub-devel@gnu.org; Sun, 15 Jun 2008 21:27:51 -0400
Received: from c60.cesmail.net ([216.154.195.49]:19712)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K83Vf-0008B2-Dg
	for grub-devel@gnu.org; Sun, 15 Jun 2008 21:27:51 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 15 Jun 2008 21:27:50 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id D9702619058
	for <grub-devel@gnu.org>; Sun, 15 Jun 2008 21:27:49 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806141032y354f48d2o4aab4655285b2157@mail.gmail.com>
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv> <20080614114344.GB5636@thorin>
	<ca0f59980806140917k53181c54ld00df1847015098d@mail.gmail.com>
	<ca0f59980806141032y354f48d2o4aab4655285b2157@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 15 Jun 2008 21:27:48 -0400
Message-Id: <1213579668.24272.1.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 16 Jun 2008 01:27:53 -0000

On Sun, 2008-06-15 at 01:32 +0800, Bean wrote:

> This patch revert ext2 and reiserfs driver to pre journal state. The
> new journal support would be in a separate module and provide a
> transparent mapping layer for the fs driver.

Sounds good to me.

-- 
Regards,
Pavel Roskin


