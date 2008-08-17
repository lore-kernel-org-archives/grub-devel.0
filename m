Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUiH5-0006vq-ND
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 09:26:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUiH4-0006vT-Ay
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:26:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUiH2-0006v0-RV
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:26:26 -0400
Received: from [199.232.76.173] (port=48623 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUiH2-0006ux-Mm
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:26:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:30577)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KUiH2-0006YD-85
	for grub-devel@gnu.org; Sun, 17 Aug 2008 09:26:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so692010tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 06:26:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=SvVLBmWCz16aUzuPFE+c2BjGhkkbkXKk/eL8hq1nf7o=;
	b=XQulig3kG83m2PwaZS5Q+2URZJKoBg+ClPbLvmV5KUtWkH6SCDtsqcqgsjdOPZvOf9
	Mf6zzKz8GRERCAj2lVPfiqr7Ml9H+JyBsgQ7608fgsVr/oc3HA4SdoYYoNVCaKtYkELa
	OGQygESdUEF8/zjfs4GFCJTPySL2NCelxiF1A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=U6ZHhnt+6RynLfQhg/CrTz5VXi6q3z0Gni2TueMcfrBKqBFVbzgo2Axsjyt7e1UUlF
	+fSgaLUgjlVyASU+0rPPgko21hbxxAuGgBnqO/s02L1S0sYAEJ8F4pk+WWDcakoS5yqS
	WVapN7rJV5xnI1piFqjZKsV/LyJfuFs7LSYtA=
Received: by 10.110.103.5 with SMTP id a5mr4517331tic.2.1218979582439;
	Sun, 17 Aug 2008 06:26:22 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 17 Aug 2008 06:26:22 -0700 (PDT)
Message-ID: <ca0f59980808170626k38c6523ft33592859cb9fbfd6@mail.gmail.com>
Date: Sun, 17 Aug 2008 21:26:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2093CDE06674414C9544AAF40891DAA5@hp2003>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48a80c3d.2c012c0a.0a0b.1ed7SMTPIN_ADDED@mx.google.com>
	<2093CDE06674414C9544AAF40891DAA5@hp2003>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] romfs support for Grub2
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
X-List-Received-Date: Sun, 17 Aug 2008 13:26:26 -0000

On Sun, Aug 17, 2008 at 9:17 PM, y.volta <y.volta@gmail.com> wrote:
>
> thanks bean, for your suggestion. I'm not famliar with GNU coding, so, would
> you please show me some links to learn? especially the indent style.
> and, this patch is just a work-able one, so, i'd like to improve it.
>
> for the legancy romfs patch, you can get it from savannah:
> http://savannah.gnu.org/bugs/?864
>
> btw. it is better if some one can introduce the framework of grub2, this would
> reduce the difficulty of study the grub2. ;-)

Hi,

Here are some information about coding style:

http://grub.enbug.org/CodingStyle

-- 
Bean


