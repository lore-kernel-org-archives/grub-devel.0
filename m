Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7BPb-0004uC-8e
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 07:23:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7BPY-0004ty-KI
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:23:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7BPW-0004sw-Km
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:23:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7BPW-0004sk-FU
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:23:46 -0400
Received: from [80.190.231.112] (helo=khepri.openbios.org)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.34) id 1C7BJb-00089D-6a
	for grub-devel@gnu.org; Tue, 14 Sep 2004 07:17:39 -0400
Received: from stepan by khepri.openbios.org with local (Exim 4.22)
	id 1C7BJZ-00074q-1U
	for grub-devel@gnu.org; Tue, 14 Sep 2004 13:17:37 +0200
Date: Tue, 14 Sep 2004 13:17:37 +0200
From: Stefan Reinauer <stepan@openbios.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040914111736.GB27081@openbios.org>
References: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
User-Agent: Mutt/1.4.1i
X-Operating-System: Linux 2.6.5-7.108-smp on an x86_64
X-Duff: Orig. Duff, Duff Lite, Duff Dry, Duff Dark,
	Raspberry Duff, Lady Duff, Red Duff, Tartar Control Duff, (Düff)
Subject: Re: [ppc patch] shrink grubof build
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
X-List-Received-Date: Tue, 14 Sep 2004 11:23:49 -0000

* Hollis Blanchard <hollis@penguinppc.org> [040914 02:59]:
> This patch shrinks the size of the 'grubof' binary from >300K to ~60K
> 
> 2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>
> 
> 	* conf/powerpc-ieee1275.rmk (grubof_LDFLAGS): add -N and -S

I see that -S makes sense (stripping debugger symbols), but -N (setting
text sections to writable) I don't fully understand...

Stefan



