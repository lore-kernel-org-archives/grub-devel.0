Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JB6oz-0000Ey-LK
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2008 06:04:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JB6oy-0000Ds-9g
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:04:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JB6ow-00009t-GO
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:04:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JB6ow-00009k-AO
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:04:06 -0500
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JB6ow-0007q6-02
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:04:06 -0500
Received: by py-out-1112.google.com with SMTP id u52so9473140pyb.1
	for <grub-devel@gnu.org>; Sat, 05 Jan 2008 03:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=DeagPEmuGZRs+Tcsa2uUMVRyd5XfwH7FT8W9SvB7AOY=;
	b=bwHSf/cho99G/u75Nq8fp2b63OxE3PgktVosZzKAOvuisxR3vemZMGddt5PV5JCV50/ruVWlMkla5hw7hMfbYgiYYo9a28cM0O491jb/ST2s7wnnpfHhonCeVTc4nUIAz8pchJgGji97VFMLuSs8fL6/mGwagBhrZg8S3vor54s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=vPQ+LDCetF/t2G86MW8oNNyZB+4WI52b9XQP0BU4tjJ+5rEXEHPaV9TW97R+rDC3iRkyxVDnCDPYFqFBd90BP685cJZEthyBz3AO52vyI4vOHruPxaEfPZl8V2T9LgzpP47H4tjHvhLZE9AVjcPCMl1Qq+bLwQpI3qrt8kxNlVc=
Received: by 10.35.10.13 with SMTP id n13mr21857399pyi.29.1199531045139;
	Sat, 05 Jan 2008 03:04:05 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sat, 5 Jan 2008 03:04:05 -0800 (PST)
Message-ID: <ca0f59980801050304n1e40425dg1a496cdf0599b7a6@mail.gmail.com>
Date: Sat, 5 Jan 2008 19:04:05 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200801051139.48591.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980708030906i186b920ch260f55fb14a4c31a@mail.gmail.com>
	<200801050229.08699.okuji@enbug.org>
	<ca0f59980801042230h1afb58e8hbe467b15658432ef@mail.gmail.com>
	<200801051139.48591.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Transparent decompression with file system filter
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
X-List-Received-Date: Sat, 05 Jan 2008 11:04:08 -0000

On Jan 5, 2008 6:39 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Saturday 05 January 2008 07:30, Bean wrote:
> > I'm thinking that compressed might not be the right word, as filter
> > doesn't limit to decompression, it can support decryption or format
> > conversion as well. I guess the name grub_file_open_ex may be better.
> > I also add a flag to the function, if flag!=0, filters are used, and
> > if flag=0, grub_file_open_ex is just like grub_file_open.
>
> I feel that this is too theoretical. In reality, if you want to support, say,
> an encrypted file to be decrypted automatically, you need to supply a private
> key or a passphrase or something like that. How can this be unified and
> transparent?

the filter can export a command/function to set key, then it can use
it to decrypted files. if the password is file based, it can prompt
the user  before opening the file.

-- 
Bean


