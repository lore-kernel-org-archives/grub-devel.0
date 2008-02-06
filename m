Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMejB-0004Gn-CF
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 02:29:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMej9-0004DZ-4x
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:29:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMej7-0004AD-Gc
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:29:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMej7-0004A7-A2
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:29:49 -0500
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JMej6-00007M-QX
	for grub-devel@gnu.org; Wed, 06 Feb 2008 02:29:49 -0500
Received: by ti-out-0910.google.com with SMTP id a20so430058tia.10
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 23:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=tEhzeFet5BsjNnXb6/uCPBi0nBmH0tRFwXEuHZyxZ98=;
	b=cVAXni7DsiyQHrGFe/UncWF+aTz+FAyIcHg/tCSXXscuM8eOea4XJgWXgZrjjILiosZd6pr2/E2pB025ep3SGsn9uLVtP0+OufVXlyHxMD8ZgyUiyHYFRKwVXTgjv06foJ3qQ6sFd/NBP4QNp0NuN/0wJLQ/pJK9Ka+df2LRQZQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=lhZP/qT9/Fr4VITr++IJaoEwF4NxoRptrnpR8jF+XPTcfj+1eptlEguBHV9h07rRc+c6y/b/I0IPik9X7oxdJvXQ8BwBSpq7LdbouFztWltsaP+gAuaMd9kKB2jJRByphlLKv3K00AToW+EJXRPGDVvbF1L/4wDlQ9t78yavPy8=
Received: by 10.110.8.5 with SMTP id 5mr4707500tih.4.1202282985860;
	Tue, 05 Feb 2008 23:29:45 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Tue, 5 Feb 2008 23:29:45 -0800 (PST)
Message-ID: <ca0f59980802052329y2f336a19ra1cd1ee81a4da9d1@mail.gmail.com>
Date: Wed, 6 Feb 2008 15:29:45 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47A8EB0D.6070103@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47A8EB0D.6070103@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix crash on open of nonexisting tar/cpio file,
	fix cpio trailer detection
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
X-List-Received-Date: Wed, 06 Feb 2008 07:29:51 -0000

On Feb 6, 2008 7:02 AM, Christian Franke <Christian.Franke@t-online.de> wrote:
> Two issues found in current CVS:
>
> 1. Booting a grub2-mkrescue floppy crashes if
> "(memdisk)/boot/grub/grub.cfg" does not exist. This is because
> grub_cpio_open does not set grub_errno if a file does not exist.
>
> 2. The cpio format may not work. Header scan finishes early if data size
> is empty (directory, empty file). The cpio format uses the name
> "TRAILER!!!" to mark the last block.
>
> This patch fixes both issues.

Actually, the first version of grub_cpio_find_file returned
GRUB_ERR_FILE_NONE when the end of file is encounter, but then,
somebody find out that opening non existent file have problem, and the
result is changed  to GRUB_ERR_FILE_NOT_FOUND. I guess it still have
problem, the fix you are providing seems ok.

> Open issues not fixed in this patch:
>
> - Directory detection relies on a trailing '/' in path name. This works
> for typical tar files, but not for cpio. As a consequence, tab
> completion and "ls -l" are not correct. The "mode" in the header should
> be checked instead.
>
> - CPIO would not work on big endian architectures yet.
>

yes, i know this problem, i can fix it sometime.

-- 
Bean


