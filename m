Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOgJG-0004uJ-89
	for mharc-grub-devel@gnu.org; Sat, 26 Dec 2009 18:44:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOgJE-0004u1-33
	for grub-devel@gnu.org; Sat, 26 Dec 2009 18:44:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOgJ8-0004tR-Kg
	for grub-devel@gnu.org; Sat, 26 Dec 2009 18:44:30 -0500
Received: from [199.232.76.173] (port=33772 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOgJ8-0004tO-Fk
	for grub-devel@gnu.org; Sat, 26 Dec 2009 18:44:26 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:42762
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NOgJ8-0007Wu-49
	for grub-devel@gnu.org; Sat, 26 Dec 2009 18:44:26 -0500
Received: from pinux (unknown [192.168.0.108])
	by mail.pina.cat (Postfix) with ESMTPA id 618B02894B244
	for <grub-devel@gnu.org>; Sun, 27 Dec 2009 00:44:24 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 5CB7356319; Sat, 26 Dec 2009 23:44:45 +0000 (GMT)
Date: Sun, 27 Dec 2009 00:44:45 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091226234445.GA30736@pina.cat>
References: <20091226003553.GA5373@pina.cat>
 <20091226134649.GE20730@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091226134649.GE20730@thorin>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: regression fix
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 26 Dec 2009 23:44:32 -0000


Hi,

On Dec/26/2009, Robert Millan wrote:
> On Sat, Dec 26, 2009 at 01:35:53AM +0100, Carles Pina i Estany wrote:
> > 
> > Hi,
> > 
> > Commit 1949 introduced a bug using TAB due a miss-understanding that I
> > had with the code.
> 
> Oh, good to know.  I was wondering why TAB expansion did these weird
> things ;-)

Sorry for the inconvenience :-)

Pushing now.

-- 
Carles Pina i Estany
	http://pinux.info


