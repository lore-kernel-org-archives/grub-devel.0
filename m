Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yqfm2-0003C7-6D
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 06:44:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52986)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yqflz-0003B0-VS
	for grub-devel@gnu.org; Fri, 08 May 2015 06:44:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yqfly-0000Sy-VR
	for grub-devel@gnu.org; Fri, 08 May 2015 06:44:51 -0400
Received: from mail-ie0-x22d.google.com ([2607:f8b0:4001:c03::22d]:34610)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1Yqfly-0000S2-Qi
	for grub-devel@gnu.org; Fri, 08 May 2015 06:44:50 -0400
Received: by iedfl3 with SMTP id fl3so67344839ied.1
	for <grub-devel@gnu.org>; Fri, 08 May 2015 03:44:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=HWvAiRqUdzHgzaJXFmKmvE0+XB767juGIpOgDLVSr3o=;
	b=PUyEAnIMry01Sy0dgtOp5jZ8X1S0hQGmBgQi6d7TvFAv1MURGZEInDy7+NpN5V17LS
	E+cSVS+xFUtWRjE+BzVL1re89ANnxAEjVJrYgYb1DKlSUNbQNINl9/e296oxKQpYKpXy
	kmURORBsixHGJwI98ARx+1xN8nxSJc67EXhfL1LEuBVAdknT/C/UcfPzumS7ipj2Py4I
	62080aDFQZ2qe0hRMFXSoDRnucIjnBNUqYQtCZmc/BknuuAikT4BwU6OE/kf7J9tUa+w
	wMJPWiHqqQLI5tlT4oJxeDZi/yPHw65LNlZKcHySgvUBMlFPq4En3dGk3b/3N0Zeke3m
	242w==
MIME-Version: 1.0
X-Received: by 10.42.20.14 with SMTP id e14mr3424082icb.76.1431081889831; Fri,
	08 May 2015 03:44:49 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.64.149.133 with HTTP; Fri, 8 May 2015 03:44:49 -0700 (PDT)
In-Reply-To: <CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
References: <20150429151011.GA5931@aepfle.de>
	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
	<20150429153527.GA12448@aepfle.de>
	<CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>
	<20150429154801.GA7715@aepfle.de>
	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
	<20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
Date: Fri, 8 May 2015 18:44:49 +0800
X-Google-Sender-Auth: mg1Pwrqx8UrQU_eRV2sOCa1tMLU
Message-ID: <CAOx4COUtq2tPvJVszi1Eh7M0NHaJJ5JjnOuEi-N7xNA1hKAAdg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 May 2015 10:44:52 -0000

2015-05-07 23:03 GMT+08:00 Andrei Borzenkov <arvidjaar@gmail.com>:
> On Thu, May 7, 2015 at 5:59 PM, Vladimir '=CF=86-coder/phcoder' Serbinenk=
o
> <phcoder@gmail.com> wrote:
>> On 07.05.2015 16:54, Olaf Hering wrote:
>>> On Thu, May 07, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

> The way pv-grub2 is built by distributions now is grub-mkstandalone
> with grub.cfg that search several predefined directories for "real"
> guest grub.cfg. Passing its location as boot argument would make it
> possible to remove these harcdoded locations.

Just want to make the description more clear. We seen that pvgrub2 as
a drop-in replacement for pvgrub. And pvgrub allows you specify config
to load in domU.cfg while we found that it's not possible for pvgrub2.

eg.
kernel =3D "/usr/lib/xen/boot/pv-grub-x86_32.gz"
extra =3D "(hd0,0)/grub/menu.lst"

Thanks,
Michael

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

