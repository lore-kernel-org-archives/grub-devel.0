Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMzIn-0007TA-K8
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 02:00:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMzIk-0007SN-FH
	for grub-devel@gnu.org; Sun, 27 Jul 2008 02:00:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMzIi-0007SB-SC
	for grub-devel@gnu.org; Sun, 27 Jul 2008 02:00:13 -0400
Received: from [199.232.76.173] (port=50425 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMzIi-0007S8-Lq
	for grub-devel@gnu.org; Sun, 27 Jul 2008 02:00:12 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:31354)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KMzIh-0005Je-4x
	for grub-devel@gnu.org; Sun, 27 Jul 2008 02:00:12 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1801709tia.10
	for <grub-devel@gnu.org>; Sat, 26 Jul 2008 23:00:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ujSOuOVJfUDeN1cMfb07xtR3ItjhpASd7+pLVIf87DY=;
	b=BKNt4fxdk2/CoTPDhwwBdULLpOz/A//haHaPJlvYBPT1qh1YR9sb+o/7ULQ/8bzl8O
	4aIYlmhEVVWh2nSCUH59V6z0hfjzBk8o/Q8UmCDwx4dp4DrStvL3Y/cJBnPbv75GNTRD
	Gx3sBsVMryz1yVP8jgcb7zdCax1pwNbxAiEDI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=WApN4gUvRbBzt1lbYXrOOXwee5J6rJJ9K4a1g+rU0NimVCrd/+HKEN5T4xP/iMQoQi
	YCUSGWv45CiyjriuaQ7jton1MegAsGxImbVutUzAP95GhW3xEy72x37c9WSYvfG/Autd
	7Fd7UxCOj9nzoPwZdrVW/4dUYibDfrbgCHYFo=
Received: by 10.110.31.5 with SMTP id e5mr4094180tie.1.1217138405504;
	Sat, 26 Jul 2008 23:00:05 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 26 Jul 2008 23:00:05 -0700 (PDT)
Message-ID: <ca0f59980807262300s3c29bac3ga7e0a9ecde86edfb@mail.gmail.com>
Date: Sun, 27 Jul 2008 14:00:05 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1217134545.15984.13.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<20080725205339.GH18149@thorin>
	<ca0f59980807252128i2a479332ia725b04b42acb65b@mail.gmail.com>
	<1217134545.15984.13.camel@ct>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Sun, 27 Jul 2008 06:00:15 -0000

Hi,

On Sun, Jul 27, 2008 at 12:55 PM, Pavel Roskin <proski@gnu.org> wrote:
> Our main repository is in Subversion, so whoever applies the patch
> should use "svn move" to keep the contiguous file history.  Unlike git,
> which trusts the contents in the first place, Subversion is more
> sensitive to whatever users are telling it.

I use git-mv to move files, which is the equivalence of "svn move".
But when I use git-diff to generate the patch, it looks as if files
are truncated. I can use git-diff -M to create a patch that shows the
renames, but it's not usable by patch.

>
> IMHO that even worse.  Using a trademarked name like "linux" to run the
> trademarked software could be justified.  But using a trademarked name
> to replace or emulate the original software is asking for a big trouble.
>
> Admittedly, I'm not a lawyer, but some people are, and it's better not
> to attract their attention.

In fact, it doesn't replace bootcamp, it calls the service provided by
bootcamp. But anyway, it's not a big deal, I can just keep the name
appleloader.

BTW, any comment about the other changes ?

-- 
Bean


