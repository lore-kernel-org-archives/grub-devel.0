Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2JnA-0001Cl-P4
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 01:38:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2Jn8-0001CJ-Nk
	for grub-devel@gnu.org; Sat, 31 May 2008 01:38:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2Jn8-0001Br-6d
	for grub-devel@gnu.org; Sat, 31 May 2008 01:38:10 -0400
Received: from [199.232.76.173] (port=59040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2Jn7-0001Ba-SA
	for grub-devel@gnu.org; Sat, 31 May 2008 01:38:09 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:11650)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K2Jn7-0000Tc-R7
	for grub-devel@gnu.org; Sat, 31 May 2008 01:38:10 -0400
Received: by ti-out-0910.google.com with SMTP id u5so91016tia.10
	for <grub-devel@gnu.org>; Fri, 30 May 2008 22:38:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=3PkbzeJ3F78VaYP+naLpJrxuyp7dMxPOPkoFZ5sH3Po=;
	b=BJ8x8wUyC5Fu9tgj5uMRqJot8qiNhli1biFY2fzkL7Lg/h5ckhy/RpxoqGLIphWJ5oku8Ycoxwdug7+fqBjIaJdbeZi6dmSkhOPMZl10jk4EqD7QA57VJzzExGRNUbfxdUbo0dJH9tF302BIFBtNFkPz/OWKq98Yp8MJkYfMP70=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=atVi6yNK6dY+p8rlHq1pLd8X1a1hB8/T+kkCBLqewuu9fFbXU6Djn/zkTbeSPxgvDmLBTr+27D0wY7bpURr2S/trTTGO7/zTvYA7EABTH0i1+aPm9n/XS3wAIEQnJa4sLzaf4hcSWTcfolJoJx/zRpyEfNSSczeRePalFpYAgQE=
Received: by 10.110.84.2 with SMTP id h2mr849752tib.45.1212212287672;
	Fri, 30 May 2008 22:38:07 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 30 May 2008 22:38:07 -0700 (PDT)
Message-ID: <ca0f59980805302238r53909795ve80685d6d57c4acd@mail.gmail.com>
Date: Sat, 31 May 2008 13:38:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212185676.18496.9.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1212185676.18496.9.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Searching UUID on floppies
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
X-List-Received-Date: Sat, 31 May 2008 05:38:10 -0000

On Sat, May 31, 2008 at 6:14 AM, Pavel Roskin <proski@gnu.org> wrote:
> Hello!
>
> An old system with a floppy drive has a minor regression with the
> current GRUB.  It makes some noises for a second or two when GRUB loads,
> apparently trying to find a floppy disk in the drive.
>
> It's possible that some misconfigured systems may even hang or wait for
> a long time if the floppy drive is absent, but BIOS expects it to be
> present.  It's easy to blame users, but it will be seen as a regression.
>
> Perhaps the UUID search should start with the hard drives and then go to
> the floppies as the last resort?

Good point, but I think we shouldn't hard coded the scan method in
search. Perhaps we can add a option to search to skip some device,
something such as:

search --ignore-device=fd /file

Or we can use a variable like:

noscan=fd

The advantage of using variable is that we can use it in findroot as well.

-- 
Bean


