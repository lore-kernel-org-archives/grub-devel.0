Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FQ92E-0005Y7-Cj
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2006 16:18:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FQ92C-0005Ww-Bj
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:18:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FQ92A-0005WB-IY
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:18:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FQ92A-0005Vw-FP
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:18:50 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FQ954-0001bB-RN
	for grub-devel@gnu.org; Sun, 02 Apr 2006 16:21:51 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.51)
	id 1FQ927-0002kF-4x
	for grub-devel@gnu.org; Sun, 02 Apr 2006 22:18:47 +0200
Date: Sun, 2 Apr 2006 22:18:47 +0200
From: Stefan Reinauer <stepan@openbios.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060402201847.GB10105@openbios.org>
References: <437e81e00604021306y4f0703ffj945ae09f95fb15cd@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <437e81e00604021306y4f0703ffj945ae09f95fb15cd@mail.gmail.com>
X-Operating-System: Linux 2.6.16-rc3-20060213123227-smp on an x86_64
User-Agent: Mutt/1.5.9i
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff
Subject: Re: still configure troubles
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
X-List-Received-Date: Sun, 02 Apr 2006 20:18:52 -0000

* Z3tbl4 [] <z3tbl4@gmail.com> [060402 22:06]:
> grub2 from cvs
> 
> checking for __lzo_init_v2 in -llzo2... no
> checking for __lzo_init_v2 in -llzo... no
> checking for __lzo_init2 in -llzo... no
> configure: error: LZO library version 1.02 or later is required

Looks like you don't have the required LZO library installed:
http://www.oberhumer.com/opensource/lzo/

Stefan



