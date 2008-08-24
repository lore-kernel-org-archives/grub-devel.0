Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXHYn-0005Vf-UZ
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 11:31:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXHYm-0005Tx-Ke
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:31:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXHYl-0005S0-3w
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:31:20 -0400
Received: from [199.232.76.173] (port=59599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXHYk-0005Rs-V4
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:31:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:30650)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KXHYk-0000Rx-He
	for grub-devel@gnu.org; Sun, 24 Aug 2008 11:31:18 -0400
Received: by ti-out-0910.google.com with SMTP id u5so688409tia.10
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 08:31:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=dtV5Py6pumAcYIihbLbMAj//3mVpzZoA4XiLOeuh0Ko=;
	b=q22WHwJMk3NzOlG7bEs57Lp+PwOUUqVTVqukERI1RIqFBCJLc9c8yVoJ89gcenroVf
	sBUUE/cJJit+EOtUCBfbFiViQtegrafEwS95M0qsT/ysHnY0/yFVraarekUHADLhStIE
	rC2mOitP8dq246lm9BIIFmlQFtqunOnm1hflc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=LTIy40Tg4i/5ZbYHjBXUI9GSl+nWKIFMYGYBavzJ2/LFS1QFG3cKG8e46AKM3IB5ig
	R7y3DpcaxYGZYXz9c+yBphqrhRzTF4/fzresiJvn+l3K1lP7+lYekNkMb/ObLsRGzOFz
	08EZY8N6dWqf4E7zYwJqnuJ4qvXqGyrcP+m0o=
Received: by 10.110.8.5 with SMTP id 5mr3854078tih.3.1219591876668;
	Sun, 24 Aug 2008 08:31:16 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 24 Aug 2008 08:31:16 -0700 (PDT)
Message-ID: <ca0f59980808240831h3820e0b0j3b19b1e7a7fb790a@mail.gmail.com>
Date: Sun, 24 Aug 2008 23:31:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1219591525.4801.10.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980808230711t2fdabb4ev448f2851c7e77222@mail.gmail.com>
	<48B156D5.4020203@t-online.de> <1219582113.4801.8.camel@fz.local>
	<ca0f59980808240811w1fe2a926t601c2d97487561fc@mail.gmail.com>
	<1219591525.4801.10.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Mingw support for grub2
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
X-List-Received-Date: Sun, 24 Aug 2008 15:31:20 -0000

On Sun, Aug 24, 2008 at 11:25 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 24.08.2008, 23:11 +0800 schrieb Bean:
> Hi Bean,
>
>> Hi,
>>
>> I just check, _GNU_SOURCE is defined for mingw, but asprintf is still
>> missing. I guess mingw implementation is not so completed.
>
> Oh sorry I forgot to tell you that you may need to add a `#include
> config.h'
> For my util/getroot.c patch where I use asprintf I had to do it else it
> wasn't defined.

Hi,

The result is the same after adding config.h. BTW, I check the
internet, there is a patch to add asprintf to mingw, so this function
might be available soon.

-- 
Bean


