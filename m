Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GjhVn-0006WF-7s
	for mharc-grub-devel@gnu.org; Mon, 13 Nov 2006 14:30:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GjhVl-0006UO-3R
	for grub-devel@gnu.org; Mon, 13 Nov 2006 14:30:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GjhVj-0006TG-II
	for grub-devel@gnu.org; Mon, 13 Nov 2006 14:30:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43)
	id 1GjhVh-0006S9-7j; Mon, 13 Nov 2006 14:30:25 -0500
Received: from [212.247.155.140] (helo=swip.net)
	by monty-python.gnu.org with esmtp (Exim 4.52)
	id 1GjhVe-0006Lh-Or; Mon, 13 Nov 2006 14:30:22 -0500
X-T2-Posting-ID: dCnToGxhL58ot4EWY8b+QGwMembwLoz1X2yB7MdtIiA=
X-Cloudmark-Score: 0.000000 []
Received: from [83.179.88.5] (HELO bouh.famille.thibault.fr)
	by mailfe13.swip.net (CommuniGate Pro SMTP 5.0.12)
	with ESMTPS id 157012239; Mon, 13 Nov 2006 19:45:03 +0100
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.63)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1GjgnQ-0001hd-Nn; Mon, 13 Nov 2006 19:44:41 +0100
Date: Mon, 13 Nov 2006 19:44:38 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Thomas Schwinge <tschwinge@gnu.org>
Message-ID: <20061113184437.GA6529@bouh.residence.ens-lyon.fr>
Mail-Followup-To: Thomas Schwinge <tschwinge@gnu.org>, bug-hurd@gnu.org,
	grub-devel@gnu.org
References: <20061108214054.GU32338@fencepost>
	<20061108221419.GA19550@bouh.residence.ens-lyon.fr>
	<20061108223620.GV32338@fencepost>
	<20061113182953.GC6859@fencepost>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20061113182953.GC6859@fencepost>
User-Agent: Mutt/1.5.12-2006-07-14
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: Stack protection via GCC's `-fstack-protector'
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
X-List-Received-Date: Mon, 13 Nov 2006 19:30:29 -0000

Hi,

Thomas Schwinge, le Mon 13 Nov 2006 19:29:53 +0100, a écrit :
> +unsigned int __stack_chk_guard = 12345;

I'd say this should be something like a value with higher bits set, so
that it wouldn't be a valid pointer, even for reading.

Samuel


