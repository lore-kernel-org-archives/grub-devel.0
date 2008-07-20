Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKUbV-0007aM-FL
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 04:49:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKUbT-0007YW-7u
	for grub-devel@gnu.org; Sun, 20 Jul 2008 04:49:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKUbR-0007Xy-5J
	for grub-devel@gnu.org; Sun, 20 Jul 2008 04:49:13 -0400
Received: from [199.232.76.173] (port=34070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKUbQ-0007Xe-00
	for grub-devel@gnu.org; Sun, 20 Jul 2008 04:49:12 -0400
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:39731
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1KKUbP-0002eN-Fk
	for grub-devel@gnu.org; Sun, 20 Jul 2008 04:49:11 -0400
Received: from pinux (unknown [192.168.0.111])
	by mail.pina.cat (Postfix) with ESMTP id F139B288FBA35
	for <grub-devel@gnu.org>; Sun, 20 Jul 2008 10:49:09 +0200 (CEST)
Received: by pinux (Postfix, from userid 1000)
	id 1A0E39DF5D; Sun, 20 Jul 2008 10:49:09 +0200 (CEST)
Date: Sun, 20 Jul 2008 10:49:09 +0200
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080720084909.GA18491@pina.cat>
References: <28468376.22461216534908749.JavaMail.chaac@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <28468376.22461216534908749.JavaMail.chaac@nic.fi>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: menu loop (patch)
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
X-List-Received-Date: Sun, 20 Jul 2008 08:49:16 -0000


Hi,

On Jul/20/2008, chaac@nic.fi wrote:

> In every case I would prefer that home and end keys would go to always
> to start and to end of the list. Page up/down would rely a bit for
> wrapping setting so they can clamp to list edges if needed.

home-end keys (without wrapping) are handled in a patch that I sent
yesterday in this thread (20 Jul 2008 00:12:43 +0200). I think that
Home-End keys are fine and I hope that everybody agrees :-)

I will also play with PgUp and PgDown soon or later :-)

-- 
Carles Pina i Estany		GPG id: 0x8CBDAE64
	http://pinux.info	Manresa - Barcelona


