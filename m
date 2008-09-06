Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kbvn2-00015X-MW
	for mharc-grub-devel@gnu.org; Sat, 06 Sep 2008 07:17:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kbvn0-00014r-6Q
	for grub-devel@gnu.org; Sat, 06 Sep 2008 07:17:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kbvmx-00014X-RV
	for grub-devel@gnu.org; Sat, 06 Sep 2008 07:17:12 -0400
Received: from [199.232.76.173] (port=43677 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kbvmx-00014U-M1
	for grub-devel@gnu.org; Sat, 06 Sep 2008 07:17:11 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:65484)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Kbvmx-0004Gw-5B
	for grub-devel@gnu.org; Sat, 06 Sep 2008 07:17:11 -0400
Received: from [85.180.56.14] (e180056014.adsl.alicedsl.de [85.180.56.14])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1Kbvmu0G7c-0006R1; Sat, 06 Sep 2008 13:17:10 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080906111137.GB14833@thorin>
References: <1220127336.21696.30.camel@fz.local>
	<20080831134746.GD2688@thorin> <1220192824.4354.11.camel@fz.local>
	<20080831165647.GA32241@thorin> <1220203421.4354.34.camel@fz.local>
	<20080831184044.GB8807@thorin> <1220208938.14424.8.camel@fz.local>
	<1220634177.4197.1.camel@fz.local>  <20080906111137.GB14833@thorin>
Content-Type: text/plain
Date: Sat, 06 Sep 2008 13:17:06 +0200
Message-Id: <1220699826.4205.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19oUFKo7VIikc/UesjnpkjTRBUH1t/eDnp/kP8
	qXfNMx+NdRRKY0JkdiH+c+pPh0DO45//eIqRmL2w+Ni+EfKtsW
	AXzELbop/a5wcH1LhBgpI1cpiOan9Ki
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] iso9660 UUID support by using the creation date/time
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
X-List-Received-Date: Sat, 06 Sep 2008 11:17:14 -0000

Am Samstag, den 06.09.2008, 13:11 +0200 schrieb Robert Millan:
> On Fri, Sep 05, 2008 at 07:02:57PM +0200, Felix Zielcke wrote:
> > Bean did only the joliet support and he already said it looks okay.
> > But Marco I'd like to have your comment because you initially coded the
> > iso9660 support :)
> 
> The patch is completely non-intrusive, and nobody had objections or other
> comments for a while.  I think it's fine if you check it in.

Thanks Robert commited :)



