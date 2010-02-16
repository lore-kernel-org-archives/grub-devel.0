Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhUiA-0004jG-Dg
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 16:12:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhUi9-0004hu-42
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:12:01 -0500
Received: from [140.186.70.92] (port=54646 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhUi5-0004ce-KT
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:12:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhUi0-0001Be-Hz
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:11:57 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:38381)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NhUi0-0001BQ-5V
	for grub-devel@gnu.org; Tue, 16 Feb 2010 16:11:52 -0500
Received: by fxm7 with SMTP id 7so6853855fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 13:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6b15v8/C2Ik8fcoq+nMuK2AxceYlkeSeBN9iwaXsANA=;
	b=vTBE0/N5HL3bAaGCeCRJnlDFsd61CIkKrJzvGMkbkv2C9JxwQgGAu4mdv4tngxsjuW
	vPmKxLTXeg5EWOZqzTpwOJXFAJYrmilAOWUzhAel3Nf+kJkFPNa3m7kQUn2BZOw+3q3F
	KalFcPpjhpqtYSx0H7I+MA2aaVoEsZbYkiz70=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pltNVfRv2oNfpnN17RjTJ84kYkzeNCPoeJOoC6/rBRjXMTVquJJVdOskgdTItnQEPv
	xrpv/zlZZRMDzAMBMQsiOQ2gkg9XbxudULCiaIhbPz2teArSUgMNlyVC08RYw1ZMUHY6
	HiJHii/N0bjGzxV6itDBTuaBHVN9vyBhQbzao=
MIME-Version: 1.0
Received: by 10.239.193.5 with SMTP id g5mr811174hbi.3.1266354710854; Tue, 16 
	Feb 2010 13:11:50 -0800 (PST)
In-Reply-To: <201002161958.09505.szymon@janc.net.pl>
References: <201002042201.17127.szymon@janc.net.pl>
	<835ef9791a743a0bc02df541c23d7ae6@webmail.rootnode.net>
	<4B7AA14D.507@gmail.com> <201002161958.09505.szymon@janc.net.pl>
Date: Tue, 16 Feb 2010 15:11:50 -0600
Message-ID: <2e59e6971002161311r2a9b1f6fn9b910f52d61f42c@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH][UPDATED] support for xz compression format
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
X-List-Received-Date: Tue, 16 Feb 2010 21:12:01 -0000

On Tue, Feb 16, 2010 at 12:58 PM, Szymon Janc <szymon@janc.net.pl> wrote:
> Dnia wtorek 16 luty 2010 o 14:44:45 Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
> napisa=C5=82(a):
>
>> + #define VLI_MAX_DIGITS 9
>> Are you sure it's 9? It gives only 63 and not 64 bits
> It is a limitation of xz format.
>
>> + =C2=A0 if (! test_header(file) || ! test_footer(file))
>> + =C2=A0 {
>> Seeking to the end of file is very expensive on pxe. Can it be skipped?
> xz stores uncompressed data size at the end of file, without it file size=
 can't
> be set.
>
> gzio has same issue, it reads last 4 bytes of file to determine uncompres=
sed
> data size.

Then maybe use of a more sensible format should be strongly
encouraged.  For sequentially accessed devices like tape, it may be
expensive to return to the header to add the size.  For flash memory,
it may require an overwrite (and flash memory has fast random access,
this is pretty much the only case to prefer a footer).  And formats
which support pipelining of course can't rewind to update a header.
But in general the archive will be read many times for each time it is
created, so it's best to put the size in the place which is best for
the decompressor.

Since gzip format allows decompression in pipeline mode, it's a
virtual certainty that nothing from the footer is required for
processing.

And of course this is true of the xz format as well.  I quote from the
documentation:

"Streamable: It is always possible to create and decompress .xz files
in a pipe; no seeking is required."
http://tukaani.org/xz/format.html


