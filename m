Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWvtJ-0000li-1v
	for mharc-grub-devel@gnu.org; Wed, 05 Mar 2008 10:50:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWvtH-0000ji-NX
	for grub-devel@gnu.org; Wed, 05 Mar 2008 10:50:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWvtE-0000cf-CK
	for grub-devel@gnu.org; Wed, 05 Mar 2008 10:50:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWvtE-0000cQ-4O
	for grub-devel@gnu.org; Wed, 05 Mar 2008 10:50:44 -0500
Received: from el-out-1112.google.com ([209.85.162.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1JWvtD-0007CC-Q8
	for grub-devel@gnu.org; Wed, 05 Mar 2008 10:50:43 -0500
Received: by el-out-1112.google.com with SMTP id n30so2077833elf.7
	for <grub-devel@gnu.org>; Wed, 05 Mar 2008 07:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=YdItioqbasA39QpSNM/kYacWGv5a9euqLBq+QWaO1Ig=;
	b=hGMmTT0z0EQGsR1IdXUM8uS6Lk7KYpXUrIz5KvCL0JJ5tdi5BhmdT9VIWNUHs4w1rlOkNL4/nHRjzuO6K1XkLX0xcLJuoP0iO+zdLcy9Zf4s0s9RbEvt7ZB8HHHjX0Xyv2+RnyE7ctGceudNi3GVjC+9fZgDOlUQQ9Gj0lXAcWQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=F0/IljKkUpA1jOyvkLY+brVEQRK7GqvqKLhLnk7UhqFOfSPjxoDXtCp6fFO5uIwBdb0YJo/tig+h26+L+46xkLCuayJm24X7mBX+y9IL6HEYgFUvW3INDoS86M9I03ez+a7MQ5z1rVqyg0rhUu8cJubImMAGZid7Urr6LPCQxrI=
Received: by 10.114.111.1 with SMTP id j1mr4629072wac.138.1204732241393;
	Wed, 05 Mar 2008 07:50:41 -0800 (PST)
Received: by 10.114.196.13 with HTTP; Wed, 5 Mar 2008 07:50:41 -0800 (PST)
Message-ID: <b6a2187b0803050750x4f46ade5w2f8951b088327821@mail.gmail.com>
Date: Wed, 5 Mar 2008 23:50:41 +0800
From: "Jeff Chua" <jeff.chua.linux@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <5cc84b460803041833w328be3c7x4af3b5808395eee6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <5cc84b460803041833w328be3c7x4af3b5808395eee6@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: eltorito support ..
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
X-List-Received-Date: Wed, 05 Mar 2008 15:50:47 -0000

On Wed, Mar 5, 2008 at 10:34 AM, Kalamatee <kalamatee@gmail.com> wrote:
> Pavel Roskin wrote ..
> >Sorry, I should have reported it earlier.
>
> >The right fix would be to ensure that symlist.c would be invalid if the
> >compiler fails, to protect compiler arguments, to capture compiler
> >errors in gensymlist.sh and to recognize gensymlist.sh failure in the
>  >makefile.  We have several layers of protection failing here.
>
> Ahh thanks! yes that IS the problem here.
>
> Ive worked around it locally and ..
>
> On VmWare LS doesnt list the cd currently - only (fd0) and (hd0) - but
> atleast it boots to the rescue prompt =D
> On Qemu though it seems to be working as expected - thanks for all your
> help.
>
> Ill watch for activity in the repository and see when the vmware cd issue is
> resolved.

Count me in as well. The same CD does work on kvm.

Jeff.


