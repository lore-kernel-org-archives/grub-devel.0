Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8FMC-0003Yj-7L
	for mharc-grub-devel@gnu.org; Mon, 16 Jun 2008 10:06:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8FMB-0003YA-3s
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:06:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8FMA-0003Xh-91
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:06:50 -0400
Received: from [199.232.76.173] (port=35647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8FMA-0003Xb-4W
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:06:50 -0400
Received: from ag-out-0708.google.com ([72.14.246.247]:3131)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8FM9-0003UH-N3
	for grub-devel@gnu.org; Mon, 16 Jun 2008 10:06:49 -0400
Received: by ag-out-0708.google.com with SMTP id 31so8779121agc.10
	for <grub-devel@gnu.org>; Mon, 16 Jun 2008 07:06:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=8qJnCRUNJRDCsecLMY+Z7317h6/j43YcmTqiEJuZ1jY=;
	b=XQXHqx+Fz09d/9/8h1I7LupDNCGkw5f7nEqGZQ/bdDXcnDsph5aMBBXYMVaZTdKWVq
	1v2q7od5dnoysszuULksrimTOmRHtr2soVSQr4wtHe2YbBuzhvMemdENTHZLOk0tn2Ht
	p1ra03yOFjlKyjexZ+ySfFLtBVcCJCduRCG64=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=fqp54+S+1sOeMHBzSlvBhMv4FsA7VsFNYqGE2zSAjrE6kBNBfm8W9zN1bjybWFkC40
	b69irreKLvWfr3cf1knSnPpDioLhrwzXGEIZKdCs3STsTkhCLewibIEW6GKA/l5oE+/J
	oSQi/7e5QXrHK6T7WJfD0Q6eAl4jaPgvYlpmo=
Received: by 10.110.57.6 with SMTP id f6mr4350074tia.38.1213625208192;
	Mon, 16 Jun 2008 07:06:48 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 16 Jun 2008 07:06:48 -0700 (PDT)
Message-ID: <ca0f59980806160706y3d9f531bh610453fe8102ace0@mail.gmail.com>
Date: Mon, 16 Jun 2008 22:06:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213621614.11521.16.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080615174819.GA3506@thorin> <1213576320.12833.3.camel@dv>
	<ca0f59980806152330l4345be3eu9ba33609e81c3e3b@mail.gmail.com>
	<20080616091535.GA17206@thorin>
	<ca0f59980806160403m3ac170b9u10df79138fdadb72@mail.gmail.com>
	<1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost> <1213621614.11521.16.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Mon, 16 Jun 2008 14:06:51 -0000

On Mon, Jun 16, 2008 at 9:06 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Mon, 2008-06-16 at 14:09 +0200, Javier Mart=EDn wrote:
>> El lun, 16-06-2008 a las 19:47 +0800, Bean escribi=F3:
>> > Well, I did some testing a while ago, the result is in:
>> >
>> > http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00114.html
>> >
>> > Even with lzo compressed image core.img, lzma can save up to 5K.
>> >
>> You mean that even with an already compressed LZO image, LZMA can
>> further compress it another 5 KB?
>
> No, it was uncompressed.  GRUB 0.97 doesn't use LZO compression.

Yes, grub 0.97 don't use lzo, but I use external lzo tool to get the
result. It illustrates the result of lzo and lzma  algorithm on an
uncompressed file.

> Anyway, we need to check savings on the GRUB 2 core image, which is much
> shorter than stage2, and factor out the decompressor size.  My gut
> feeling is that block sorting algorithms like lzma and bzip2 would be an
> overkill, and even switching to gzip would be only marginally useful.

core.img is already compressed using lzo, so lzma's effect is not
apparent, but if we use lzma as the primary compressor, the saving
would be more significant.

--=20
Bean


