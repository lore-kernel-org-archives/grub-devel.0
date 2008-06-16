Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8Fr3-0002Cy-Nu
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 10:38:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8Fr1-0002B0-HL
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:38:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8Fr0-00029x-LC
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:38:42 -0400
Received: from [199.232.76.173] (port=45079 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8Fqz-00029f-UM
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:38:42 -0400
Received: from c60.cesmail.net ([216.154.195.49]:9330)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K8Fqz-0008Sc-IY
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:38:41 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 16 Jun 2008 10:38:41 -0400
Received: from static-72-92-88-10.phlapa.fios.verizon.net
	(static-72-92-88-10.phlapa.fios.verizon.net [72.92.88.10]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 16 Jun 2008
	10:38:40 -0400
Message-ID: <20080616103840.ggmr36husw448ws0-cebfxv@webmail.spamcop.net>
Date: Mon, 16 Jun 2008 10:38:40 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Bean <bean123ch@gmail.com>
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost> <1213621614.11521.16.camel@dv>
	<ca0f59980806160706y3d9f531bh610453fe8102ace0@mail.gmail.com>
In-Reply-To: <ca0f59980806160706y3d9f531bh610453fe8102ace0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Mon, 16 Jun 2008 14:38:44 -0000

Quoting Bean <bean123ch@gmail.com>:

> On Mon, Jun 16, 2008 at 9:06 PM, Pavel Roskin <proski@gnu.org> wrote:
>> No, it was uncompressed.  GRUB 0.97 doesn't use LZO compression.
>
> Yes, grub 0.97 don't use lzo, but I use external lzo tool to get the
> result. It illustrates the result of lzo and lzma  algorithm on an
> uncompressed file.

I know all that.

>> Anyway, we need to check savings on the GRUB 2 core image, which is much
>> shorter than stage2, and factor out the decompressor size.  My gut
>> feeling is that block sorting algorithms like lzma and bzip2 would be an
>> overkill, and even switching to gzip would be only marginally useful.
>
> core.img is already compressed using lzo, so lzma's effect is not
> apparent, but if we use lzma as the primary compressor, the saving
> would be more significant.

I realize it.

Still, uncompressed core.img would be shorter than stage2 from GRUB 1,  
as a lot of code it modularized.

-- 
Regards,
Pavel Roskin


