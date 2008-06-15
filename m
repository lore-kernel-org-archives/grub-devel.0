Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7uzD-0007hW-8L
	for mharc-grub-devel@gnu.org; Sun, 15 Jun 2008 12:21:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7uzB-0007gh-QP
	for grub-devel@gnu.org; Sun, 15 Jun 2008 12:21:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7uzA-0007fX-9z
	for grub-devel@gnu.org; Sun, 15 Jun 2008 12:21:45 -0400
Received: from [199.232.76.173] (port=59228 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7uz9-0007fO-Uc
	for grub-devel@gnu.org; Sun, 15 Jun 2008 12:21:44 -0400
Received: from wx-out-0506.google.com ([66.249.82.237]:7034)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1K7uz9-0000yg-QS
	for grub-devel@gnu.org; Sun, 15 Jun 2008 12:21:43 -0400
Received: by wx-out-0506.google.com with SMTP id h28so2093190wxd.24
	for <grub-devel@gnu.org>; Sun, 15 Jun 2008 09:21:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=/nAShwMYE0Yo6mVdnD6SV/9KJ4NVbMYL8G1uZzAhOXE=;
	b=U94LVWPYykKo9ImDAzC9HcNYtJ6TtoPDp6vqmCRj4v+vGebltWWgrJIpD86ONdordx
	RWQ3PNdihAuxMkI0S7tKkU4ALz5e9LhqN42d1ZOgGmhQ7s8XLer4eCmjx1UHqt/6Uljl
	AFtIApRq2n1o6iAtf8WSZBUbI8U6Q+ejTb4u4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=H8o1t5UTYo7sJjqhT7uAWBs9r3XhGpPyDGA/9qy5Mpm1PBYnBCRCyG856uoYPByrOQ
	F1qIpRhGMDSSD5lt+bsP7YdWQjQKcGi5UgBa5HV82rr/APK0Mhl3QYfsD2NnD0an4SOz
	InKmxPpWqnqGF84R4Ev/va7oQlyT9znpKQF/Y=
Received: by 10.70.102.9 with SMTP id z9mr6350771wxb.68.1213546902770;
	Sun, 15 Jun 2008 09:21:42 -0700 (PDT)
Received: by 10.70.117.1 with HTTP; Sun, 15 Jun 2008 09:21:42 -0700 (PDT)
Message-ID: <5cc84b460806150921y398f845hcf22204ae7d2a55b@mail.gmail.com>
Date: Sun, 15 Jun 2008 17:21:42 +0100
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <5cc84b460806150918r1d24fd43p80853567127faf26@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_7718_26651878.1213546902749"
References: <5cc84b460806150918r1d24fd43p80853567127faf26@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Allow AFFS on mbr style partitions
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
X-List-Received-Date: Sun, 15 Jun 2008 16:21:46 -0000

------=_Part_7718_26651878.1213546902749
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

2008/6/15 Kalamatee kalamatee@gmail.com:

>
>  2008-03-08  Alain Greppin  <al@chilibi.org>
>  * fs/affs.c (grub_sfs_read_extent ): Allow AFFS to be used on MBR style
> partitions.
>

that should read ..

 2008-03-08  Alain Greppin  <al@chilibi.org>
 * fs/affs.c (grub_affs_mount): Allow AFFS to be used on MBR style
partitions.

------=_Part_7718_26651878.1213546902749
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<br>
<div class="gmail_quote">2008/6/15 Kalamatee <a href="mailto:kalamatee@gmail.com">kalamatee@gmail.com</a>:<br>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">
<div>&nbsp;</div>
<div>
<div>2008-03-08&nbsp; Alain Greppin&nbsp; &lt;<a href="mailto:al@chilibi.org" target="_blank">al@chilibi.org</a>&gt;</div>
<div>&nbsp;* fs/affs.c (grub_sfs_read_extent ): Allow AFFS to be used on MBR style partitions.<br></div></div></blockquote>
<div>&nbsp;</div>
<div>that should read ..</div>
<div>&nbsp;</div>
<div>
<div>2008-03-08&nbsp; Alain Greppin&nbsp; &lt;<a href="mailto:al@chilibi.org" target="_blank">al@chilibi.org</a>&gt;</div>
<div>&nbsp;* fs/affs.c (grub_affs_mount): Allow AFFS to be used on MBR style partitions.<br></div></div></div>

------=_Part_7718_26651878.1213546902749--


