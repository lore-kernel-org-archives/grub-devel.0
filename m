Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7ZnK-0006VF-Bz
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 13:16:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7ZnI-0006VA-6X
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:16:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7ZnF-0006Uq-Pv
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:16:18 -0500
Received: from [199.232.76.173] (port=38783 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7ZnF-0006Un-Jg
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:16:17 -0500
Received: from igw1.br.ibm.com ([32.104.18.24]:44405)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1L7ZnF-0001nA-8r
	for grub-devel@gnu.org; Tue, 02 Dec 2008 13:16:17 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw1.br.ibm.com (Postfix) with ESMTP id 01CDE32C034
	for <grub-devel@gnu.org>; Tue,  2 Dec 2008 16:12:38 -0200 (BRDT)
Received: from d24av01.br.ibm.com (d24av01.br.ibm.com [9.18.232.46])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mB2JFlJD3608682
	for <grub-devel@gnu.org>; Tue, 2 Dec 2008 16:15:48 -0300
Received: from d24av01.br.ibm.com (loopback [127.0.0.1])
	by d24av01.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mB2IGCmF016549
	for <grub-devel@gnu.org>; Tue, 2 Dec 2008 16:16:12 -0200
Received: from [9.18.253.135] (Senigalia-009018253135.br.ibm.com
	[9.18.253.135])
	by d24av01.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mB2IGCpt016543
	for <grub-devel@gnu.org>; Tue, 2 Dec 2008 16:16:12 -0200
From: Manoel Rebelo Abranches <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1228235726.32248.2.camel@dv>
References: <1228234160.6267.62.camel@manoel-laptop>
	<1228235726.32248.2.camel@dv>
Content-Type: text/plain
Date: Tue, 02 Dec 2008 16:16:05 -0200
Message-Id: <1228241765.6267.67.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Subject: Re: device.map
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
X-List-Received-Date: Tue, 02 Dec 2008 18:16:20 -0000

I had already seen that. Sorry I didn't explain myself clearly.
In utils device.map is used because are they which create device.map
(grub-mkdevicemap).
But is device.map referenced in grub boot process?
How grub uses it in boot and where is it utilized outside utils?

On Tue, 2008-12-02 at 11:35 -0500, Pavel Roskin wrote:
> On Tue, 2008-12-02 at 14:09 -0200, Manoel Rebelo Abranches wrote:
> > Can someone show me where grub2 uses device.map? I'm having a hard time
> > finding it in source.
> 
> include/grub/util/misc.h:
> 
> #define DEFAULT_DEVICE_MAP    DEFAULT_DIRECTORY "/device.map"
> 
> There are several occurrences of DEFAULT_DEVICE_MAP in the code.
> 
-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



