Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaAU6-0001a5-0A
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 10:34:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaAU3-0001Yg-3G
	for grub-devel@gnu.org; Mon, 01 Sep 2008 10:34:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaAU0-0001X8-Pw
	for grub-devel@gnu.org; Mon, 01 Sep 2008 10:34:22 -0400
Received: from [199.232.76.173] (port=52707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaAU0-0001Wq-GO
	for grub-devel@gnu.org; Mon, 01 Sep 2008 10:34:20 -0400
Received: from rv-out-0708.google.com ([209.85.198.245]:45030)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <niko.cava@gmail.com>) id 1KaATZ-0006ee-Ln
	for grub-devel@gnu.org; Mon, 01 Sep 2008 10:34:19 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1914711rvb.6
	for <grub-devel@gnu.org>; Mon, 01 Sep 2008 07:33:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=M4KKUbRCwJMVrK4c20U0VuwS0FlsvEFyr0gKh8q0fMU=;
	b=WDrkjv2tarm+4yrgICnbkmvq1h96IG+e8bR6YMpW07oPPhbtK1+Mjt7q89ioho6r25
	taiJfgQiL8HXQ6JdORPb4LWmHemFAZkyeVndtbOFeX/O1msxTg3rpE50b+FHVZ+85P+v
	5xAB+YVhGQlT2g35fi7hV3D7M+MrxLiJCaHyE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=pHJ+G9qQL5KThpUfQfxGjgLykVmoVIvjnC2FOre8+R8OO1AxspLfL6RlDrhkSpxmB9
	9nj1bKtPs58weQxPChUViJ5gkvK0NWiA2gGK9pNgjj/uOYr4ccGup7Ns+/Sk0wr0/Coc
	oKrsb2TlYdKdhffToaZ9O5oUrqrK4/RhVQ2Cc=
Received: by 10.140.162.21 with SMTP id k21mr3474983rve.261.1220279631898;
	Mon, 01 Sep 2008 07:33:51 -0700 (PDT)
Received: by 10.140.162.8 with HTTP; Mon, 1 Sep 2008 07:33:51 -0700 (PDT)
Message-ID: <11e2e7a90809010733j382983fejfb80504b162a2b15@mail.gmail.com>
Date: Mon, 1 Sep 2008 08:33:51 -0600
From: "Niko Cavallini Araya" <niko.cava@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <11e2e7a90808311713m392a5968j69801ea46143e643@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <11e2e7a90808311704x41fdbc52k26542490697d44aa@mail.gmail.com>
	<11e2e7a90808311713m392a5968j69801ea46143e643@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Hiddenmenu for grub2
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
X-List-Received-Date: Mon, 01 Sep 2008 14:34:23 -0000

A little amend:
On Sun, Aug 31, 2008 at 6:13 PM, Niko Cavallini Araya
<niko.cava@gmail.com> wrote:
> echo -n "Press ESC to enter the menu... "
> if sleep --verbose --interruptible ${GRUB_TIMEOUT} ; then
>  set timeout=${GRUB_TIMEOUT}
> else
>  set timeout=-1
> fi

should be:

> echo -n "Press ESC to enter the menu... "
> if sleep --verbose --interruptible ${GRUB_TIMEOUT} ; then
>  set timeout=0
> else
>  set timeout=-1
> fi

-- 
Saludos
 Niko


