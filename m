Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PFnNl-00029L-Iv
	for mharc-grub-devel@gnu.org; Tue, 09 Nov 2010 07:33:01 -0500
Received: from [140.186.70.92] (port=42044 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PFnNg-0001J3-Ca
	for grub-devel@gnu.org; Tue, 09 Nov 2010 07:32:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <wpdster@gmail.com>) id 1PFnNf-0002G6-59
	for grub-devel@gnu.org; Tue, 09 Nov 2010 07:32:56 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:53241)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <wpdster@gmail.com>) id 1PFnNe-0002Fz-V8
	for grub-devel@gnu.org; Tue, 09 Nov 2010 07:32:55 -0500
Received: by fxm20 with SMTP id 20so799914fxm.0
	for <grub-devel@gnu.org>; Tue, 09 Nov 2010 04:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=gWWM1qb96rSzw+O06HtbOtakSgttJC9ZygP7tbaQbck=;
	b=Mb+Qdg4XSTHYFg7HAoYrCmdXWkCDb1M4EZ+Xhaja9PxGpuANvmakeGoTcvmEWRRVc2
	0hFtuzifuIV/cpDMF/TrBNvmt5YbULYceF2QfgxRjSHNPJ1Q9SFTlODFIrGY1qEYWfoP
	Mrn6AtsOESwTQW/MUWTMVG73SmPshKEITC4io=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=YUlBaCBchcBhFp2pePRtbQhiF0K9yicUCOwQksINY4ATUp4AcNsDxc3yGSkpRq1Z35
	yXfKY4IzTEJodQ6XGs3E8qunpErEhGUvx2DLwFGxsiLfXzgGjjNYmmMkich5cpjm7KyP
	ToDXur2IpBSUbs4eBF0KrlBh4T7z73nZkzjyM=
Received: by 10.223.108.147 with SMTP id f19mr4991799fap.68.1289305973990;
	Tue, 09 Nov 2010 04:32:53 -0800 (PST)
MIME-Version: 1.0
Received: by 10.223.115.17 with HTTP; Tue, 9 Nov 2010 04:32:32 -0800 (PST)
In-Reply-To: <AANLkTinG7ELRj3N=jZbhdFY+Ak15J=7cpM6mi8FB4i=8@mail.gmail.com>
References: <AANLkTikBUUtAZkncguy5SKkabu+4Rzgt1hKQ_b208pdR@mail.gmail.com>
	<AANLkTinG7ELRj3N=jZbhdFY+Ak15J=7cpM6mi8FB4i=8@mail.gmail.com>
From: Patrick Doyle <wpdster@gmail.com>
Date: Tue, 9 Nov 2010 07:32:32 -0500
Message-ID: <AANLkTik=rJ8Rs7WutMnkoVxF150yMAXxEo_ie035kyJO@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to configure grub2 to boot identical kernel with different
 kernel parameters
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 09 Nov 2010 12:32:59 -0000

On Mon, Nov 8, 2010 at 11:08 PM, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> On my system I have two scripts in /etc/grub.d - 40_custom,
> 90_persistent (I think the latter is not part of upstream). The first
> just dumps contents of file verbatim, the second preserves everything
> you added between delimiters in grub.cfg. Check if you have one of
> them:
>
So, did you copy and modify 10_linux to 40_custom or 90_persistent?  I
would like to boot an identical, latest released, kernel in both
cases, but with different command line arguments.

--wpd

