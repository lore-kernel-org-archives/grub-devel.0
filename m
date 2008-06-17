Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8chb-0005AE-VK
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 11:02:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8chZ-00058U-7T
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:02:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8chX-00057L-Dd
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:02:28 -0400
Received: from [199.232.76.173] (port=39588 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8chX-00057C-7D
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:02:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:56996)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8chW-0001qX-OM
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:02:27 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1854729tia.10
	for <grub-devel@gnu.org>; Tue, 17 Jun 2008 08:02:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=BhUNsTs9qhn4VlElji4vu0vu2K1G7edX5UgMwL3/Yx0=;
	b=NvN0phS7zdUcvuBgg4NLGdz9qG6W5R16ebC6252UiyisYxI1JpOMTBuDXSL9zvvJDU
	Tge/jlByImytL4lIVKQnMmaH/dLjBMcSxdHXUjGuGR2l0EbL9mQMKuIf50IBIao6PGVH
	e/jG5+vWOfwpgJqWAFLV7nFTCughkdX7NSz/E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=CFg86EjQLc6zij3kkHzw3bvl6iZ18e/zyt4+0Y2IBIXA+ANrRKX9BG0c9QVU99eRX7
	iSgFQ8v4XNTwNReyQSpazUS/8Av/+2cuic6Fi8Qx3lMXbUJrxwlxmX0u1pl/Y1jBNH+j
	THsjURSQ/tiSffa/8b4Af07XMiC6JyyS7JWUY=
Received: by 10.110.7.18 with SMTP id 18mr5466425tig.32.1213714944791;
	Tue, 17 Jun 2008 08:02:24 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 17 Jun 2008 08:02:24 -0700 (PDT)
Message-ID: <ca0f59980806170802l29bc2733j37058897f893e95@mail.gmail.com>
Date: Tue, 17 Jun 2008 23:02:24 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213713543.6330.24.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <20080615174819.GA3506@thorin> <1213615227.6330.3.camel@localhost>
	<ca0f59980806160447h7875e703qb59902b1d05789ee@mail.gmail.com>
	<1213618146.6330.6.camel@localhost>
	<ca0f59980806160537k2f0f9171je3c70250f255b811@mail.gmail.com>
	<20080616213116.GC6108@thorin>
	<ca0f59980806161903y63a30b6m7e56da1fd367bfb3@mail.gmail.com>
	<1213670869.6330.12.camel@localhost>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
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
X-List-Received-Date: Tue, 17 Jun 2008 15:02:29 -0000

On Tue, Jun 17, 2008 at 10:39 PM, Javier Mart=EDn <lordhabbit@gmail.com> wr=
ote:
> PS: have you tested the performance of other compression algorithms like
> gzip-deflate (much simpler) or bzip2 (near LZMA for small files but with
> less memory requisites)?

Hi,

I'm not against other compression algorithm, but lzma seems to be the
best, for example, for the previous c2.img:

bzip2 c2.img && du -b c2.img.bz2
29247   c2.img.bz2

gzip c2.img && du -b c2.img.gz
29825   c2.img.gz

--=20
Bean


