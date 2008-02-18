Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQzIK-0000KH-Gl
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2008 01:16:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQzII-0000K6-OE
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:16:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQzIH-0000Jn-5P
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:16:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQzIH-0000Jk-17
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:16:01 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JQzIG-0007aV-Nu
	for grub-devel@gnu.org; Mon, 18 Feb 2008 01:16:01 -0500
Received: by ti-out-0910.google.com with SMTP id a20so768662tia.10
	for <grub-devel@gnu.org>; Sun, 17 Feb 2008 22:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=UzYhRHbiS0H4dkKx2ymavMNPtFwJZN3X66I+MXMvhRI=;
	b=vONtrO4CcHJpTdHtIyVosYE4zfbb0v4DovWQtTAeiI4sul4tjaAKC+hbrJQR22vry6fLgaTj6dTqz8tXESRLxI8HVyeWOOD8uqZLNwEqX9yfm8Ydw5M230IzE317VY0U725ZCNuodoclKu+nm7JqKp3YI40839XLPThMXi+N35U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ROU2pvDlFSvm5X1cws/tI8PQQVRSEL/tWGObT9zqQGF9p+sNf67nraLfiIh2lD7u8GQNB8pqfKjEpvPtlxfQmKZaznf7CphLJGUzInZrU0gnJj5fBOMN4KstJ3B+UIoGWK5Dnb+XQYs0gCtqDdlxNkjbTKAkRx9UoTmASc6yquM=
Received: by 10.110.10.11 with SMTP id 11mr3061449tij.13.1203315358289;
	Sun, 17 Feb 2008 22:15:58 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sun, 17 Feb 2008 22:15:58 -0800 (PST)
Message-ID: <ca0f59980802172215y7acae64at87ed99de6dc8d291@mail.gmail.com>
Date: Mon, 18 Feb 2008 14:15:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080218060325.GA27858@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
	<20080218060325.GA27858@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Journal support for ext2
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
X-List-Received-Date: Mon, 18 Feb 2008 06:16:03 -0000

On Feb 18, 2008 2:03 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Feb 18, 2008 at 03:07:54AM +0800, Bean wrote:
> > Hi,
> >
> > This patch extends fshelp for general journal handling, it also
> > implement journaling for ext2 file system.
>
> In which situations is this needed, reading writing or both?

it's only used for reading. when ext2 is mounted, the journal file is
checked, if it contains unflushed transaction, it's used to read data.
This make sure that the file system can be accessed even after a
crash.

-- 
Bean


