Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jcy4i-0001IZ-C5
	for mharc-grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jcy4h-0001IU-OB
	for grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jcy4g-0001Ha-3V
	for grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jcy4f-0001HJ-Uk
	for grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:29 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Jcy4f-000143-BU
	for grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:29 -0400
Received: from ti-out-0910.google.com ([209.85.142.190])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jcy4e-0008Ue-DN
	for grub-devel@gnu.org; Sat, 22 Mar 2008 03:23:28 -0400
Received: by ti-out-0910.google.com with SMTP id a20so529672tia.10
	for <grub-devel@gnu.org>; Sat, 22 Mar 2008 00:23:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=xgJwyhGOG4/qmMkuMgWtxnj80jx5HbMJTNecmbCpUK0=;
	b=ky+vacxmnzA6VjXcFihcvW6wsRiv91qof+b49O9JWNsmrPeQeu0sStadcRZsU28giJIfjfSM8YQht7f+TdzBpN7Ps0xoqm+qVUb5tX3v17xUJfGsZgoebF03UTGoEd1vYy4pM+jQClp/oVARgYo7UqLNnsmGKUjIXe4/NqA33L8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=iHgdq1SxOB0Z+B9iZA0ZKvpSw0LQEUtpSsFZxhW00M/kLv53cqO24ZECpTqmcUWb9PhN8cmdkMvmWuzcmZZ5L3u+9V6TbPtyY8IhzVLQAkrvc7ca/UZPxcLOMb5AOGgu/lFHSkROnKIiDPzyAFkL6fi+/gbYy1iPF/IJCd30dvQ=
Received: by 10.110.2.2 with SMTP id 2mr962735tib.14.1206170604097;
	Sat, 22 Mar 2008 00:23:24 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Sat, 22 Mar 2008 00:23:24 -0700 (PDT)
Message-ID: <ca0f59980803220023o1967d58ewaba7cd3afcde0bf9@mail.gmail.com>
Date: Sat, 22 Mar 2008 15:23:24 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1206167819.22775.46.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
	<ca0f59980803200528p6879cf6an2f06565947e78fb3@mail.gmail.com>
	<1206030362.31267.48.camel@dv>
	<ca0f59980803210157v3c3467bh2e25e5d5754eaf33@mail.gmail.com>
	<ca0f59980803210431gb9c4b74i74b1c1301d881943@mail.gmail.com>
	<1206167819.22775.46.camel@dv>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Proposal for savedefault implementation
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
X-List-Received-Date: Sat, 22 Mar 2008 07:23:32 -0000

On Sat, Mar 22, 2008 at 2:36 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Fri, 2008-03-21 at 19:31 +0800, Bean wrote:
>  > Hi,
>  >
>  > I'm think about the following implementation, please see if it's all right.
>  >
>  > Config information is saved in a file named `defaults' in the grub
>  > directory, it's format is something like this:
>
>  It would be great not to hardcode the name, or at least make it possible
>  to override the name.

yes, we can optionally use a filename parameter:

load_exports [FILE]
save_exports [FILE]

It's even better if we don't use hardcode name at all, but due to a
bug in lexer, we can't do this:

load_exports ${prefix}/defaults

it's just not easy to specify a file in the grub directory.

>
>
>  > GRUBENV \0
>  > key1=value1 \0
>  > key2=value2 \0
>  > ...
>  > keyN=valueN \0 \0
>  >
>  > This file should be at least 8192 bytes, this should be ok for most file system.
>
>  Why this number?  Is it to avoid some filesystem issues, like tail
>  packing?  Or is it just to ensure that there is enough space for the
>  variables?
>

it's used to avoid tail packing.

>
>  > In grub2, we use load_exports to load global variables, and
>  > save_exports to save them. For example:
>  >
>  > load_exports
>  >
>  > menuentry "aa" {
>  >   default=0
>  >   export default
>  >   save_exports
>  > }
>
>  It feels too verbose to me.  I think "export default=0" could do all
>  three operations at once.  Also, "default" or some other variable should
>  be set to the menu entry number automatically, so that the entries don't
>  need to be renumbered every time.
>
>

Currently, the export command of grub2 doesn't support usage like
"export default=0", but it's trivial to add this feature.

i agree that the menu entry should be set automatically, and perhaps
the title is better than plain number. we can store the current menu
selection in a global variable like menu_title.

>  > we can also add a new tool such as grub-editenv to edit the config
>  > file.
>
>  Maybe I'm too obsessed with safety, but that tool should also check that
>  the "default" file is located in a place that is safe for GRUB to use.
>

It's a good idea.

-- 
Bean


